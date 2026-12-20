import 'package:flutter/material.dart';
import '../data/portfolio_data.dart';
import '../theme/liquid_theme.dart';
import '../widgets/section_header.dart';
import '../widgets/smooth_scroll_reveal.dart';
import '../widgets/tilt_3d_card.dart';

class ExperienceSection extends StatelessWidget {
  const ExperienceSection({super.key});

  @override
  Widget build(BuildContext context) {
    final isDesktop = LiquidBreakpoints.isDesktop(context);
    final hPad = LiquidBreakpoints.horizontalPadding(context);

    return Padding(
      padding: EdgeInsets.symmetric(horizontal: hPad, vertical: 72),
      child: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 1060),
          child: Column(
            children: [
              const SmoothScrollReveal(
                direction: RevealDirection.bottom,
                distance: 28,
                duration: Duration(milliseconds: 650),
                child: SectionHeader(
                  tag: '04 / Career Trajectory',
                  titlePrefix: 'Work',
                  titleHighlight: 'Experience',
                  subtitle:
                      "Hands-on software house engineering delivering production cross-platform mobile applications across Pakistan's tech ecosystem.",
                  centered: true,
                ),
              ),
              const SizedBox(height: 48),
              Stack(
                children: [
                  // Glowing vertical liquid timeline beam
                  Positioned(
                    top: 20,
                    bottom: 20,
                    left: isDesktop ? null : 10,
                    right: isDesktop ? null : null,
                    child: isDesktop
                        ? const SizedBox.shrink()
                        : Container(
                            width: 2,
                            decoration: BoxDecoration(
                              gradient: LinearGradient(
                                begin: Alignment.topCenter,
                                end: Alignment.bottomCenter,
                                colors: [
                                  LiquidColors.cyan,
                                  LiquidColors.indigo.withValues(alpha: 0.6),
                                  Colors.transparent,
                                ],
                              ),
                            ),
                          ),
                  ),
                  if (isDesktop)
                    Positioned.fill(
                      child: Align(
                        alignment: Alignment.center,
                        child: Container(
                          width: 2,
                          margin: const EdgeInsets.symmetric(vertical: 20),
                          decoration: BoxDecoration(
                            gradient: LinearGradient(
                              begin: Alignment.topCenter,
                              end: Alignment.bottomCenter,
                              colors: [
                                LiquidColors.cyan,
                                LiquidColors.indigo.withValues(alpha: 0.65),
                                Colors.transparent,
                              ],
                            ),
                          ),
                        ),
                      ),
                    ),
                  Column(
                    children: List.generate(PortfolioData.experience.length, (i) {
                      final item = PortfolioData.experience[i];
                      final isLeft = i.isEven;
                      return Padding(
                        padding: EdgeInsets.only(
                          bottom:
                              i == PortfolioData.experience.length - 1 ? 0 : 28,
                        ),
                        child: isDesktop
                            ? _buildDesktopRow(item, isLeft)
                            : _buildMobileRow(item),
                      );
                    }),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildDesktopRow(ExperienceData item, bool isLeft) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Expanded(
          child: isLeft
              ? Padding(
                  padding: const EdgeInsets.only(right: 28),
                  child: SmoothScrollReveal(
                    direction: RevealDirection.left,
                    distance: 46,
                    duration: const Duration(milliseconds: 740),
                    child: _buildExperienceCard(item),
                  ),
                )
              : const SizedBox.shrink(),
        ),
        Padding(
          padding: const EdgeInsets.only(top: 24),
          child: _TimelineNode(current: item.current),
        ),
        Expanded(
          child: !isLeft
              ? Padding(
                  padding: const EdgeInsets.only(left: 28),
                  child: SmoothScrollReveal(
                    direction: RevealDirection.right,
                    distance: 46,
                    duration: const Duration(milliseconds: 740),
                    child: _buildExperienceCard(item),
                  ),
                )
              : const SizedBox.shrink(),
        ),
      ],
    );
  }

  Widget _buildMobileRow(ExperienceData item) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.only(top: 22),
          child: _TimelineNode(current: item.current),
        ),
        const SizedBox(width: 16),
        Expanded(
          child: SmoothScrollReveal(
            direction: RevealDirection.right,
            distance: 36,
            duration: const Duration(milliseconds: 700),
            child: _buildExperienceCard(item),
          ),
        ),
      ],
    );
  }

  Widget _buildExperienceCard(ExperienceData item) {
    return Tilt3DCard(
      padding: const EdgeInsets.all(24),
      borderRadius: 24,
      maxTiltRadians: 0.06,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Wrap(
            spacing: 8,
            runSpacing: 8,
            crossAxisAlignment: WrapCrossAlignment.center,
            children: [
              Container(
                padding:
                    const EdgeInsets.symmetric(horizontal: 11, vertical: 5),
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(999),
                  color: LiquidColors.cyan.withValues(alpha: 0.12),
                  border: Border.all(
                    color: LiquidColors.cyan.withValues(alpha: 0.30),
                  ),
                ),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    const Icon(
                      Icons.work_outline_rounded,
                      size: 13,
                      color: LiquidColors.cyan,
                    ),
                    const SizedBox(width: 6),
                    Text(
                      item.type,
                      style: const TextStyle(
                        fontSize: 11,
                        fontWeight: FontWeight.w600,
                        color: LiquidColors.cyan,
                      ),
                    ),
                  ],
                ),
              ),
              if (item.current)
                Container(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(999),
                    color: LiquidColors.emerald.withValues(alpha: 0.12),
                    border: Border.all(
                      color: LiquidColors.emerald.withValues(alpha: 0.35),
                    ),
                  ),
                  child: const Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Icon(
                        Icons.circle,
                        size: 7,
                        color: LiquidColors.emerald,
                      ),
                      SizedBox(width: 5),
                      Text(
                        'CURRENT',
                        style: TextStyle(
                          fontSize: 10,
                          fontWeight: FontWeight.w700,
                          letterSpacing: 1.0,
                          color: LiquidColors.emerald,
                        ),
                      ),
                    ],
                  ),
                ),
            ],
          ),
          const SizedBox(height: 16),
          Text(
            item.company,
            style: const TextStyle(
              fontSize: 20,
              fontWeight: FontWeight.w700,
              color: Colors.white,
              letterSpacing: -0.3,
            ),
          ),
          const SizedBox(height: 4),
          Text(
            item.position,
            style: const TextStyle(
              fontSize: 14.5,
              fontWeight: FontWeight.w600,
              color: Color(0xFFA5B4FC),
            ),
          ),
          const SizedBox(height: 10),
          Wrap(
            spacing: 16,
            runSpacing: 6,
            children: [
              Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  const Icon(
                    Icons.calendar_today_rounded,
                    size: 13,
                    color: LiquidColors.cyan,
                  ),
                  const SizedBox(width: 6),
                  Text(
                    item.duration,
                    style: const TextStyle(
                      fontSize: 12,
                      color: LiquidColors.textMuted,
                    ),
                  ),
                ],
              ),
              Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  const Icon(
                    Icons.location_on_outlined,
                    size: 14,
                    color: Color(0xFFA5B4FC),
                  ),
                  const SizedBox(width: 4),
                  Text(
                    item.location,
                    style: const TextStyle(
                      fontSize: 12,
                      color: LiquidColors.textMuted,
                    ),
                  ),
                ],
              ),
            ],
          ),
          const SizedBox(height: 16),
          Text(
            item.description,
            style: const TextStyle(
              fontSize: 13.5,
              height: 1.65,
              color: LiquidColors.textSecondary,
            ),
          ),
          const SizedBox(height: 18),
          Wrap(
            spacing: 7,
            runSpacing: 7,
            children: item.technologies.map((tech) {
              return Container(
                padding:
                    const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(8),
                  color: Colors.white.withValues(alpha: 0.05),
                  border: Border.all(
                    color: Colors.white.withValues(alpha: 0.11),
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
    );
  }
}

class _TimelineNode extends StatelessWidget {
  final bool current;
  const _TimelineNode({required this.current});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 22,
      height: 22,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        color: LiquidColors.abyss,
        border: Border.all(
          color: LiquidColors.cyan.withValues(alpha: 0.8),
          width: 1.8,
        ),
        boxShadow: [
          BoxShadow(
            color: LiquidColors.cyan.withValues(alpha: 0.65),
            blurRadius: 16,
          ),
        ],
      ),
      alignment: Alignment.center,
      child: Container(
        width: 8,
        height: 8,
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          color: current ? LiquidColors.emerald : LiquidColors.cyan,
        ),
      ),
    );
  }
}
