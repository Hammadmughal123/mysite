import 'dart:ui' show FontFeature;
import 'package:flutter/material.dart';
import '../data/portfolio_data.dart';
import '../theme/liquid_theme.dart';
import '../widgets/smooth_scroll_reveal.dart';

/// Dashing Dribbble / Awwwards-grade Dark Bento "About / Engineering Profile"
/// section matching the visual craft of ServicesSection while remaining 100%
/// zero-jank on Web CanvasKit & Mobile:
/// - ZERO `AnimatedContainer` bloat, ZERO `CustomPaint` shaders, ZERO `BoxShadow`
///   blur spikes
/// - Luminous 1px gradient-framed Studio Portrait Bento with live status badge,
///   editorial vignette grading, and compact engineering metric footer
/// - Frosted Bento Bio Card with left luminous accent rail & specialty focus pills
/// - 3 distinct accent-coded Engineering Pillar cards (Cyan / Indigo / Emerald)
///   with top specular rim & crisp hover lift
/// - Elevated Academic Foundation Bento cards + Location/Timezone telemetry strip
/// - Staggered bi-directional scroll reveals on Desktop; instant static 60fps on Mobile.
class AboutSection extends StatelessWidget {
  const AboutSection({super.key});

  static const List<_PillarItem> _pillars = [
    _PillarItem(
      index: '01',
      badge: '16.6ms',
      icon: Icons.bolt_rounded,
      title: '60fps Fluid UX',
      text: 'Frame-budgeted animations, GPU compositing, and silky native gestures.',
      accent: LiquidColors.cyan,
      secondary: Color(0xFF3B82F6),
    ),
    _PillarItem(
      index: '02',
      badge: 'CLEAN',
      icon: Icons.memory_rounded,
      title: 'Scalable Architecture',
      text: 'Modular GetX, Riverpod & BLoC layers engineered for long-term scale.',
      accent: Color(0xFF818CF8),
      secondary: LiquidColors.violet,
    ),
    _PillarItem(
      index: '03',
      badge: 'LIVE',
      icon: Icons.rocket_launch_rounded,
      title: 'Store-Ready Delivery',
      text: 'Signed builds, crash telemetry, and Play Store / App Store launches.',
      accent: LiquidColors.emerald,
      secondary: Color(0xFF06B6D4),
    ),
  ];

  static const List<String> _focusHighlights = [
    'Native Swift & Kotlin/Java',
    'Flutter Cross-Platform',
    'Real-Time Video & GPS',
    'Stripe & Store Launches',
  ];

  @override
  Widget build(BuildContext context) {
    final screenW = MediaQuery.sizeOf(context).width;
    final isDesktop = screenW >= 1020;
    final isMobile = screenW < 720;
    final hPad = LiquidBreakpoints.horizontalPadding(context);

    return Padding(
      padding: EdgeInsets.symmetric(
        horizontal: hPad,
        vertical: isDesktop ? 92 : 64,
      ),
      child: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 1180),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Editorial Header + Location/Availability Telemetry Pill
              SmoothScrollReveal(
                direction: RevealDirection.bottom,
                duration: const Duration(milliseconds: 460),
                child: _AboutEditorialHeader(isDesktop: isDesktop),
              ),
              SizedBox(height: isDesktop ? 44 : 28),

              if (isDesktop)
                Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // Left: Dashing Studio Portrait Bento + Location/Metrics Strip
                    Expanded(
                      flex: 5,
                      child: SmoothScrollReveal(
                        direction: RevealDirection.left,
                        duration: const Duration(milliseconds: 520),
                        child: _StudioPortraitBento(isMobile: isMobile),
                      ),
                    ),
                    const SizedBox(width: 28),
                    // Right: Bio Bento + 3 Accent Pillars + Academic Foundation
                    Expanded(
                      flex: 7,
                      child: _buildNarrativeBento(isMobile: isMobile),
                    ),
                  ],
                )
              else
                Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    SmoothScrollReveal(
                      direction: RevealDirection.bottom,
                      child: _StudioPortraitBento(isMobile: isMobile),
                    ),
                    const SizedBox(height: 22),
                    _buildNarrativeBento(isMobile: isMobile),
                  ],
                ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildNarrativeBento({required bool isMobile}) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        // 1. Frosted Bio Card with luminous left accent rail + focus pills
        SmoothScrollReveal(
          direction: RevealDirection.right,
          delay: const Duration(milliseconds: 60),
          child: _BioHighlightCard(
            isMobile: isMobile,
            highlights: _focusHighlights,
          ),
        ),
        const SizedBox(height: 18),

        // 2. 3 Distinct Accent-Coded Engineering Pillar Cards
        LayoutBuilder(
          builder: (context, constraints) {
            final cols = constraints.maxWidth >= 560 ? 3 : 1;
            const gap = 14.0;

            if (cols == 3) {
              return Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: List.generate(_pillars.length, (i) {
                  return Expanded(
                    child: Padding(
                      padding: EdgeInsets.only(left: i == 0 ? 0 : gap),
                      child: SmoothScrollReveal(
                        direction: RevealDirection.bottom,
                        delay: Duration(milliseconds: 80 + i * 65),
                        child: _PillarBentoCard(
                          item: _pillars[i],
                          isMobile: isMobile,
                        ),
                      ),
                    ),
                  );
                }),
              );
            }

            return Column(
              children: List.generate(_pillars.length, (i) {
                return Padding(
                  padding: EdgeInsets.only(bottom: i < _pillars.length - 1 ? 12 : 0),
                  child: _PillarBentoCard(
                    item: _pillars[i],
                    isMobile: isMobile,
                  ),
                );
              }),
            );
          },
        ),
        const SizedBox(height: 18),

        // 3. Academic Foundation Micro-Eyebrow + 2 Elevated Education Bento Cards
        SmoothScrollReveal(
          direction: RevealDirection.bottom,
          delay: const Duration(milliseconds: 140),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  const Text(
                    'ACADEMIC FOUNDATION',
                    style: TextStyle(
                      fontSize: 10,
                      fontWeight: FontWeight.w600,
                      letterSpacing: 1.8,
                      color: LiquidColors.textMuted,
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Container(
                      height: 1,
                      color: Colors.white.withValues(alpha: 0.08),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 12),
              LayoutBuilder(
                builder: (context, constraints) {
                  final cols = constraints.maxWidth >= 500 ? 2 : 1;
                  const gap = 14.0;
                  final entries = PortfolioData.education;

                  if (cols == 2) {
                    return Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Expanded(
                          child: _EducationBentoCard(
                            entry: entries[0],
                            accent: const Color(0xFF818CF8),
                            tag: 'DEGREE',
                            isMobile: isMobile,
                          ),
                        ),
                        const SizedBox(width: gap),
                        Expanded(
                          child: _EducationBentoCard(
                            entry: entries[1],
                            accent: LiquidColors.cyan,
                            tag: 'CS TRACK',
                            isMobile: isMobile,
                          ),
                        ),
                      ],
                    );
                  }

                  return Column(
                    children: [
                      _EducationBentoCard(
                        entry: entries[0],
                        accent: const Color(0xFF818CF8),
                        tag: 'DEGREE',
                        isMobile: isMobile,
                      ),
                      const SizedBox(height: 12),
                      _EducationBentoCard(
                        entry: entries[1],
                        accent: LiquidColors.cyan,
                        tag: 'CS TRACK',
                        isMobile: isMobile,
                      ),
                    ],
                  );
                },
              ),
            ],
          ),
        ),
      ],
    );
  }
}

class _AboutEditorialHeader extends StatelessWidget {
  final bool isDesktop;

  const _AboutEditorialHeader({required this.isDesktop});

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
              '01  /  ENGINEERING PROFILE',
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
              'Crafted for Speed, Scale & ',
              style: TextStyle(
                fontSize: titleSize,
                fontWeight: FontWeight.w700,
                letterSpacing: -1.3,
                height: 1.12,
                color: Colors.white,
              ),
            ),
            GradientText(
              'Real-World Impact',
              style: TextStyle(
                fontSize: titleSize,
                fontWeight: FontWeight.w700,
                letterSpacing: -1.3,
                height: 1.12,
              ),
            ),
          ],
        ),
      ],
    );

    if (!isDesktop) return titleBlock;

    return Row(
      crossAxisAlignment: CrossAxisAlignment.end,
      children: [
        Expanded(child: titleBlock),
        const SizedBox(width: 24),
        // Sleek Dribbble Location / Timezone / Availability Status Pill
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(12),
            color: const Color(0xCC070F20),
            border: Border.all(color: const Color(0x2694A3B8)),
          ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Container(
                width: 7,
                height: 7,
                decoration: const BoxDecoration(
                  shape: BoxShape.circle,
                  color: LiquidColors.emerald,
                ),
              ),
              const SizedBox(width: 9),
              const Text(
                'LAHORE, PK · UTC+5',
                style: TextStyle(
                  fontSize: 10.5,
                  fontWeight: FontWeight.w600,
                  letterSpacing: 1.3,
                  color: Color(0xFFE2E8F0),
                  fontFeatures: [FontFeature.tabularFigures()],
                ),
              ),
              const SizedBox(width: 10),
              Container(width: 1, height: 13, color: const Color(0x2894A3B8)),
              const SizedBox(width: 10),
              const Text(
                'REMOTE READY',
                style: TextStyle(
                  fontSize: 10.5,
                  fontWeight: FontWeight.w600,
                  letterSpacing: 1.2,
                  color: LiquidColors.cyan,
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}

/// Dashing 1px luminous gradient-framed Studio Portrait Bento Card with
/// floating live status badge, subtle midnight color-grading vignette, and
/// integrated 3-metric engineering strip.
class _StudioPortraitBento extends StatefulWidget {
  final bool isMobile;

  const _StudioPortraitBento({required this.isMobile});

  @override
  State<_StudioPortraitBento> createState() => _StudioPortraitBentoState();
}

class _StudioPortraitBentoState extends State<_StudioPortraitBento> {
  bool _hovered = false;

  @override
  Widget build(BuildContext context) {
    final content = Transform.translate(
      offset: Offset(0.0, (!widget.isMobile && _hovered) ? -4.0 : 0.0),
      child: Container(
        // Outer 1px Luminous Gradient Rim Shell
        padding: const EdgeInsets.all(1.1),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(24),
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: _hovered
                ? [
                    LiquidColors.cyan.withValues(alpha: 0.72),
                    LiquidColors.indigo.withValues(alpha: 0.42),
                    const Color(0x24FFFFFF),
                    LiquidColors.cyan.withValues(alpha: 0.30),
                  ]
                : [
                    LiquidColors.cyan.withValues(alpha: 0.30),
                    const Color(0x2294A3B8),
                    const Color(0x10FFFFFF),
                    LiquidColors.indigo.withValues(alpha: 0.22),
                  ],
            stops: const [0.0, 0.35, 0.70, 1.0],
          ),
        ),
        child: Container(
          padding: const EdgeInsets.all(12),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(23),
            gradient: const LinearGradient(
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
              colors: [
                Color(0xE2091326),
                Color(0xDC050A14),
              ],
            ),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              // Framed Studio Portrait with Cinematic Dark Vignette & Floating Badges
              ClipRRect(
                borderRadius: BorderRadius.circular(16),
                clipBehavior: Clip.hardEdge,
                child: AspectRatio(
                  aspectRatio: 4 / 3,
                  child: Stack(
                    fit: StackFit.expand,
                    children: [
                      Image.asset(
                        PortfolioData.studioPortrait,
                        fit: BoxFit.cover,
                        cacheWidth: widget.isMobile ? 600 : 720,
                        filterQuality: FilterQuality.low,
                      ),
                      // Subtle cool-midnight edge grading so bright studio photo melts into space UI
                      const DecoratedBox(
                        decoration: BoxDecoration(
                          gradient: LinearGradient(
                            begin: Alignment.topCenter,
                            end: Alignment.bottomCenter,
                            colors: [
                              Color(0x52030712),
                              Color(0x10030712),
                              Color(0x26030712),
                              Color(0xE6030712),
                            ],
                            stops: [0.0, 0.24, 0.58, 1.0],
                          ),
                        ),
                      ),

                      // Top-left Live Status Floating Pill
                      Positioned(
                        left: 12,
                        top: 12,
                        child: Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 10,
                            vertical: 5,
                          ),
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(999),
                            color: const Color(0xCC040915),
                            border: Border.all(
                              color: LiquidColors.emerald.withValues(alpha: 0.40),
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
                                  color: LiquidColors.emerald,
                                ),
                              ),
                              const SizedBox(width: 6),
                              const Text(
                                'Active · Digixvalley',
                                style: TextStyle(
                                  fontSize: 10.5,
                                  fontWeight: FontWeight.w600,
                                  color: Colors.white,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),

                      // Top-right Crisp Role Monogram Chip
                      Positioned(
                        right: 12,
                        top: 12,
                        child: Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 9,
                            vertical: 5,
                          ),
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(8),
                            color: const Color(0xCC040915),
                            border: Border.all(
                              color: LiquidColors.cyan.withValues(alpha: 0.32),
                            ),
                          ),
                          child: const Text(
                            'FLUTTER · SWIFT · KOTLIN',
                            style: TextStyle(
                              fontSize: 9.5,
                              fontWeight: FontWeight.w700,
                              letterSpacing: 1.1,
                              color: LiquidColors.cyan,
                            ),
                          ),
                        ),
                      ),

                      // Bottom Identity Overlay
                      const Positioned(
                        left: 14,
                        right: 14,
                        bottom: 12,
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                Text(
                                  PortfolioData.name,
                                  style: TextStyle(
                                    fontSize: 14.5,
                                    fontWeight: FontWeight.w700,
                                    color: Colors.white,
                                    letterSpacing: -0.2,
                                  ),
                                ),
                                SizedBox(height: 1),
                                Text(
                                  'Mobile Systems Engineer',
                                  style: TextStyle(
                                    fontSize: 11.5,
                                    color: Color(0xFF94A3B8),
                                  ),
                                ),
                              ],
                            ),
                            Row(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                Icon(
                                  Icons.location_on_rounded,
                                  size: 13,
                                  color: LiquidColors.cyan,
                                ),
                                SizedBox(width: 4),
                                Text(
                                  'Lahore',
                                  style: TextStyle(
                                    fontSize: 11.5,
                                    fontWeight: FontWeight.w600,
                                    color: LiquidColors.cyan,
                                  ),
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
              const SizedBox(height: 12),

              // Compact 3-Metric Engineering Telemetry Footer inside Portrait Bento
              Container(
                padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 8),
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(14),
                  color: const Color(0xB8040914),
                  border: Border.all(
                    color: Colors.white.withValues(alpha: 0.08),
                  ),
                ),
                child: Row(
                  children: [
                    const Expanded(
                      child: _MiniProfileStat(
                        value: '3+ Yrs',
                        label: 'Production',
                        accent: LiquidColors.cyan,
                      ),
                    ),
                    Container(
                      width: 1,
                      height: 26,
                      color: Colors.white.withValues(alpha: 0.08),
                    ),
                    const Expanded(
                      child: _MiniProfileStat(
                        value: '15+',
                        label: 'Shipped Apps',
                        accent: Color(0xFF818CF8),
                      ),
                    ),
                    Container(
                      width: 1,
                      height: 26,
                      color: Colors.white.withValues(alpha: 0.08),
                    ),
                    const Expanded(
                      child: _MiniProfileStat(
                        value: '60fps',
                        label: 'Native Feel',
                        accent: LiquidColors.emerald,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );

    if (widget.isMobile) return content;

    return RepaintBoundary(
      child: MouseRegion(
        onEnter: (_) => setState(() => _hovered = true),
        onExit: (_) => setState(() => _hovered = false),
        child: content,
      ),
    );
  }
}

class _MiniProfileStat extends StatelessWidget {
  final String value;
  final String label;
  final Color accent;

  const _MiniProfileStat({
    required this.value,
    required this.label,
    required this.accent,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Text(
          value,
          style: TextStyle(
            fontSize: 15,
            fontWeight: FontWeight.w700,
            color: accent,
            letterSpacing: -0.3,
            fontFeatures: const [FontFeature.tabularFigures()],
          ),
        ),
        const SizedBox(height: 2),
        Text(
          label,
          style: const TextStyle(
            fontSize: 10,
            fontWeight: FontWeight.w500,
            color: LiquidColors.textMuted,
          ),
        ),
      ],
    );
  }
}

/// Elevated Bio Bento Card with luminous left accent bar & scannable specialty chips.
class _BioHighlightCard extends StatelessWidget {
  final bool isMobile;
  final List<String> highlights;

  const _BioHighlightCard({
    required this.isMobile,
    required this.highlights,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(isMobile ? 20 : 24),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(20),
        gradient: const LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [
            Color(0xD8091326),
            Color(0xD2050A14),
          ],
        ),
        border: Border.all(
          color: const Color(0x2294A3B8),
          width: 1.0,
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Luminous vertical accent rail
              Container(
                width: 3,
                height: isMobile ? 54 : 62,
                margin: const EdgeInsets.only(top: 4),
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(4),
                  gradient: const LinearGradient(
                    begin: Alignment.topCenter,
                    end: Alignment.bottomCenter,
                    colors: [LiquidColors.cyan, LiquidColors.indigo],
                  ),
                ),
              ),
              const SizedBox(width: 16),
              Expanded(
                child: Text(
                  PortfolioData.aboutBio,
                  style: TextStyle(
                    fontSize: isMobile ? 14 : 15,
                    height: 1.72,
                    color: const Color(0xFFDCE6F2),
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 18),
          Wrap(
            spacing: 8,
            runSpacing: 8,
            children: highlights.map((label) {
              return Container(
                padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(8),
                  color: LiquidColors.cyan.withValues(alpha: 0.08),
                  border: Border.all(
                    color: LiquidColors.cyan.withValues(alpha: 0.24),
                  ),
                ),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    const Icon(
                      Icons.check_rounded,
                      size: 12,
                      color: LiquidColors.cyan,
                    ),
                    const SizedBox(width: 5),
                    Text(
                      label,
                      style: const TextStyle(
                        fontSize: 11,
                        fontWeight: FontWeight.w500,
                        color: Color(0xFFCFFAFE),
                      ),
                    ),
                  ],
                ),
              );
            }).toList(),
          ),
        ],
      ),
    );
  }
}

/// Dashing Engineering Pillar Card with distinct accent rim, top specular edge,
/// and instant zero-jank hover elevation on Desktop.
class _PillarBentoCard extends StatefulWidget {
  final _PillarItem item;
  final bool isMobile;

  const _PillarBentoCard({
    required this.item,
    required this.isMobile,
  });

  @override
  State<_PillarBentoCard> createState() => _PillarBentoCardState();
}

class _PillarBentoCardState extends State<_PillarBentoCard> {
  bool _hovered = false;

  @override
  Widget build(BuildContext context) {
    final p = widget.item;
    final active = !widget.isMobile && _hovered;

    final card = Transform.translate(
      offset: Offset(0.0, active ? -4.0 : 0.0),
      child: Container(
        padding: const EdgeInsets.all(1.0),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(18),
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: active
                ? [
                    p.accent.withValues(alpha: 0.70),
                    p.secondary.withValues(alpha: 0.30),
                    const Color(0x18FFFFFF),
                  ]
                : [
                    p.accent.withValues(alpha: 0.26),
                    const Color(0x1C94A3B8),
                    const Color(0x0EFFFFFF),
                  ],
          ),
        ),
        child: Container(
          padding: const EdgeInsets.all(18),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(17),
            gradient: LinearGradient(
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
              colors: active
                  ? [
                      const Color(0xEA0C182E),
                      const Color(0xE2050B16),
                    ]
                  : [
                      const Color(0xD8081122),
                      const Color(0xD4050A14),
                    ],
            ),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Container(
                    width: 38,
                    height: 38,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(10),
                      color: active
                          ? p.accent.withValues(alpha: 0.22)
                          : p.accent.withValues(alpha: 0.12),
                      border: Border.all(
                        color: p.accent.withValues(alpha: active ? 0.55 : 0.28),
                      ),
                    ),
                    child: Icon(
                      p.icon,
                      size: 18,
                      color: active ? Colors.white : p.accent,
                    ),
                  ),
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 8,
                      vertical: 3.5,
                    ),
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(6),
                      color: p.accent.withValues(alpha: 0.10),
                      border: Border.all(
                        color: p.accent.withValues(alpha: 0.26),
                      ),
                    ),
                    child: Text(
                      '${p.index} · ${p.badge}',
                      style: TextStyle(
                        fontSize: 9.5,
                        fontWeight: FontWeight.w700,
                        letterSpacing: 0.9,
                        color: p.accent,
                        fontFeatures: const [FontFeature.tabularFigures()],
                      ),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 15),
              Text(
                p.title,
                style: const TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.w700,
                  color: Colors.white,
                  letterSpacing: -0.2,
                ),
              ),
              const SizedBox(height: 6),
              Text(
                p.text,
                style: TextStyle(
                  fontSize: 12,
                  height: 1.55,
                  color: active
                      ? const Color(0xFFCBD5E1)
                      : LiquidColors.textMuted,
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

/// Refined Academic Foundation Bento Card with top accent hairline & crisp tag.
class _EducationBentoCard extends StatefulWidget {
  final EducationEntry entry;
  final Color accent;
  final String tag;
  final bool isMobile;

  const _EducationBentoCard({
    required this.entry,
    required this.accent,
    required this.tag,
    required this.isMobile,
  });

  @override
  State<_EducationBentoCard> createState() => _EducationBentoCardState();
}

class _EducationBentoCardState extends State<_EducationBentoCard> {
  bool _hovered = false;

  @override
  Widget build(BuildContext context) {
    final active = !widget.isMobile && _hovered;
    final accent = widget.accent;

    final card = Transform.translate(
      offset: Offset(0.0, active ? -3.0 : 0.0),
      child: Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(16),
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: active
                ? const [Color(0xE60B162C), Color(0xDE050A15)]
                : const [Color(0xD4081122), Color(0xCE050A14)],
          ),
          border: Border.all(
            color: active
                ? accent.withValues(alpha: 0.50)
                : const Color(0x2094A3B8),
          ),
        ),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              width: 38,
              height: 38,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(10),
                color: accent.withValues(alpha: active ? 0.22 : 0.14),
                border: Border.all(
                  color: accent.withValues(alpha: active ? 0.50 : 0.26),
                ),
              ),
              child: Icon(
                Icons.school_rounded,
                size: 18,
                color: active ? Colors.white : accent,
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Expanded(
                        child: Text(
                          widget.entry.degree,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: const TextStyle(
                            fontSize: 13,
                            fontWeight: FontWeight.w700,
                            color: Colors.white,
                          ),
                        ),
                      ),
                      const SizedBox(width: 6),
                      Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 6,
                          vertical: 2,
                        ),
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(5),
                          color: accent.withValues(alpha: 0.12),
                        ),
                        child: Text(
                          widget.tag,
                          style: TextStyle(
                            fontSize: 8.5,
                            fontWeight: FontWeight.w700,
                            letterSpacing: 0.8,
                            color: accent,
                          ),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 3),
                  Text(
                    widget.entry.school,
                    style: TextStyle(
                      fontSize: 12,
                      fontWeight: FontWeight.w500,
                      color: accent,
                    ),
                  ),
                  const SizedBox(height: 2),
                  Text(
                    widget.entry.detail,
                    style: const TextStyle(
                      fontSize: 11,
                      color: LiquidColors.textMuted,
                    ),
                  ),
                ],
              ),
            ),
          ],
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

class _PillarItem {
  final String index;
  final String badge;
  final IconData icon;
  final String title;
  final String text;
  final Color accent;
  final Color secondary;

  const _PillarItem({
    required this.index,
    required this.badge,
    required this.icon,
    required this.title,
    required this.text,
    required this.accent,
    required this.secondary,
  });
}
