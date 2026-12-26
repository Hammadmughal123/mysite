import 'dart:ui' show FontFeature;
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import '../data/portfolio_data.dart';
import '../theme/liquid_theme.dart';
import '../widgets/smooth_scroll_reveal.dart';

/// Dashing Spaced Luminous Bento Showcase for `03 / Technical Expertise`.
///
/// Design:
/// - Individual floating frosted cards with generous 20px gaps so the starry
///   Milky Way sky breathes cleanly between cards (never a heavy fused table!)
/// - Top spotlight 2-card power row dedicated to Ads (Google AdMob, Meta Ads)
///   and In-App Purchases (Android Play Billing, iOS StoreKit, RevenueCat)
/// - Crisp 2x2 Bento grid below for Architecture, Real-Time, Cloud, and Geo/Push
/// - Each card features its own 1px luminous gradient rim, corner radial accent
///   glow, top specular reflection line, and zero-lag hover elevation
/// - Zero `AnimatedContainer`, zero `BoxShadow` blur, zero `ClipRRect` overhead.
class ExpertiseSection extends StatefulWidget {
  const ExpertiseSection({super.key});

  @override
  State<ExpertiseSection> createState() => _ExpertiseSectionState();
}

class _ExpertiseSectionState extends State<ExpertiseSection> {
  String _selectedFilter = 'All';

  static const List<String> _filters = [
    'All',
    'Monetization',
    'Core & Native',
    'Cloud & Live',
  ];

  @override
  Widget build(BuildContext context) {
    final screenW = MediaQuery.sizeOf(context).width;
    final isDesktop = screenW >= 960;
    final isMobile = screenW < 720;
    final hPad = LiquidBreakpoints.horizontalPadding(context);

    final filtered = _selectedFilter == 'All'
        ? PortfolioData.expertise
        : PortfolioData.expertise
            .where((e) => e.category == _selectedFilter)
            .toList();

    return Padding(
      padding: EdgeInsets.symmetric(
        horizontal: hPad,
        vertical: isDesktop ? 104 : 68,
      ),
      child: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 1180),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Split Editorial Header + Interactive Category Filter Pills
              SmoothScrollReveal(
                direction: RevealDirection.bottom,
                duration: const Duration(milliseconds: 460),
                child: _ExpertiseHeader(
                  isDesktop: isDesktop,
                  filters: _filters,
                  selectedFilter: _selectedFilter,
                  onSelectFilter: (f) => setState(() => _selectedFilter = f),
                ),
              ),
              const SizedBox(height: 28),

              // Sleek Color-Dotted Tech Marquee Ribbon
              SmoothScrollReveal(
                direction: RevealDirection.bottom,
                delay: const Duration(milliseconds: 50),
                child: _TechMarqueeStrip(isMobile: isMobile),
              ),
              const SizedBox(height: 30),

              // Spaced Luminous Floating Bento Cards
              AnimatedSwitcher(
                duration: const Duration(milliseconds: 220),
                switchInCurve: Curves.easeOutCubic,
                child: _buildBentoCards(
                  filtered,
                  key: ValueKey<String>(_selectedFilter),
                  screenW: screenW,
                  isMobile: isMobile,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildBentoCards(
    List<ExpertiseData> items, {
    required Key key,
    required double screenW,
    required bool isMobile,
  }) {
    if (isMobile) {
      return Column(
        key: key,
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: List.generate(items.length, (i) {
          return Padding(
            padding: EdgeInsets.only(bottom: i < items.length - 1 ? 16 : 0),
            child: _ExpertiseBentoCard(
              item: items[i],
              isMobile: true,
              featured: _selectedFilter == 'All' && i < 2,
            ),
          );
        }),
      );
    }

    // Desktop / Tablet: Clean 2-column generous Bento rows with 20px breathing gaps
    // (Top 2 Monetization & IAP cards stand out as wide hero-tier power cards!)
    const gap = 20.0;
    final rows = <Widget>[];
    for (int start = 0; start < items.length; start += 2) {
      final hasSecond = start + 1 < items.length;
      final isFeaturedRow = _selectedFilter == 'All' && start == 0;
      rows.add(
        Padding(
          padding: EdgeInsets.only(bottom: start + 2 < items.length ? gap : 0),
          child: IntrinsicHeight(
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Expanded(
                  child: SmoothScrollReveal(
                    direction: RevealDirection.left,
                    delay: Duration(milliseconds: (start ~/ 2) * 55),
                    child: _ExpertiseBentoCard(
                      item: items[start],
                      isMobile: false,
                      featured: isFeaturedRow,
                    ),
                  ),
                ),
                if (hasSecond) ...[
                  const SizedBox(width: gap),
                  Expanded(
                    child: SmoothScrollReveal(
                      direction: RevealDirection.right,
                      delay: Duration(milliseconds: (start ~/ 2) * 55 + 65),
                      child: _ExpertiseBentoCard(
                        item: items[start + 1],
                        isMobile: false,
                        featured: isFeaturedRow,
                      ),
                    ),
                  ),
                ],
              ],
            ),
          ),
        ),
      );
    }

    return Column(
      key: key,
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: rows,
    );
  }
}

class _ExpertiseHeader extends StatelessWidget {
  final bool isDesktop;
  final List<String> filters;
  final String selectedFilter;
  final ValueChanged<String> onSelectFilter;

  const _ExpertiseHeader({
    required this.isDesktop,
    required this.filters,
    required this.selectedFilter,
    required this.onSelectFilter,
  });

  @override
  Widget build(BuildContext context) {
    final titleSize = isDesktop ? 44.0 : 30.0;

    final titleBlock = Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              width: 24,
              height: 1.8,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(2),
                gradient: LiquidColors.liquidAccentGradient,
              ),
            ),
            const SizedBox(width: 10),
            const Text(
              '03  /  TECHNICAL MATRIX',
              style: TextStyle(
                fontSize: 11.5,
                fontWeight: FontWeight.w600,
                letterSpacing: 2.2,
                color: LiquidColors.cyan,
                fontFeatures: [FontFeature.tabularFigures()],
              ),
            ),
          ],
        ),
        const SizedBox(height: 14),
        Wrap(
          crossAxisAlignment: WrapCrossAlignment.center,
          children: [
            Text(
              'Technical ',
              style: TextStyle(
                fontSize: titleSize,
                fontWeight: FontWeight.w700,
                letterSpacing: -1.3,
                height: 1.12,
                color: Colors.white,
              ),
            ),
            GradientText(
              'Expertise',
              style: TextStyle(
                fontSize: titleSize,
                fontWeight: FontWeight.w700,
                letterSpacing: -1.3,
                height: 1.12,
              ),
            ),
          ],
        ),
        const SizedBox(height: 10),
         ConstrainedBox(
          constraints:const BoxConstraints(maxWidth: 560),
          child:const Text(
            'Production-tested mobile systems across Google AdMob & Meta Ads monetization, Android/iOS in-app purchases, real-time media, and native architecture.',
            style: TextStyle(
              fontSize: 14.5,
              height: 1.62,
              color: LiquidColors.textMuted,
            ),
          ),
        ),
      ],
    );

    final filterBar = Container(
      padding: const EdgeInsets.all(4),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(12),
        color: const Color(0xCC060D1C),
        border: Border.all(color: const Color(0x2694A3B8)),
      ),
      child: Wrap(
        spacing: 4,
        runSpacing: 4,
        children: filters.map((f) {
          final active = f == selectedFilter;
          return MouseRegion(
            cursor: SystemMouseCursors.click,
            child: GestureDetector(
              onTap: () => onSelectFilter(f),
              child: Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 13,
                  vertical: 7.5,
                ),
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(8),
                  color: active
                      ? LiquidColors.cyan.withValues(alpha: 0.16)
                      : Colors.transparent,
                  border: Border.all(
                    color: active
                        ? LiquidColors.cyan.withValues(alpha: 0.48)
                        : Colors.transparent,
                  ),
                ),
                child: Text(
                  f,
                  style: TextStyle(
                    fontSize: 12,
                    fontWeight: active ? FontWeight.w600 : FontWeight.w500,
                    color: active ? LiquidColors.cyan : LiquidColors.textMuted,
                  ),
                ),
              ),
            ),
          );
        }).toList(),
      ),
    );

    if (!isDesktop) {
      return Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          titleBlock,
          const SizedBox(height: 18),
          filterBar,
        ],
      );
    }

    return Row(
      crossAxisAlignment: CrossAxisAlignment.end,
      children: [
        Expanded(child: titleBlock),
        const SizedBox(width: 24),
        filterBar,
      ],
    );
  }
}

/// Spaced Luminous Floating Bento Card with distinct 1px gradient rim,
/// corner radial accent glow, top reflection sheen, and zero-lag hover lift.
class _ExpertiseBentoCard extends StatefulWidget {
  final ExpertiseData item;
  final bool isMobile;
  final bool featured;

  const _ExpertiseBentoCard({
    required this.item,
    required this.isMobile,
    required this.featured,
  });

  @override
  State<_ExpertiseBentoCard> createState() => _ExpertiseBentoCardState();
}

class _ExpertiseBentoCardState extends State<_ExpertiseBentoCard> {
  bool _hovered = false;

  @override
  Widget build(BuildContext context) {
    final item = widget.item;
    final accent = item.accent;
    final active = !widget.isMobile && _hovered;

    final card = Transform.translate(
      offset: Offset(0.0, active ? -4.0 : 0.0),
      child: Container(
        // Outer 1px Luminous Gradient Border Shell
        padding: const EdgeInsets.all(1.1),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(22),
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: active
                ? [
                    accent.withValues(alpha: 0.78),
                    accent.withValues(alpha: 0.28),
                    const Color(0x1EFFFFFF),
                    accent.withValues(alpha: 0.34),
                  ]
                : [
                    accent.withValues(alpha: widget.featured ? 0.42 : 0.28),
                    const Color(0x2094A3B8),
                    const Color(0x10FFFFFF),
                    accent.withValues(alpha: 0.16),
                  ],
            stops: const [0.0, 0.34, 0.70, 1.0],
          ),
        ),
        child: Container(
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(21),
            gradient: LinearGradient(
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
              colors: active
                  ? const [Color(0xEB0B162B), Color(0xE6050A14)]
                  : const [Color(0xDC081122), Color(0xD8040812)],
            ),
          ),
          child: Stack(
            children: [
              // Soft corner radial accent aura (single GPU BoxDecoration gradient)
              Positioned.fill(
                child: IgnorePointer(
                  child: DecoratedBox(
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(21),
                      gradient: RadialGradient(
                        center: const Alignment(0.82, -0.78),
                        radius: 0.92,
                        colors: [
                          accent.withValues(
                            alpha: active ? 0.22 : (widget.featured ? 0.14 : 0.10),
                          ),
                          Colors.transparent,
                        ],
                        stops: const [0.0, 1.0],
                      ),
                    ),
                  ),
                ),
              ),

              // Crisp top inner specular highlight line
              Positioned(
                top: 0,
                left: 24,
                right: 24,
                height: 1,
                child: IgnorePointer(
                  child: DecoratedBox(
                    decoration: BoxDecoration(
                      gradient: LinearGradient(
                        colors: [
                          Colors.transparent,
                          accent.withValues(alpha: active ? 0.75 : 0.36),
                          Colors.white.withValues(alpha: active ? 0.28 : 0.10),
                          Colors.transparent,
                        ],
                      ),
                    ),
                  ),
                ),
              ),

              // Card Content
              Padding(
                padding: EdgeInsets.all(widget.isMobile ? 22 : 26),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        // Top Row: Glowing Icon + Badge + Index
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Row(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                Container(
                                  width: 44,
                                  height: 44,
                                  decoration: BoxDecoration(
                                    borderRadius: BorderRadius.circular(12),
                                    color: active
                                        ? accent.withValues(alpha: 0.24)
                                        : accent.withValues(alpha: 0.13),
                                    border: Border.all(
                                      color: accent.withValues(
                                        alpha: active ? 0.65 : 0.34,
                                      ),
                                    ),
                                  ),
                                  child: Icon(
                                    item.icon,
                                    size: 21,
                                    color: active ? Colors.white : accent,
                                  ),
                                ),
                                const SizedBox(width: 12),
                                Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      item.indexLabel,
                                      style: TextStyle(
                                        fontSize: 11,
                                        fontWeight: FontWeight.w700,
                                        letterSpacing: 1.4,
                                        color: active
                                            ? accent
                                            : const Color(0xFF94A3B8),
                                        fontFeatures: const [
                                          FontFeature.tabularFigures(),
                                        ],
                                      ),
                                    ),
                                    Text(
                                      item.category.toUpperCase(),
                                      style: const TextStyle(
                                        fontSize: 9.5,
                                        fontWeight: FontWeight.w600,
                                        letterSpacing: 1.2,
                                        color: LiquidColors.textMuted,
                                      ),
                                    ),
                                  ],
                                ),
                              ],
                            ),
                            Container(
                              padding: const EdgeInsets.symmetric(
                                horizontal: 10,
                                vertical: 4.5,
                              ),
                              decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(8),
                                color: accent.withValues(
                                  alpha: widget.featured ? 0.15 : 0.10,
                                ),
                                border: Border.all(
                                  color: accent.withValues(alpha: 0.34),
                                ),
                              ),
                              child: Row(
                                mainAxisSize: MainAxisSize.min,
                                children: [
                                  Container(
                                    width: 5,
                                    height: 5,
                                    decoration: BoxDecoration(
                                      shape: BoxShape.circle,
                                      color: accent,
                                    ),
                                  ),
                                  const SizedBox(width: 6),
                                  Text(
                                    item.badge,
                                    style: TextStyle(
                                      fontSize: 9.5,
                                      fontWeight: FontWeight.w700,
                                      letterSpacing: 1.0,
                                      color: accent,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 18),

                        // Crisp Title
                        Text(
                          item.title,
                          style: TextStyle(
                            fontSize: widget.featured ? 20 : 18.5,
                            fontWeight: FontWeight.w700,
                            color: Colors.white,
                            letterSpacing: -0.45,
                          ),
                        ),
                        const SizedBox(height: 8),

                        // Description
                        Text(
                          item.description,
                          style: TextStyle(
                            fontSize: 13.5,
                            height: 1.62,
                            color: active
                                ? const Color(0xFFCBD5E1)
                                : const Color(0xFF94A3B8),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 20),

                    // Bottom hairline divider + accented tech chips
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Container(
                          height: 1,
                          decoration: BoxDecoration(
                            gradient: LinearGradient(
                              colors: [
                                accent.withValues(alpha: active ? 0.40 : 0.16),
                                Colors.white.withValues(alpha: 0.06),
                                Colors.transparent,
                              ],
                            ),
                          ),
                        ),
                        const SizedBox(height: 14),
                        Wrap(
                          spacing: 7,
                          runSpacing: 7,
                          children: item.technologies.map((tech) {
                            return Container(
                              padding: const EdgeInsets.symmetric(
                                horizontal: 10.5,
                                vertical: 5,
                              ),
                              decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(8),
                                color: active
                                    ? accent.withValues(alpha: 0.12)
                                    : Colors.white.withValues(alpha: 0.045),
                                border: Border.all(
                                  color: active
                                      ? accent.withValues(alpha: 0.36)
                                      : Colors.white.withValues(alpha: 0.09),
                                ),
                              ),
                              child: Text(
                                tech,
                                style: TextStyle(
                                  fontSize: 11.5,
                                  fontWeight: FontWeight.w500,
                                  color: active
                                      ? Colors.white
                                      : const Color(0xFFCBD5E1),
                                ),
                              ),
                            );
                          }).toList(),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );

    if (widget.isMobile) return card;

    return RepaintBoundary(
      child: MouseRegion(
        onEnter: (_) => setState(() => _hovered = true),
        onExit: (_) => setState(() => _hovered = false),
        child: card,
      ),
    );
  }
}

class _TechMarqueeStrip extends StatefulWidget {
  final bool isMobile;

  const _TechMarqueeStrip({required this.isMobile});

  @override
  State<_TechMarqueeStrip> createState() => _TechMarqueeStripState();
}

class _TechMarqueeStripState extends State<_TechMarqueeStrip>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller;
  ValueListenable<int>? _visTickListenable;

  static const List<Color> _dotColors = [
    LiquidColors.cyan,
    LiquidColors.emerald,
    Color(0xFFFBBF24),
    Color(0xFF818CF8),
    Color(0xFFFB923C),
  ];

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 38),
    );
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (mounted) _syncVisibility();
    });
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    final next = PortfolioScrollScope.visibilityTickOf(context);
    if (next != _visTickListenable) {
      _visTickListenable?.removeListener(_syncVisibility);
      _visTickListenable = next;
      _visTickListenable?.addListener(_syncVisibility);
    }
  }

  void _syncVisibility() {
    if (!mounted) return;
    if (widget.isMobile || MediaQuery.sizeOf(context).width < 720) {
      if (_controller.isAnimating) _controller.stop(canceled: false);
      return;
    }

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
    _visTickListenable?.removeListener(_syncVisibility);
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    if (widget.isMobile) {
      return Container(
        height: 48,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(14),
          color: const Color(0xCC070F20),
          border: Border.all(color: const Color(0x1E94A3B8)),
        ),
        child: SingleChildScrollView(
          scrollDirection: Axis.horizontal,
          padding: const EdgeInsets.symmetric(horizontal: 10),
          child: Row(
            children: List.generate(PortfolioData.techMarquee.length, (i) {
              return _buildChip(
                PortfolioData.techMarquee[i],
                _dotColors[i % _dotColors.length],
              );
            }),
          ),
        ),
      );
    }

    final items = [...PortfolioData.techMarquee, ...PortfolioData.techMarquee];

    return RepaintBoundary(
      child: Container(
        height: 50,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(14),
          color: const Color(0xCC070F20),
          border: Border.all(color: const Color(0x2094A3B8)),
        ),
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
                    children: List.generate(items.length, (i) {
                      return _buildChip(
                        items[i],
                        _dotColors[i % _dotColors.length],
                      );
                    }),
                  ),
                ),
              ),
            ),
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
                        const Color(0xFF070F20),
                        const Color(0xFF070F20).withValues(alpha: 0),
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
                        const Color(0xFF070F20).withValues(alpha: 0),
                        const Color(0xFF070F20),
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

  Widget _buildChip(String tech, Color dotColor) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 5),
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(8),
          color: Colors.white.withValues(alpha: 0.04),
          border: Border.all(color: Colors.white.withValues(alpha: 0.09)),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              width: 5.5,
              height: 5.5,
              decoration: BoxDecoration(shape: BoxShape.circle, color: dotColor),
            ),
            const SizedBox(width: 7),
            Text(
              tech,
              style: const TextStyle(
                fontSize: 11.5,
                fontWeight: FontWeight.w500,
                color: Color(0xFFE2E8F0),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
