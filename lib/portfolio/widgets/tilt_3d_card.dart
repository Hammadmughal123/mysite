import 'package:flutter/material.dart';
import '../theme/liquid_theme.dart';

/// Hardware-accelerated 3D perspective tilt card with dynamic cursor-tracking
/// liquid specular spotlight. Uses a local ValueNotifier inside RepaintBoundary
/// so hover motion never triggers parent rebuilds.
class Tilt3DCard extends StatefulWidget {
  final Widget child;
  final EdgeInsetsGeometry padding;
  final double borderRadius;
  final double maxTiltRadians;
  final double hoverLift;
  final VoidCallback? onTap;
  final bool highlighted;

  const Tilt3DCard({
    super.key,
    required this.child,
    this.padding = const EdgeInsets.all(24),
    this.borderRadius = 24,
    this.maxTiltRadians = 0.085,
    this.hoverLift = -6.0,
    this.onTap,
    this.highlighted = false,
  });

  @override
  State<Tilt3DCard> createState() => _Tilt3DCardState();
}

class _Tilt3DCardState extends State<Tilt3DCard> {
  final ValueNotifier<_TiltState> _tilt =
      ValueNotifier<_TiltState>(_TiltState.idle);

  @override
  void dispose() {
    _tilt.dispose();
    super.dispose();
  }

  void _onHover(PointerEvent event, Size size) {
    if (size.width <= 0 || size.height <= 0) return;
    final nx = (event.localPosition.dx / size.width).clamp(0.0, 1.0);
    final ny = (event.localPosition.dy / size.height).clamp(0.0, 1.0);
    _tilt.value = _TiltState(hovered: true, nx: nx, ny: ny);
  }

  void _onExit(PointerEvent _) {
    _tilt.value = _TiltState.idle;
  }

  @override
  Widget build(BuildContext context) {
    // On mobile viewports skip 3D hover tilt wrappers for zero-overhead native scroll
    if (MediaQuery.sizeOf(context).width < 720) {
      final card = Container(
        decoration: LiquidColors.glassCard(
          radius: widget.borderRadius,
          highlighted: widget.highlighted,
        ),
        padding: widget.padding,
        child: widget.child,
      );
      if (widget.onTap == null) return card;
      return GestureDetector(onTap: widget.onTap, child: card);
    }

    return RepaintBoundary(
      child: LayoutBuilder(
        builder: (context, constraints) {
          return MouseRegion(
            cursor: widget.onTap != null
                ? SystemMouseCursors.click
                : MouseCursor.defer,
            onHover: (e) {
              final box = context.findRenderObject() as RenderBox?;
              if (box != null) _onHover(e, box.size);
            },
            onExit: _onExit,
            child: GestureDetector(
              onTap: widget.onTap,
              child: ValueListenableBuilder<_TiltState>(
                valueListenable: _tilt,
                builder: (context, state, child) {
                  final rx = state.hovered
                      ? (0.5 - state.ny) * 2.0 * widget.maxTiltRadians
                      : 0.0;
                  final ry = state.hovered
                      ? (state.nx - 0.5) * 2.0 * widget.maxTiltRadians
                      : 0.0;
                  final ty = state.hovered ? widget.hoverLift : 0.0;

                  final matrix = Matrix4.identity()
                    ..setEntry(3, 2, 0.0011)
                    ..setTranslationRaw(0.0, ty, 0.0)
                    ..rotateX(rx)
                    ..rotateY(ry);

                  return AnimatedContainer(
                    duration: const Duration(milliseconds: 180),
                    curve: Curves.easeOutCubic,
                    transform: matrix,
                    transformAlignment: Alignment.center,
                    decoration: LiquidColors.glassCard(
                      radius: widget.borderRadius,
                      highlighted: widget.highlighted || state.hovered,
                    ),
                    child: ClipRRect(
                      borderRadius: BorderRadius.circular(widget.borderRadius),
                      clipBehavior: Clip.hardEdge,
                      child: Stack(
                        children: [
                          // Dynamic cursor-following liquid specular highlight
                          if (state.hovered)
                            Positioned.fill(
                              child: IgnorePointer(
                                child: DecoratedBox(
                                  decoration: BoxDecoration(
                                    gradient: RadialGradient(
                                      center: Alignment(
                                        state.nx * 2 - 1,
                                        state.ny * 2 - 1,
                                      ),
                                      radius: 0.85,
                                      colors: [
                                        LiquidColors.cyan
                                            .withValues(alpha: 0.16),
                                        LiquidColors.indigo
                                            .withValues(alpha: 0.07),
                                        Colors.transparent,
                                      ],
                                      stops: const [0.0, 0.45, 1.0],
                                    ),
                                  ),
                                ),
                              ),
                            ),
                          Padding(
                            padding: widget.padding,
                            child: child,
                          ),
                        ],
                      ),
                    ),
                  );
                },
                child: widget.child,
              ),
            ),
          );
        },
      ),
    );
  }
}

class _TiltState {
  final bool hovered;
  final double nx;
  final double ny;

  const _TiltState({
    required this.hovered,
    required this.nx,
    required this.ny,
  });

  static const idle = _TiltState(hovered: false, nx: 0.5, ny: 0.5);
}
