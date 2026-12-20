import 'dart:async';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';

/// Direction for smooth GPU-composited liquid emergence transitions.
enum RevealDirection {
  left,
  right,
  bottom,
  none,
}

/// Shares the page's scroll pixel notifier with descendant [SmoothScrollReveal]
/// widgets without causing tree rebuilds on scroll.
class PortfolioScrollScope extends InheritedWidget {
  final ValueListenable<double> scrollPixels;

  const PortfolioScrollScope({
    super.key,
    required this.scrollPixels,
    required super.child,
  });

  static ValueListenable<double>? maybeOf(BuildContext context) {
    return context
        .dependOnInheritedWidgetOfExactType<PortfolioScrollScope>()
        ?.scrollPixels;
  }

  @override
  bool updateShouldNotify(PortfolioScrollScope oldWidget) =>
      scrollPixels != oldWidget.scrollPixels;
}

/// High-FPS, bi-directional "emerge from water" entrance widget tuned for both
/// Desktop Web and Mobile screens.
///
/// Uses pure GPU-composited `Matrix4` + `Opacity` inside a `RepaintBoundary`
/// with hysteresis so sections animate smoothly on page load, scroll down,
/// and scroll back up without edge flicker or layout jank.
class SmoothScrollReveal extends StatefulWidget {
  final Widget child;
  final RevealDirection direction;
  final Duration duration;
  final Duration delay;
  final double distance;
  final double initialScale;
  final bool animateOnMount;
  final Curve curve;

  const SmoothScrollReveal({
    super.key,
    required this.child,
    this.direction = RevealDirection.bottom,
    this.duration = const Duration(milliseconds: 800),
    this.delay = Duration.zero,
    this.distance = 48.0,
    this.initialScale = 0.93,
    this.animateOnMount = false,
    this.curve = Curves.easeOutQuint,
  });

  @override
  State<SmoothScrollReveal> createState() => _SmoothScrollRevealState();
}

class _SmoothScrollRevealState extends State<SmoothScrollReveal>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller;
  late final Animation<double> _curved;
  ValueListenable<double>? _scrollListenable;
  Timer? _delayTimer;
  Timer? _settleTimer;
  DateTime _lastCheck = DateTime.fromMillisecondsSinceEpoch(0);
  bool _isVisible = false;
  bool _fromTop = false;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: widget.duration,
    );
    _curved = CurvedAnimation(
      parent: _controller,
      curve: widget.curve,
    );

    if (widget.animateOnMount) {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (mounted) _show(useDelay: true);
      });
    } else {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (mounted) _evaluateViewport(force: true);
      });
    }
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    final next = PortfolioScrollScope.maybeOf(context);
    if (next != _scrollListenable) {
      _scrollListenable?.removeListener(_onScrollChanged);
      _scrollListenable = next;
      _scrollListenable?.addListener(_onScrollChanged);
    }
  }

  void _onScrollChanged() {
    if (!mounted) return;
    // Guaranteed settle check after fast scroll stops so no widget stays blank
    _settleTimer?.cancel();
    _settleTimer = Timer(const Duration(milliseconds: 95), () {
      if (mounted) _evaluateViewport(force: true);
    });

    final now = DateTime.now();
    if (now.difference(_lastCheck).inMilliseconds < 55) return;
    _lastCheck = now;
    _evaluateViewport(force: false);
  }

  void _evaluateViewport({required bool force}) {
    if (!mounted) return;

    // Hero / top-of-page safety net: never stay blank when scrolled near top
    if (widget.animateOnMount && (_scrollListenable?.value ?? 0.0) <= 100.0) {
      if (!_isVisible) {
        _fromTop = true;
        _show(useDelay: false);
      }
      return;
    }

    final renderObject = context.findRenderObject();
    if (renderObject is! RenderBox ||
        !renderObject.attached ||
        !renderObject.hasSize) {
      return;
    }

    final size = MediaQuery.sizeOf(context);
    final viewportHeight = size.height;
    final isMobile = size.width < 720;
    final topY = renderObject.localToGlobal(Offset.zero).dy;
    final bottomY = topY + renderObject.size.height;

    final enterThreshold = isMobile ? 0.98 : 0.95;
    final inView =
        topY <= viewportHeight * enterThreshold && bottomY >= 16.0;
    // Generous off-screen margin prevents edge flicker while enabling repeat on scroll up/down
    final completelyOffScreen =
        bottomY < -120.0 || topY > viewportHeight + 120.0;

    if (inView && !_isVisible) {
      _show(useDelay: !_fromTop && (!isMobile || widget.animateOnMount));
    } else if (completelyOffScreen && _isVisible) {
      _isVisible = false;
      _fromTop = bottomY < -120.0;
      _delayTimer?.cancel();
      _controller.stop();
      _controller.value = 0.0;
    }
  }

  void _show({required bool useDelay}) {
    if (_isVisible || !mounted) return;
    _isVisible = true;
    _delayTimer?.cancel();

    if (!useDelay || widget.delay == Duration.zero) {
      _controller.forward(from: 0.0);
    } else {
      _delayTimer = Timer(widget.delay, () {
        if (mounted && _isVisible) {
          _controller.forward(from: 0.0);
        }
      });
    }
  }

  @override
  void dispose() {
    _delayTimer?.cancel();
    _settleTimer?.cancel();
    _scrollListenable?.removeListener(_onScrollChanged);
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final isMobile = MediaQuery.sizeOf(context).width < 720;
    // On narrow mobile screens keep horizontal slide gentle to prevent edge clipping,
    // emphasizing buoyant vertical emergence instead.
    final effectiveX = isMobile ? widget.distance * 0.35 : widget.distance;
    final dx = widget.direction == RevealDirection.left
        ? -effectiveX
        : (widget.direction == RevealDirection.right ? effectiveX : 0.0);
    final baseDy = widget.direction == RevealDirection.bottom
        ? (isMobile ? 38.0 : widget.distance)
        : (isMobile ? 32.0 : 26.0);

    return RepaintBoundary(
      child: AnimatedBuilder(
        animation: _curved,
        builder: (context, child) {
          final v = _curved.value;
          final inv = 1.0 - v;

          final signedDy = _fromTop ? -baseDy * 0.65 : baseDy;
          final tx = dx * inv;
          final ty = signedDy * inv;
          final scale = widget.initialScale + (1.0 - widget.initialScale) * v;
          final pitchX = (_fromTop ? -0.05 : 0.06) * inv;

          final matrix = Matrix4.identity()
            ..setEntry(3, 2, 0.0009)
            ..setTranslationRaw(tx, ty, 0.0)
            ..rotateX(pitchX)
            ..scaleByDouble(scale, scale, 1.0, 1.0);

          return Opacity(
            opacity: v.clamp(0.0, 1.0),
            child: Transform(
              alignment: Alignment.center,
              transform: matrix,
              child: child,
            ),
          );
        },
        child: widget.child,
      ),
    );
  }
}
