import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import '../data/portfolio_data.dart';
import '../theme/liquid_theme.dart';
import '../widgets/section_header.dart';
import '../widgets/smooth_scroll_reveal.dart';
import '../widgets/tilt_3d_card.dart';

class ExpertiseSection extends StatelessWidget {
  const ExpertiseSection({super.key});

  @override
  Widget build(BuildContext context) {
    final hPad = LiquidBreakpoints.horizontalPadding(context);

    return Padding(
      padding: EdgeInsets.symmetric(horizontal: hPad, vertical: 72),
      child: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 1180),
          child: Column(
            children: [
              const SmoothScrollReveal(
                direction: RevealDirection.bottom,
                distance: 28,
                duration: Duration(milliseconds: 650),
                child: SectionHeader(
                  tag: '03 / Technical Matrix',
                  titlePrefix: 'Technical',
                  titleHighlight: 'Expertise',
                  subtitle:
                      'Production-tested integrations across real-time media, cloud sync, maps, payments, and modern Flutter state architectures.',
                  centered: true,
                ),
              ),
              const SizedBox(height: 36),
              const SmoothScrollReveal(
                direction: RevealDirection.bottom,
                distance: 24,
                delay: Duration(milliseconds: 80),
                duration: Duration(milliseconds: 680),
                child: _TechMarqueeStrip(),
              ),
              const SizedBox(height: 36),
              LayoutBuilder(
                builder: (context, constraints) {
                  final cols = constraints.maxWidth >= 960
                      ? 3
                      : (constraints.maxWidth >= 640 ? 2 : 1);
                  const spacing = 20.0;
                  final itemWidth =
                      (constraints.maxWidth - spacing * (cols - 1)) / cols;

                  return Wrap(
                    spacing: spacing,
                    runSpacing: spacing,
                    children: List.generate(PortfolioData.expertise.length, (i) {
                      final item = PortfolioData.expertise[i];
                      final col = i % cols;
                      final dir = cols == 3
                          ? (col == 0
                              ? RevealDirection.left
                              : (col == 2
                                  ? RevealDirection.right
                                  : RevealDirection.bottom))
                          : (cols == 2
                              ? (col == 0
                                  ? RevealDirection.left
                                  : RevealDirection.right)
                              : RevealDirection.bottom);
                      return SizedBox(
                        width: itemWidth,
                        child: SmoothScrollReveal(
                          direction: dir,
                          distance: 38,
                          delay: Duration(milliseconds: col * 90),
                          duration: const Duration(milliseconds: 700),
                          child: Tilt3DCard(
                          padding: const EdgeInsets.all(24),
                          borderRadius: 24,
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Container(
                                width: 48,
                                height: 48,
                                decoration: BoxDecoration(
                                  borderRadius: BorderRadius.circular(15),
                                  gradient: LinearGradient(
                                    begin: Alignment.topLeft,
                                    end: Alignment.bottomRight,
                                    colors: [
                                      LiquidColors.cyan.withValues(alpha: 0.22),
                                      LiquidColors.indigo
                                          .withValues(alpha: 0.22),
                                    ],
                                  ),
                                  border: Border.all(
                                    color:
                                        LiquidColors.cyan.withValues(alpha: 0.35),
                                  ),
                                ),
                                child: Icon(
                                  item.icon,
                                  color: LiquidColors.cyan,
                                  size: 23,
                                ),
                              ),
                              const SizedBox(height: 18),
                              Text(
                                item.title,
                                style: const TextStyle(
                                  fontSize: 18.5,
                                  fontWeight: FontWeight.w700,
                                  color: Colors.white,
                                  letterSpacing: -0.3,
                                ),
                              ),
                              const SizedBox(height: 10),
                              Text(
                                item.description,
                                style: const TextStyle(
                                  fontSize: 13.5,
                                  height: 1.62,
                                  color: LiquidColors.textSecondary,
                                ),
                              ),
                              const SizedBox(height: 18),
                              Wrap(
                                spacing: 7,
                                runSpacing: 7,
                                children: item.technologies.map((tech) {
                                  return Container(
                                    padding: const EdgeInsets.symmetric(
                                      horizontal: 10,
                                      vertical: 5,
                                    ),
                                    decoration: BoxDecoration(
                                      borderRadius: BorderRadius.circular(9),
                                      color:
                                          Colors.white.withValues(alpha: 0.05),
                                      border: Border.all(
                                        color: Colors.white
                                            .withValues(alpha: 0.11),
                                      ),
                                    ),
                                    child: Text(
                                      tech,
                                      style: const TextStyle(
                                        fontSize: 11.5,
                                        fontWeight: FontWeight.w500,
                                        color: LiquidColors.textPrimary,
                                      ),
                                    ),
                                  );
                                }).toList(),
                              ),
                            ],
                          ),
                        ),
                      ),
                      );
                    }),
                  );
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _TechMarqueeStrip extends StatefulWidget {
  const _TechMarqueeStrip();

  @override
  State<_TechMarqueeStrip> createState() => _TechMarqueeStripState();
}

class _TechMarqueeStripState extends State<_TechMarqueeStrip>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller;
  ValueListenable<double>? _scrollListenable;
  DateTime _lastCheck = DateTime.fromMillisecondsSinceEpoch(0);

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 32),
    );
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (mounted) _syncVisibility(force: true);
    });
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    final next = PortfolioScrollScope.maybeOf(context);
    if (next != _scrollListenable) {
      _scrollListenable?.removeListener(_onScroll);
      _scrollListenable = next;
      _scrollListenable?.addListener(_onScroll);
    }
  }

  void _onScroll() => _syncVisibility(force: false);

  void _syncVisibility({required bool force}) {
    if (!mounted) return;
    final now = DateTime.now();
    if (!force && now.difference(_lastCheck).inMilliseconds < 140) return;
    _lastCheck = now;

    final ro = context.findRenderObject();
    if (ro is! RenderBox || !ro.attached || !ro.hasSize) return;
    final vh = MediaQuery.sizeOf(context).height;
    final topY = ro.localToGlobal(Offset.zero).dy;
    final bottomY = topY + ro.size.height;
    final visible = bottomY >= -120.0 && topY <= vh + 120.0;

    if (visible && !_controller.isAnimating) {
      _controller.repeat();
    } else if (!visible && _controller.isAnimating) {
      _controller.stop(canceled: false);
    }
  }

  @override
  void dispose() {
    _scrollListenable?.removeListener(_onScroll);
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final items = [...PortfolioData.techMarquee, ...PortfolioData.techMarquee];

    return RepaintBoundary(
      child: Container(
        height: 54,
        decoration: LiquidColors.glassCard(radius: 16),
        clipBehavior: Clip.hardEdge,
        child: Stack(
          children: [
            Positioned.fill(
              child: OverflowBox(
                minWidth: 0,
                maxWidth: double.infinity,
                alignment: Alignment.centerLeft,
                child: AnimatedBuilder(
                  animation: _controller,
                  builder: (context, child) {
                    return FractionalTranslation(
                      translation: Offset(-_controller.value * 0.5, 0),
                      child: child,
                    );
                  },
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: items.map((tech) {
                      return Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 6),
                        child: Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 14,
                            vertical: 7,
                          ),
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(999),
                            color: LiquidColors.cyan.withValues(alpha: 0.08),
                            border: Border.all(
                              color: LiquidColors.cyan.withValues(alpha: 0.24),
                            ),
                          ),
                          child: Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              Container(
                                width: 6,
                                height: 6,
                                decoration: const BoxDecoration(
                                  shape: BoxShape.circle,
                                  color: LiquidColors.cyan,
                                ),
                              ),
                              const SizedBox(width: 8),
                              Text(
                                tech,
                                style: const TextStyle(
                                  fontSize: 12,
                                  fontWeight: FontWeight.w500,
                                  color: Color(0xFFA5F3FC),
                                ),
                              ),
                            ],
                          ),
                        ),
                      );
                    }).toList(),
                  ),
                ),
              ),
            ),
            // Soft left/right fade masks
            Positioned(
              left: 0,
              top: 0,
              bottom: 0,
              width: 48,
              child: IgnorePointer(
                child: DecoratedBox(
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      colors: [
                        LiquidColors.surface,
                        LiquidColors.surface.withValues(alpha: 0),
                      ],
                    ),
                  ),
                ),
              ),
            ),
            Positioned(
              right: 0,
              top: 0,
              bottom: 0,
              width: 48,
              child: IgnorePointer(
                child: DecoratedBox(
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      colors: [
                        LiquidColors.surface.withValues(alpha: 0),
                        LiquidColors.surface,
                      ],
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
