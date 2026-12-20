import 'package:flutter/material.dart';
import '../data/portfolio_data.dart';
import '../theme/liquid_theme.dart';
import '../widgets/section_header.dart';
import '../widgets/smooth_scroll_reveal.dart';
import '../widgets/tilt_3d_card.dart';

class ServicesSection extends StatelessWidget {
  const ServicesSection({super.key});

  @override
  Widget build(BuildContext context) {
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
                  tag: '02 / What I Build',
                  titlePrefix: 'End-to-End',
                  titleHighlight: 'Services',
                  subtitle:
                      'From initial UI blueprint to Play Store, App Store, and cloud backend — complete product execution built for speed and polish.',
                ),
              ),
              const SizedBox(height: 40),
              LayoutBuilder(
                builder: (context, constraints) {
                  final cols = constraints.maxWidth >= 720 ? 2 : 1;
                  const spacing = 22.0;
                  final itemWidth =
                      (constraints.maxWidth - spacing * (cols - 1)) / cols;

                  return Wrap(
                    spacing: spacing,
                    runSpacing: spacing,
                    children: List.generate(PortfolioData.services.length, (i) {
                      final service = PortfolioData.services[i];
                      final dir = cols == 2
                          ? (i.isEven
                              ? RevealDirection.left
                              : RevealDirection.right)
                          : RevealDirection.bottom;
                      return SizedBox(
                        width: itemWidth,
                        child: SmoothScrollReveal(
                          direction: dir,
                          distance: 42,
                          delay: Duration(milliseconds: (i % cols) * 110),
                          duration: const Duration(milliseconds: 720),
                          child: Tilt3DCard(
                          padding: const EdgeInsets.all(28),
                          borderRadius: 26,
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Row(
                                mainAxisAlignment:
                                    MainAxisAlignment.spaceBetween,
                                children: [
                                  Container(
                                    width: 52,
                                    height: 52,
                                    decoration: BoxDecoration(
                                      borderRadius: BorderRadius.circular(16),
                                      gradient: LinearGradient(
                                        begin: Alignment.topLeft,
                                        end: Alignment.bottomRight,
                                        colors: service.accent,
                                      ),
                                      boxShadow: [
                                        BoxShadow(
                                          color: service.accent.first
                                              .withValues(alpha: 0.35),
                                          blurRadius: 18,
                                          offset: const Offset(0, 6),
                                        ),
                                      ],
                                    ),
                                    child: Icon(
                                      service.icon,
                                      color: LiquidColors.abyss,
                                      size: 26,
                                    ),
                                  ),
                                  Text(
                                    service.indexLabel,
                                    style: const TextStyle(
                                      fontSize: 13,
                                      fontWeight: FontWeight.w600,
                                      color: Color(0xFF475569),
                                      letterSpacing: 1.5,
                                    ),
                                  ),
                                ],
                              ),
                              const SizedBox(height: 22),
                              Text(
                                service.subtitle,
                                style: const TextStyle(
                                  fontSize: 10.5,
                                  fontWeight: FontWeight.w600,
                                  letterSpacing: 1.6,
                                  color: LiquidColors.cyan,
                                ),
                              ),
                              const SizedBox(height: 6),
                              Text(
                                service.title,
                                style: const TextStyle(
                                  fontSize: 22,
                                  fontWeight: FontWeight.w700,
                                  color: Colors.white,
                                  letterSpacing: -0.4,
                                ),
                              ),
                              const SizedBox(height: 12),
                              Text(
                                service.description,
                                style: const TextStyle(
                                  fontSize: 14,
                                  height: 1.65,
                                  color: LiquidColors.textSecondary,
                                ),
                              ),
                              const SizedBox(height: 22),
                              Wrap(
                                spacing: 8,
                                runSpacing: 8,
                                children: service.tools.map((tool) {
                                  return Container(
                                    padding: const EdgeInsets.symmetric(
                                      horizontal: 12,
                                      vertical: 6,
                                    ),
                                    decoration: BoxDecoration(
                                      borderRadius: BorderRadius.circular(999),
                                      color:
                                          Colors.white.withValues(alpha: 0.05),
                                      border: Border.all(
                                        color:
                                            Colors.white.withValues(alpha: 0.1),
                                      ),
                                    ),
                                    child: Text(
                                      tool,
                                      style: const TextStyle(
                                        fontSize: 11.5,
                                        fontWeight: FontWeight.w500,
                                        color: Color(0xFFA5F3FC),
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
