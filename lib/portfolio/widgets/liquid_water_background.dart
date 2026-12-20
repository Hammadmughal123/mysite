import 'dart:math' as math;
import 'dart:ui' as ui;
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';
import 'package:flutter/services.dart';
import '../theme/liquid_theme.dart';

/// Real-time GPU Underwater Caustic & Wave background powered by
/// `shaders/liquid_water.frag`, paired with multi-depth rising bubbles and
/// scroll-velocity hydrodynamic wake physics.
class LiquidWaterBackground extends StatefulWidget {
  final ValueListenable<Offset> pointerNormalized;
  final ValueListenable<double> scrollNormalized;
  final ValueListenable<double> scrollPixels;
  final ValueListenable<double> scrollVelocity;
  final ValueListenable<Offset> rippleOrigin;
  final ValueListenable<int> rippleTriggerCount;

  const LiquidWaterBackground({
    super.key,
    required this.pointerNormalized,
    required this.scrollNormalized,
    required this.scrollPixels,
    required this.scrollVelocity,
    required this.rippleOrigin,
    required this.rippleTriggerCount,
  });

  @override
  State<LiquidWaterBackground> createState() => _LiquidWaterBackgroundState();
}

class _LiquidWaterBackgroundState extends State<LiquidWaterBackground>
    with SingleTickerProviderStateMixin {
  late final Ticker _ticker;
  ui.FragmentShader? _shader;
  ui.Image? _oceanImage;
  final ValueNotifier<double> _frameTick = ValueNotifier<double>(0.0);

  Offset _smoothedMouse = const Offset(0.52, 0.45);
  double _smoothedScrollVel = 0.0;
  double _lastSeconds = 0.0;

  int _seenRippleCount = 0;

  // 8 concentric water ripple slots (x, y, age, strength) for ripple.carsonye.com feel
  late final List<_WaterRippleSlot> _rippleSlots;
  int _nextRippleSlot = 0;
  double _cursorRippleAccum = 0.0;
  double _ambientDropAccum = 0.0;
  Offset _prevSmoothedMouse = const Offset(0.52, 0.45);
  final math.Random _dropRng = math.Random(7);

  late final List<_WaterBubble> _bubbles;

  @override
  void initState() {
    super.initState();
    _bubbles = _generateBubbles(count: 8, seed: 42, foreground: false);
    _rippleSlots = List.generate(8, (_) => _WaterRippleSlot());
    // Seed 1 subtle opening ripple so water feels calmly alive on load
    _spawnRipple(0.66, 0.46, strength: 0.38);
    _loadShader();
    _loadOceanTexture();
    _ticker = createTicker((elapsed) {
      final seconds = elapsed.inMicroseconds / 1000000.0;
      final dt = (seconds - _lastSeconds).clamp(0.0, 0.05);

      // Smooth pointer for natural water wake inertia
      final target = widget.pointerNormalized.value;
      _prevSmoothedMouse = _smoothedMouse;
      _smoothedMouse = Offset(
        _smoothedMouse.dx + (target.dx - _smoothedMouse.dx) * 0.16,
        _smoothedMouse.dy + (target.dy - _smoothedMouse.dy) * 0.16,
      );

      // Viscous hydrodynamic smoothing for scroll velocity (glides to rest like water)
      final rawVel = widget.scrollVelocity.value;
      final lerpFactor = rawVel.abs() > _smoothedScrollVel.abs() ? 0.24 : 0.07;
      _smoothedScrollVel += (rawVel - _smoothedScrollVel) * lerpFactor;
      if (_smoothedScrollVel.abs() < 0.001 && rawVel == 0.0) {
        _smoothedScrollVel = 0.0;
      }

      // Emit balanced concentric water ripples on cursor movement & scroll wake
      final mouseDelta = (_smoothedMouse - _prevSmoothedMouse).distance;
      final scrollSpeed = _smoothedScrollVel.abs();
      _cursorRippleAccum += dt;
      if (_cursorRippleAccum >= 0.10 &&
          (mouseDelta > 0.0045 || scrollSpeed > 0.055)) {
        _cursorRippleAccum = 0.0;
        final strength =
            (0.44 + mouseDelta * 8.5 + scrollSpeed * 0.42).clamp(0.44, 0.90);
        _spawnRipple(_smoothedMouse.dx, _smoothedMouse.dy, strength: strength);
      }

      // Occasional calm ambient water drop
      _ambientDropAccum += dt;
      if (_ambientDropAccum >= 2.5) {
        _ambientDropAccum = 0.0;
        _spawnRipple(
          0.18 + _dropRng.nextDouble() * 0.64,
          0.18 + _dropRng.nextDouble() * 0.64,
          strength: 0.46,
        );
      }

      // Click/tap crisp splash ripple trigger
      final count = widget.rippleTriggerCount.value;
      if (count != _seenRippleCount) {
        _seenRippleCount = count;
        final click = widget.rippleOrigin.value;
        _spawnRipple(click.dx, click.dy, strength: 1.10);
      }

      // Advance ripple ages & drift gently with scroll
      for (final slot in _rippleSlots) {
        if (slot.strength > 0.0) {
          slot.age += dt;
          slot.y = (slot.y - _smoothedScrollVel * dt * 0.22).clamp(-0.2, 1.2);
          if (slot.age > 3.6) {
            slot.strength = 0.0;
            slot.age = 0.0;
          }
        }
      }

      // Adaptive frame dispatch: ~45fps during interaction/scroll, ~25fps when calm idle
      final hasActiveRipple = _rippleSlots.any((s) => s.strength > 0.01);
      final isInteracting =
          mouseDelta > 0.001 || scrollSpeed > 0.01 || hasActiveRipple;
      final minInterval = isInteracting ? 0.022 : 0.040;
      if (seconds - _lastSeconds >= minInterval) {
        _lastSeconds = seconds;
        _frameTick.value = seconds;
      }
    })
      ..start();
  }

  void _spawnRipple(double x, double y, {required double strength}) {
    final slot = _rippleSlots[_nextRippleSlot];
    _nextRippleSlot = (_nextRippleSlot + 1) % _rippleSlots.length;
    slot.x = x;
    slot.y = y;
    slot.age = 0.001;
    slot.strength = strength;
  }

  Future<void> _loadShader() async {
    try {
      final program =
          await ui.FragmentProgram.fromAsset('shaders/liquid_water.frag');
      if (mounted) {
        setState(() {
          _shader = program.fragmentShader();
        });
      }
    } catch (_) {
      // Fallback ocean wave painter remains active seamlessly.
    }
  }

  Future<void> _loadOceanTexture() async {
    try {
      final data = await rootBundle.load('assets/imgs/ocean_bg.jpg');
      final codec = await ui.instantiateImageCodec(
        data.buffer.asUint8List(),
        targetWidth: 1024,
      );
      final frame = await codec.getNextFrame();
      if (mounted) {
        setState(() {
          _oceanImage = frame.image;
        });
      } else {
        frame.image.dispose();
      }
    } catch (_) {
      // Fallback bright sunlit ocean painter remains active seamlessly.
    }
  }

  @override
  void dispose() {
    _ticker.dispose();
    _frameTick.dispose();
    _shader?.dispose();
    _oceanImage?.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return RepaintBoundary(
      child: IgnorePointer(
        child: ValueListenableBuilder<double>(
          valueListenable: _frameTick,
          builder: (context, t, _) {
            final scrollNorm = widget.scrollNormalized.value;
            final scrollPx = widget.scrollPixels.value;
            return Stack(
              fit: StackFit.expand,
              children: [
                CustomPaint(
                  painter: (_shader != null && _oceanImage != null)
                      ? _LiquidShaderPainter(
                          shader: _shader!,
                          oceanImage: _oceanImage!,
                          time: t,
                          mouse: _smoothedMouse,
                          scroll: scrollNorm,
                          scrollVel: _smoothedScrollVel,
                          rippleSlots: _rippleSlots,
                        )
                      : _FallbackOceanPainter(
                          time: t,
                          mouse: _smoothedMouse,
                          scroll: scrollNorm,
                          scrollVel: _smoothedScrollVel,
                        ),
                  size: Size.infinite,
                ),
                // Multi-depth underwater rising bubbles & suspended light motes
                CustomPaint(
                  painter: _UnderwaterBubblesPainter(
                    bubbles: _bubbles,
                    time: t,
                    scrollPixels: scrollPx,
                    scrollVel: _smoothedScrollVel,
                    mouse: _smoothedMouse,
                    isForeground: false,
                  ),
                  size: Size.infinite,
                ),
              ],
            );
          },
        ),
      ),
    );
  }
}

/// Subtle translucent foreground water layer placed ABOVE the scroll content
/// (inside `IgnorePointer`) so sections feel immersed inside the water volume
/// rather than floating flat on top of a wallpaper.
class LiquidWaterForegroundOverlay extends StatefulWidget {
  final ValueListenable<Offset> pointerNormalized;
  final ValueListenable<double> scrollPixels;
  final ValueListenable<double> scrollVelocity;

  const LiquidWaterForegroundOverlay({
    super.key,
    required this.pointerNormalized,
    required this.scrollPixels,
    required this.scrollVelocity,
  });

  @override
  State<LiquidWaterForegroundOverlay> createState() =>
      _LiquidWaterForegroundOverlayState();
}

class _LiquidWaterForegroundOverlayState
    extends State<LiquidWaterForegroundOverlay>
    with SingleTickerProviderStateMixin {
  late final Ticker _ticker;
  final ValueNotifier<double> _tick = ValueNotifier<double>(0.0);
  double _lastSeconds = 0.0;
  double _smoothedVel = 0.0;
  late final List<_WaterBubble> _fgBubbles;

  @override
  void initState() {
    super.initState();
    _fgBubbles = _generateBubbles(count: 0, seed: 109, foreground: true);
    widget.scrollVelocity.addListener(_wakeIfScrolling);
    _ticker = createTicker((elapsed) {
      final seconds = elapsed.inMicroseconds / 1000000.0;
      final rawVel = widget.scrollVelocity.value;
      final factor = rawVel.abs() > _smoothedVel.abs() ? 0.24 : 0.07;
      _smoothedVel += (rawVel - _smoothedVel) * factor;
      if (_smoothedVel.abs() < 0.002 && rawVel == 0.0) {
        _smoothedVel = 0.0;
        _tick.value = seconds;
        _ticker.stop();
        return;
      }
      if (seconds - _lastSeconds >= 0.022) {
        _lastSeconds = seconds;
        _tick.value = seconds;
      }
    });
  }

  void _wakeIfScrolling() {
    if (!mounted) return;
    if (widget.scrollVelocity.value.abs() > 0.005 && !_ticker.isActive) {
      _lastSeconds = 0.0;
      _ticker.start();
    }
  }

  @override
  void dispose() {
    widget.scrollVelocity.removeListener(_wakeIfScrolling);
    _ticker.dispose();
    _tick.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return RepaintBoundary(
      child: IgnorePointer(
        child: ValueListenableBuilder<double>(
          valueListenable: _tick,
          builder: (context, t, _) {
            return CustomPaint(
              painter: _UnderwaterBubblesPainter(
                bubbles: _fgBubbles,
                time: t,
                scrollPixels: widget.scrollPixels.value,
                scrollVel: _smoothedVel,
                mouse: widget.pointerNormalized.value,
                isForeground: true,
              ),
              size: Size.infinite,
            );
          },
        ),
      ),
    );
  }
}

class _WaterBubble {
  final double xNorm;
  final double yPhase;
  final double radius;
  final double riseSpeed;
  final double swayAmp;
  final double swayFreq;
  final double depth; // 0.25 (far) .. 1.0 (near)
  final bool isMote;

  const _WaterBubble({
    required this.xNorm,
    required this.yPhase,
    required this.radius,
    required this.riseSpeed,
    required this.swayAmp,
    required this.swayFreq,
    required this.depth,
    required this.isMote,
  });
}

List<_WaterBubble> _generateBubbles({
  required int count,
  required int seed,
  required bool foreground,
}) {
  final rng = math.Random(seed);
  return List.generate(count, (i) {
    final depth = foreground
        ? (0.72 + rng.nextDouble() * 0.28)
        : (0.22 + rng.nextDouble() * 0.72);
    final isMote = !foreground && i % 3 == 0;
    final radius = foreground
        ? (3.2 + rng.nextDouble() * 6.5)
        : (isMote
            ? (1.1 + rng.nextDouble() * 2.0)
            : (2.0 + rng.nextDouble() * 6.8 * depth));
    return _WaterBubble(
      xNorm: rng.nextDouble(),
      yPhase: rng.nextDouble(),
      radius: radius,
      riseSpeed: (isMote ? 0.012 : 0.022) + rng.nextDouble() * 0.036 * depth,
      swayAmp: 10.0 + rng.nextDouble() * 26.0 * depth,
      swayFreq: 0.6 + rng.nextDouble() * 1.1,
      depth: depth,
      isMote: isMote,
    );
  });
}

class _UnderwaterBubblesPainter extends CustomPainter {
  final List<_WaterBubble> bubbles;
  final double time;
  final double scrollPixels;
  final double scrollVel;
  final Offset mouse;
  final bool isForeground;

  _UnderwaterBubblesPainter({
    required this.bubbles,
    required this.time,
    required this.scrollPixels,
    required this.scrollVel,
    required this.mouse,
    required this.isForeground,
  });

  static final Paint _rimPaint = Paint()..style = PaintingStyle.stroke;
  static final Paint _fillPaint = Paint()..style = PaintingStyle.fill;
  static final Paint _glintPaint = Paint()..style = PaintingStyle.fill;
  static final Paint _washPaint = Paint();

  @override
  void paint(Canvas canvas, Size size) {
    if (size.width <= 0 || size.height <= 0) return;

    final h = size.height;
    final w = size.width;
    final speed = scrollVel.abs().clamp(0.0, 1.2);
    final mousePx = Offset(mouse.dx * w, mouse.dy * h);

    final rimPaint = _rimPaint;
    final fillPaint = _fillPaint;
    final glintPaint = _glintPaint;

    for (final b in bubbles) {
      // Natural upward buoyancy + strong depth-layered scroll parallax
      final parallaxShift = (scrollPixels * (0.28 + b.depth * 0.72)) / h;
      double yNorm = (b.yPhase - time * b.riseSpeed - parallaxShift) % 1.0;
      if (yNorm < 0) yNorm += 1.0;

      // Sinusoidal underwater drift + gentle scroll-wake swirl
      final wakeSwirl =
          math.sin(yNorm * 9.0 + time * 2.4 + b.xNorm * 6.28) * scrollVel * 18.0 * b.depth;
      double x = b.xNorm * w +
          math.sin(time * b.swayFreq + b.yPhase * 12.0) * b.swayAmp +
          wakeSwirl;
      final y = yNorm * (h + 40) - 20;

      // Subtle hydrodynamic push away from pointer
      final dx = x - mousePx.dx;
      final dy = y - mousePx.dy;
      final distSq = dx * dx + dy * dy;
      if (distSq < 18000 && distSq > 1.0) {
        final dist = math.sqrt(distSq);
        final push = (1.0 - dist / 134.0) * 18.0 * b.depth;
        x += (dx / dist) * push;
      }

      if (b.isMote) {
        final alpha = (0.14 + 0.16 * math.sin(time * 1.8 + b.yPhase * 9.0)) *
            (1.0 + speed * 0.45);
        fillPaint.color = const Color(0xFF7DD3FC).withValues(alpha: alpha.clamp(0.04, 0.42));
        canvas.drawCircle(Offset(x, y), b.radius, fillPaint);
        continue;
      }

      final baseAlpha = isForeground
          ? (0.04 + b.depth * 0.04)
          : (0.05 + b.depth * 0.09);
      final alpha = (baseAlpha * (1.0 + speed * 0.35)).clamp(0.02, 0.20);

      // Slight vertical stretch while rapidly scrolling through water
      final stretchY = 1.0 + speed * 0.22 * b.depth;
      final rx = b.radius / math.sqrt(stretchY);
      final ry = b.radius * stretchY;
      final oval = Rect.fromCenter(
        center: Offset(x, y),
        width: rx * 2.0,
        height: ry * 2.0,
      );

      // Translucent aqua interior
      fillPaint.color = const Color(0xFF38BDF8).withValues(alpha: alpha * 0.22);
      canvas.drawOval(oval, fillPaint);

      // Crisp refractive rim
      rimPaint
        ..strokeWidth = isForeground ? 0.9 : (0.7 + b.depth * 0.6)
        ..color = const Color(0xFFBAE6FD).withValues(alpha: alpha * 0.85);
      canvas.drawOval(oval, rimPaint);

      // Top-left water specular glint dot inside bubble
      glintPaint.color = Colors.white.withValues(alpha: (alpha * 1.15).clamp(0.0, 0.95));
      canvas.drawCircle(
        Offset(x - rx * 0.32, y - ry * 0.32),
        (b.radius * 0.24).clamp(0.8, 2.2),
        glintPaint,
      );
    }

    // Foreground ultra-subtle water-refraction caustic light wash during scroll
    if (isForeground && speed > 0.015) {
      final washAlpha = (speed * 0.085).clamp(0.0, 0.09);
      final waveY = ((scrollPixels * 0.35 + time * 90.0) % (h + 260)) - 130;
      final bandRect = Rect.fromLTWH(0, waveY - 120, w, 240);
      _washPaint.shader = LinearGradient(
        begin: Alignment.topCenter,
        end: Alignment.bottomCenter,
        colors: [
          Colors.transparent,
          const Color(0xFF67E8F9).withValues(alpha: washAlpha),
          Colors.transparent,
        ],
      ).createShader(bandRect);
      canvas.drawRect(bandRect, _washPaint);

      // Subtle liquid edge shimmer along top/bottom in scroll direction
      final edgeHeight = (72.0 + speed * 48.0).clamp(60.0, 130.0);
      final scrollingDown = scrollVel >= 0;
      final edgeRect = scrollingDown
          ? Rect.fromLTWH(0, h - edgeHeight, w, edgeHeight)
          : Rect.fromLTWH(0, 0, w, edgeHeight);
      _washPaint.shader = LinearGradient(
        begin: scrollingDown ? Alignment.bottomCenter : Alignment.topCenter,
        end: scrollingDown ? Alignment.topCenter : Alignment.bottomCenter,
        colors: [
          const Color(0xFF22D3EE)
              .withValues(alpha: (speed * 0.14).clamp(0.0, 0.14)),
          Colors.transparent,
        ],
      ).createShader(edgeRect);
      canvas.drawRect(edgeRect, _washPaint);
      _washPaint.shader = null;
    }
  }

  @override
  bool shouldRepaint(covariant _UnderwaterBubblesPainter oldDelegate) {
    return oldDelegate.time != time ||
        oldDelegate.scrollPixels != scrollPixels ||
        oldDelegate.scrollVel != scrollVel ||
        oldDelegate.mouse != mouse;
  }
}

class _WaterRippleSlot {
  double x = 0.5;
  double y = 0.5;
  double age = 0.0;
  double strength = 0.0;
}

class _LiquidShaderPainter extends CustomPainter {
  final ui.FragmentShader shader;
  final ui.Image oceanImage;
  final double time;
  final Offset mouse;
  final double scroll;
  final double scrollVel;
  final List<_WaterRippleSlot> rippleSlots;

  _LiquidShaderPainter({
    required this.shader,
    required this.oceanImage,
    required this.time,
    required this.mouse,
    required this.scroll,
    required this.scrollVel,
    required this.rippleSlots,
  });

  static final Paint _shaderPaint = Paint();

  @override
  void paint(Canvas canvas, Size size) {
    shader.setFloat(0, size.width);
    shader.setFloat(1, size.height);
    shader.setFloat(2, time);
    shader.setFloat(3, mouse.dx);
    shader.setFloat(4, mouse.dy);
    shader.setFloat(5, scroll);
    shader.setFloat(6, scrollVel);

    int offset = 7;
    for (int i = 0; i < 8; i++) {
      final slot = rippleSlots[i];
      shader.setFloat(offset++, slot.x);
      shader.setFloat(offset++, slot.y);
      shader.setFloat(offset++, slot.age);
      shader.setFloat(offset++, slot.strength);
    }
    shader.setFloat(offset++, oceanImage.width.toDouble());
    shader.setFloat(offset++, oceanImage.height.toDouble());
    shader.setImageSampler(0, oceanImage);

    _shaderPaint.shader = shader;
    canvas.drawRect(Offset.zero & size, _shaderPaint);
  }

  @override
  bool shouldRepaint(covariant _LiquidShaderPainter oldDelegate) {
    return oldDelegate.time != time ||
        oldDelegate.mouse != mouse ||
        oldDelegate.scroll != scroll ||
        oldDelegate.scrollVel != scrollVel ||
        oldDelegate.oceanImage != oceanImage;
  }
}

class _FallbackOceanPainter extends CustomPainter {
  final double time;
  final Offset mouse;
  final double scroll;
  final double scrollVel;

  _FallbackOceanPainter({
    required this.time,
    required this.mouse,
    required this.scroll,
    required this.scrollVel,
  });

  @override
  void paint(Canvas canvas, Size size) {
    final rect = Offset.zero & size;
    final topColor = Color.lerp(
      const Color(0xFF093B57),
      const Color(0xFF041A32),
      scroll.clamp(0.0, 1.0),
    )!;
    final bottomColor = Color.lerp(
      const Color(0xFF041B30),
      LiquidColors.abyss,
      scroll.clamp(0.0, 1.0),
    )!;

    canvas.drawRect(
      rect,
      Paint()
        ..shader = LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: [topColor, bottomColor],
        ).createShader(rect),
    );

    // Layered sinusoidal water wave bands as instant first-frame fallback
    for (int layer = 0; layer < 4; layer++) {
      final path = Path();
      final baseY = size.height * (0.2 + layer * 0.22) -
          (scroll * size.height * (0.12 + layer * 0.08)) % size.height;
      final amp = 18.0 + layer * 8.0 + scrollVel.abs() * 14.0;
      path.moveTo(0, size.height);
      for (double x = 0; x <= size.width; x += 32) {
        final y = baseY +
            math.sin(x * 0.008 + time * (0.9 + layer * 0.25) + layer) * amp;
        path.lineTo(x, y);
      }
      path.lineTo(size.width, size.height);
      path.close();

      canvas.drawPath(
        path,
        Paint()
          ..color = LiquidColors.cyan.withValues(alpha: 0.045 + layer * 0.012),
      );
    }

    final mouseCenter = Offset(mouse.dx * size.width, mouse.dy * size.height);
    final mr = size.shortestSide * 0.34;
    canvas.drawCircle(
      mouseCenter,
      mr,
      Paint()
        ..shader = RadialGradient(
          colors: [
            LiquidColors.sky.withValues(alpha: 0.14),
            Colors.transparent,
          ],
        ).createShader(Rect.fromCircle(center: mouseCenter, radius: mr)),
    );
  }

  @override
  bool shouldRepaint(covariant _FallbackOceanPainter oldDelegate) =>
      oldDelegate.time != time ||
      oldDelegate.mouse != mouse ||
      oldDelegate.scroll != scroll ||
      oldDelegate.scrollVel != scrollVel;
}
