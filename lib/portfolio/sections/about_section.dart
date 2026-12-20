import 'package:flutter/material.dart';
import '../data/portfolio_data.dart';
import '../theme/liquid_theme.dart';
import '../widgets/section_header.dart';
import '../widgets/smooth_scroll_reveal.dart';
import '../widgets/tilt_3d_card.dart';

class AboutSection extends StatelessWidget {
  const AboutSection({super.key});

  @override
  Widget build(BuildContext context) {
    final isDesktop = LiquidBreakpoints.isDesktop(context);
    final isMobile = LiquidBreakpoints.isMobile(context);
    final hPad = LiquidBreakpoints.horizontalPadding(context);

    return Padding(
      padding: EdgeInsets.symmetric(horizontal: hPad, vertical: 72),
      child: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 1180),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const SmoothScrollReveal(
                direction: RevealDirection.bottom,
                distance: 28,
                duration: Duration(milliseconds: 650),
                child: SectionHeader(
                  tag: '01 / Engineering Profile',
                  titlePrefix: 'Crafted for Speed, Scale &',
                  titleHighlight: 'Real-World Impact',
                ),
              ),
              const SizedBox(height: 40),
              if (isDesktop)
                Row(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    Expanded(
                      flex: 5,
                      child: SmoothScrollReveal(
                        direction: RevealDirection.left,
                        distance: 48,
                        initialScale: 0.96,
                        duration: const Duration(milliseconds: 760),
                        child: _buildStudioPhotoCard(),
                      ),
                    ),
                    const SizedBox(width: 36),
                    Expanded(
                      flex: 7,
                      child: SmoothScrollReveal(
                        direction: RevealDirection.right,
                        distance: 48,
                        delay: const Duration(milliseconds: 110),
                        duration: const Duration(milliseconds: 760),
                        child: _buildNarrativeColumn(isMobile),
                      ),
                    ),
                  ],
                )
              else
                Column(
                  children: [
                    SmoothScrollReveal(
                      direction: RevealDirection.left,
                      distance: 36,
                      initialScale: 0.96,
                      child: _buildStudioPhotoCard(),
                    ),
                    const SizedBox(height: 28),
                    SmoothScrollReveal(
                      direction: RevealDirection.right,
                      distance: 36,
                      delay: const Duration(milliseconds: 100),
                      child: _buildNarrativeColumn(isMobile),
                    ),
                  ],
                ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildStudioPhotoCard() {
    return Tilt3DCard(
      padding: const EdgeInsets.all(10),
      borderRadius: 28,
      maxTiltRadians: 0.065,
      child: ClipRRect(
        borderRadius: BorderRadius.circular(20),
        child: AspectRatio(
          aspectRatio: 4 / 3,
          child: Stack(
            fit: StackFit.expand,
            children: [
              Image.asset(
                PortfolioData.studioPortrait,
                fit: BoxFit.cover,
                cacheWidth: 960,
                filterQuality: FilterQuality.medium,
              ),
              const DecoratedBox(
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    begin: Alignment.topCenter,
                    end: Alignment.bottomCenter,
                    colors: [
                      Colors.transparent,
                      Color(0xD6030712),
                    ],
                    stops: [0.58, 1.0],
                  ),
                ),
              ),
              Positioned(
                left: 14,
                right: 14,
                bottom: 14,
                child: Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 14,
                    vertical: 9,
                  ),
                  decoration: LiquidColors.glassCard(radius: 14),
                  child: const Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        'Digixvalley · Lahore',
                        style: TextStyle(
                          fontSize: 12,
                          fontWeight: FontWeight.w600,
                          color: LiquidColors.cyan,
                        ),
                      ),
                      Text(
                        'Mobile Systems Engineer',
                        style: TextStyle(
                          fontSize: 11.5,
                          color: LiquidColors.textSecondary,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildNarrativeColumn(bool isMobile) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          PortfolioData.aboutBio,
          style: TextStyle(
            fontSize: isMobile ? 14.5 : 16,
            height: 1.72,
            color: LiquidColors.textSecondary,
          ),
        ),
        const SizedBox(height: 26),

        // 3 Engineering Pillars
        LayoutBuilder(
          builder: (context, constraints) {
            final cols = constraints.maxWidth >= 560 ? 3 : 1;
            const spacing = 14.0;
            final itemWidth =
                (constraints.maxWidth - spacing * (cols - 1)) / cols;

            const pillars = [
              _PillarItem(
                icon: Icons.bolt_rounded,
                title: '60fps Fluid UX',
                text:
                    'Frame-budgeted animations, GPU shaders, and silky gestures.',
              ),
              _PillarItem(
                icon: Icons.memory_rounded,
                title: 'Scalable Architecture',
                text: 'Modular GetX, Riverpod & BLoC layers built for growth.',
              ),
              _PillarItem(
                icon: Icons.rocket_launch_rounded,
                title: 'Store-Ready Delivery',
                text:
                    'Signed builds, telemetry, and Play Store / App Store launches.',
              ),
            ];

            return Wrap(
              spacing: spacing,
              runSpacing: spacing,
              children: pillars.map((p) {
                return SizedBox(
                  width: itemWidth,
                  child: Tilt3DCard(
                    padding: const EdgeInsets.all(16),
                    borderRadius: 18,
                    hoverLift: -4,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Container(
                          width: 36,
                          height: 36,
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(11),
                            color: LiquidColors.cyan.withValues(alpha: 0.14),
                          ),
                          child: Icon(p.icon, size: 18, color: LiquidColors.cyan),
                        ),
                        const SizedBox(height: 12),
                        Text(
                          p.title,
                          style: const TextStyle(
                            fontSize: 13.5,
                            fontWeight: FontWeight.w700,
                            color: Colors.white,
                          ),
                        ),
                        const SizedBox(height: 6),
                        Text(
                          p.text,
                          style: const TextStyle(
                            fontSize: 12,
                            height: 1.5,
                            color: LiquidColors.textMuted,
                          ),
                        ),
                      ],
                    ),
                  ),
                );
              }).toList(),
            );
          },
        ),
        const SizedBox(height: 20),

        // Education Cards
        LayoutBuilder(
          builder: (context, constraints) {
            final cols = constraints.maxWidth >= 520 ? 2 : 1;
            const spacing = 14.0;
            final itemWidth =
                (constraints.maxWidth - spacing * (cols - 1)) / cols;

            return Wrap(
              spacing: spacing,
              runSpacing: spacing,
              children: PortfolioData.education.map((edu) {
                return Container(
                  width: itemWidth,
                  padding: const EdgeInsets.all(16),
                  decoration: LiquidColors.glassCard(radius: 18),
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Container(
                        width: 38,
                        height: 38,
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(11),
                          color: LiquidColors.indigo.withValues(alpha: 0.18),
                        ),
                        child: const Icon(
                          Icons.school_rounded,
                          size: 18,
                          color: Color(0xFFA5B4FC),
                        ),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              edu.degree,
                              style: const TextStyle(
                                fontSize: 13,
                                fontWeight: FontWeight.w700,
                                color: Colors.white,
                              ),
                            ),
                            const SizedBox(height: 2),
                            Text(
                              edu.school,
                              style: const TextStyle(
                                fontSize: 12,
                                color: LiquidColors.cyan,
                              ),
                            ),
                            const SizedBox(height: 2),
                            Text(
                              edu.detail,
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
                );
              }).toList(),
            );
          },
        ),
      ],
    );
  }
}

class _PillarItem {
  final IconData icon;
  final String title;
  final String text;

  const _PillarItem({
    required this.icon,
    required this.title,
    required this.text,
  });
}
