import 'dart:async';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';

/// Direction for smooth Framer-Motion-style entrance transitions.
enum RevealDirection {
  left,
  right,
  bottom,
  none,
}

/// Shares centralized throttled scroll visibility ticks & raw scroll pixels
/// with descendant widgets without rebuilding the tree on scroll.
class PortfolioScrollScope extends InheritedWidget {
  final ValueListenable<double> scrollPixels;
  final ValueListenable<int> visibilityTick;

  const PortfolioScrollScope({
    super.key,
    required this.scrollPixels,
    required this.visibilityTick,
    required super.child,
  });

  static ValueListenable<double>? maybeOf(BuildContext context) {
    return context
        .dependOnInheritedWidgetOfExactType<PortfolioScrollScope>()
        ?.scrollPixels;
  }

  static ValueListenable<int>? visibilityTickOf(BuildContext context) {
    return context
        .dependOnInheritedWidgetOfExactType<PortfolioScrollScope>()
        ?.visibilityTick;
  }

  @override
  bool updateShouldNotify(PortfolioScrollScope oldWidget) =>
      scrollPixels != oldWidget.scrollPixels ||
      visibilityTick != oldWidget.visibilityTick;
}

/// Zero-lag bi-directional scroll reveal engineered for Desktop Web + instant
/// static smoothness on Mobile:
///
/// - **Desktop Web (>= 720px)**: Animates smoothly with crisp pixel-exact
///   directional glide + fade EVERY time a section enters the viewport (both
///   scrolling down AND scrolling back up). Uses a single centralized throttled
///   tick from [PortfolioScrollScope] (zero per-widget Timer spam!).
/// - **Mobile (< 720px)**: All scroll-triggered animations are completely OFF
///   (zero scroll listeners, zero animation overhead) EXCEPT widgets explicitly
///   marked `animateOnMobile: true` (used solely for the Hero portrait's smooth
///   initial entrance).
class SmoothScrollReveal extends StatefulWidget {
  final Widget child;
  final RevealDirection direction;
  final Duration duration;
  final Duration delay;
  final double distance;
  final double initialScale;
  final bool animateOnMount;
  final bool animateOnMobile;
  final Curve curve;

  const SmoothScrollReveal({
    super.key,
    required this.child,
    this.direction = RevealDirection.bottom,
    this.duration = const Duration(milliseconds: 520),
    this.delay = Duration.zero,
    this.distance = 32.0,
    this.initialScale = 1.0,
    this.animateOnMount = false,
    this.animateOnMobile = false,
    this.curve = Curves.easeOutQuart,
  });

  @override
  State<SmoothScrollReveal> createState() => _SmoothScrollRevealState();
}

class _SmoothScrollRevealState extends State<SmoothScrollReveal>
    with SingleTickerProviderStateMixin {
  AnimationController? _controller;
  CurvedAnimation? _curved;
  ValueListenable<int>? _visTickListenable;
  ValueListenable<double>? _scrollPixelsListenable;
  Timer? _delayTimer;

  bool _isMobile = false;
  bool _initializedMode = false;
  bool _isVisible = false;
  bool _fromTop = false;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    final isMobile = MediaQuery.sizeOf(context).width <= 760;

    if (!_initializedMode || isMobile != _isMobile) {
      _initializedMode = true;
      _isMobile = isMobile;
      _configureMode();
    }

    // Only attach centralized scroll visibility tick on Desktop Web
    final nextTick =
        _isMobile ? null : PortfolioScrollScope.visibilityTickOf(context);
    final nextScroll =
        _isMobile ? null : PortfolioScrollScope.maybeOf(context);
    _scrollPixelsListenable = nextScroll;

    if (nextTick != _visTickListenable) {
      _visTickListenable?.removeListener(_evaluateViewport);
      _visTickListenable = nextTick;
      _visTickListenable?.addListener(_evaluateViewport);
    }
  }

  void _configureMode() {
    final shouldAnimate = !_isMobile || widget.animateOnMobile;

    if (!shouldAnimate) {
      _delayTimer?.cancel();
      _visTickListenable?.removeListener(_evaluateViewport);
      _visTickListenable = null;
      _curved?.dispose();
      _curved = null;
      _controller?.dispose();
      _controller = null;
      _isVisible = true;
      return;
    }

    if (_controller == null) {
      final effectiveMs = widget.duration.inMilliseconds.clamp(340, 560);
      _controller = AnimationController(
        vsync: this,
        duration: Duration(milliseconds: effectiveMs),
      );
      _curved = CurvedAnimation(
        parent: _controller!,
        curve: Curves.easeOutQuart,
      );
    }

    if (_isMobile && widget.animateOnMobile) {
      // Mobile photo-only initial entrance (plays smoothly once on first load)
      if (!_isVisible) {
        WidgetsBinding.instance.addPostFrameCallback((_) {
          if (mounted) _show(useDelay: false);
        });
      }
      return;
    }

    if (widget.animateOnMount) {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (mounted) _show(useDelay: true);
      });
    } else {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (mounted) _evaluateViewport();
      });
    }
  }

  void _evaluateViewport() {
    if (!mounted || _isMobile || _controller == null) return;

    final scrollPx = _scrollPixelsListenable?.value ?? 0.0;
    if (widget.animateOnMount && scrollPx <= 80.0) {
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

    final viewportHeight = MediaQuery.sizeOf(context).height;
    final topY = renderObject.localToGlobal(Offset.zero).dy;
    final bottomY = topY + renderObject.size.height;

    final inView = topY <= viewportHeight * 0.94 && bottomY >= 24.0;
    final offScreen = bottomY < -48.0 || topY > viewportHeight + 48.0;

    if (inView && !_isVisible) {
      _show(useDelay: !_fromTop);
    } else if (offScreen && _isVisible) {
      _isVisible = false;
      _fromTop = bottomY < -48.0;
      _delayTimer?.cancel();
      _controller!.stop();
      _controller!.value = 0.0;
    }
  }

  void _show({required bool useDelay}) {
    final ctrl = _controller;
    if (_isVisible || !mounted || ctrl == null) return;
    _isVisible = true;
    _delayTimer?.cancel();

    final clampedDelayMs = widget.delay.inMilliseconds.clamp(0, 170);
    if (!useDelay || clampedDelayMs == 0) {
      ctrl.forward(from: 0.0);
    } else {
      _delayTimer = Timer(Duration(milliseconds: clampedDelayMs), () {
        if (mounted && _isVisible && _controller != null) {
          _controller!.forward(from: 0.0);
        }
      });
    }
  }

  @override
  void dispose() {
    _delayTimer?.cancel();
    _visTickListenable?.removeListener(_evaluateViewport);
    _curved?.dispose();
    _controller?.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    // Mobile non-hero widgets: ZERO animation wrappers, instant 60fps render
    if (_controller == null || _curved == null) {
      return widget.child;
    }

    final dist = widget.distance.clamp(22.0, 38.0);
    final double dx;
    switch (widget.direction) {
      case RevealDirection.left:
        dx = -dist * 0.85;
        break;
      case RevealDirection.right:
        dx = dist * 0.85;
        break;
      case RevealDirection.bottom:
      case RevealDirection.none:
        dx = 0.0;
        break;
    }
    final double dyMag =
        widget.direction == RevealDirection.none ? 0.0 : dist;

    // Native GPU FadeTransition + lightweight 2D Transform.translate (zero saveLayer FBO)
    return RepaintBoundary(
      child: FadeTransition(
        opacity: _curved!,
        child: AnimatedBuilder(
          animation: _curved!,
          child: widget.child,
          builder: (context, child) {
            final inv = 1.0 - _curved!.value;
            if (inv <= 0.001) return child!;
            final dy = (_fromTop ? -dyMag * 0.78 : dyMag) * inv;
            return Transform.translate(
              offset: Offset(dx * inv, dy),
              child: child,
            );
          },
        ),
      ),
    );
  }
}
