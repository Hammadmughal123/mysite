import 'package:flutter/material.dart';
import '../data/portfolio_data.dart';
import '../theme/liquid_theme.dart';
import '../widgets/section_header.dart';
import '../widgets/smooth_scroll_reveal.dart';

/// Unified Dark-Space Bento Career Trajectory (`04 / Work Experience`).
/// Matches the exact 1180px container, shared Editorial SectionHeader, 20px
/// 1px luminous gradient Bento cards, and >=11px WCAG AA typography scale across
/// the entire portfolio — zero Tilt3DCard lag, zero heavy blurs.
class ExperienceSection extends StatelessWidget {
  const ExperienceSection({super.key});

  static const List<Color> _roleAccents = [
    LiquidColors.emerald,
    LiquidColors.cyan,
    LiquidColors.indigo,
  ];

  @override
  Widget build(BuildContext context) {
    final screenW = MediaQuery.sizeOf(context).width;
    final isDesktop = screenW >= 960;
    final isMobile = LiquidBreakpoints.isMobile(context);
    final hPad = LiquidBreakpoints.horizontalPadding(context);

    return Padding(
      padding: EdgeInsets.symmetric(
        horizontal: hPad,
        vertical: isDesktop
            ? LiquidSpacing.sectionVerticalDesktop
            : LiquidSpacing.sectionVerticalMobile,
      ),
      child: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(
            maxWidth: LiquidSpacing.maxContentWidth,
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              SmoothScrollReveal(
                direction: RevealDirection.bottom,
                duration: const Duration(milliseconds: 460),
                child: SectionHeader(
                  tag: '04  /  Career Trajectory',
                  titlePrefix: 'Work',
                  titleHighlight: 'Experience',
                  subtitle:
                      "Hands-on software house engineering delivering production cross-platform and native mobile apps across Pakistan's tech ecosystem.",
                  trailing: isDesktop
                      ? Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 14,
                            vertical: 10,
                          ),
                          decoration: BoxDecoration(
                            borderRadius:
                                BorderRadius.circular(LiquidRadius.inner),
                            color: LiquidColors.cardTop,
                            border: Border.all(color: LiquidColors.borderSubtle),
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
                              Text(
                                '3+ YEARS PRODUCTION',
                                style: LiquidType.micro(
                                  color: LiquidColors.textPrimary,
                                ),
                              ),
                            ],
                          ),
                        )
                      : null,
                ),
              ),
              SizedBox(
                height: isDesktop
                    ? LiquidSpacing.headerGapDesktop
                    : LiquidSpacing.headerGapMobile,
              ),
              Stack(
                children: [
                  // Crisp vertical timeline beam
                  if (!isDesktop)
                    Positioned(
                      top: 22,
                      bottom: 22,
                      left: 10,
                      child: Container(
                        width: 2,
                        decoration: BoxDecoration(
                          gradient: LinearGradient(
                            begin: Alignment.topCenter,
                            end: Alignment.bottomCenter,
                            colors: [
                              LiquidColors.emerald,
                              LiquidColors.cyan,
                              LiquidColors.indigo.withValues(alpha: 0.45),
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
                          margin: const EdgeInsets.symmetric(vertical: 22),
                          decoration: BoxDecoration(
                            gradient: LinearGradient(
                              begin: Alignment.topCenter,
                              end: Alignment.bottomCenter,
                              colors: [
                                LiquidColors.emerald,
                                LiquidColors.cyan,
                                LiquidColors.indigo.withValues(alpha: 0.45),
                              ],
                            ),
                          ),
                        ),
                      ),
                    ),
                  Column(
                    children: List.generate(PortfolioData.experience.length, (i) {
                      final item = PortfolioData.experience[i];
                      final accent = _roleAccents[i % _roleAccents.length];
                      final isLeft = i.isEven;
                      return Padding(
                        padding: EdgeInsets.only(
                          bottom: i == PortfolioData.experience.length - 1
                              ? 0
                              : 24,
                        ),
                        child: isDesktop
                            ? _buildDesktopRow(item, accent, isLeft)
                            : _buildMobileRow(item, accent, isMobile),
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

  Widget _buildDesktopRow(ExperienceData item, Color accent, bool isLeft) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Expanded(
          child: isLeft
              ? Padding(
                  padding: const EdgeInsets.only(right: 28),
                  child: SmoothScrollReveal(
                    direction: RevealDirection.left,
                    duration: const Duration(milliseconds: 500),
                    child: _ExperienceBentoCard(
                      item: item,
                      accent: accent,
                      isMobile: false,
                    ),
                  ),
                )
              : const SizedBox.shrink(),
        ),
        Padding(
          padding: const EdgeInsets.only(top: 26),
          child: _TimelineNode(accent: accent),
        ),
        Expanded(
          child: !isLeft
              ? Padding(
                  padding: const EdgeInsets.only(left: 28),
                  child: SmoothScrollReveal(
                    direction: RevealDirection.right,
                    duration: const Duration(milliseconds: 500),
                    child: _ExperienceBentoCard(
                      item: item,
                      accent: accent,
                      isMobile: false,
                    ),
                  ),
                )
              : const SizedBox.shrink(),
        ),
      ],
    );
  }

  Widget _buildMobileRow(ExperienceData item, Color accent, bool isMobile) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.only(top: 22),
          child: _TimelineNode(accent: accent),
        ),
        const SizedBox(width: 16),
        Expanded(
          child: _ExperienceBentoCard(
            item: item,
            accent: accent,
            isMobile: isMobile,
          ),
        ),
      ],
    );
  }
}

class _ExperienceBentoCard extends StatefulWidget {
  final ExperienceData item;
  final Color accent;
  final bool isMobile;

  const _ExperienceBentoCard({
    required this.item,
    required this.accent,
    required this.isMobile,
  });

  @override
  State<_ExperienceBentoCard> createState() => _ExperienceBentoCardState();
}

class _ExperienceBentoCardState extends State<_ExperienceBentoCard> {
  bool _hovered = false;

  @override
  Widget build(BuildContext context) {
    final item = widget.item;
    final accent = widget.accent;
    final active = !widget.isMobile && _hovered;

    final card = Transform.translate(
      offset: Offset(0.0, active ? -4.0 : 0.0),
      child: Container(
        padding: const EdgeInsets.all(1.1),
        decoration: LiquidColors.bentoRim(
          accent: accent,
          hovered: active,
        ),
        child: Container(
          padding: EdgeInsets.all(widget.isMobile ? 20 : 26),
          decoration: LiquidColors.bentoSurface(hovered: active),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Top Badge Row
              Wrap(
                spacing: 8,
                runSpacing: 8,
                crossAxisAlignment: WrapCrossAlignment.center,
                children: [
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 10,
                      vertical: 5,
                    ),
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(LiquidRadius.chip),
                      color: accent.withValues(alpha: 0.12),
                      border: Border.all(
                        color: accent.withValues(alpha: 0.34),
                      ),
                    ),
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Icon(
                          Icons.work_outline_rounded,
                          size: 13,
                          color: accent,
                        ),
                        const SizedBox(width: 6),
                        Text(
                          item.type,
                          style: TextStyle(
                            fontSize: 11.5,
                            fontWeight: FontWeight.w600,
                            color: accent,
                          ),
                        ),
                      ],
                    ),
                  ),
                  if (item.current)
                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 10,
                        vertical: 5,
                      ),
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(LiquidRadius.chip),
                        color: LiquidColors.emerald.withValues(alpha: 0.14),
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
                            'CURRENT',
                            style: TextStyle(
                              fontSize: 11,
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

              // Company & Role
              Text(
                item.company,
                style: LiquidType.cardTitleLg(isWide: false),
              ),
              const SizedBox(height: 4),
              Text(
                item.position,
                style: TextStyle(
                  fontSize: 14.5,
                  fontWeight: FontWeight.w600,
                  color: accent,
                ),
              ),
              const SizedBox(height: 10),

              // Duration + Location Metadata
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
                          fontSize: 12.5,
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
                        color: LiquidColors.indigo,
                      ),
                      const SizedBox(width: 4),
                      Text(
                        item.location,
                        style: const TextStyle(
                          fontSize: 12.5,
                          color: LiquidColors.textMuted,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
              const SizedBox(height: 14),

              Text(
                item.description,
                style: LiquidType.body,
              ),
              const SizedBox(height: 18),

              Container(
                height: 1,
                color: Colors.white.withValues(alpha: 0.08),
              ),
              const SizedBox(height: 14),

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
                      borderRadius: BorderRadius.circular(LiquidRadius.chip),
                      color: active
                          ? accent.withValues(alpha: 0.10)
                          : Colors.white.withValues(alpha: 0.045),
                      border: Border.all(
                        color: active
                            ? accent.withValues(alpha: 0.34)
                            : Colors.white.withValues(alpha: 0.09),
                      ),
                    ),
                    child: Text(
                      tech,
                      style: LiquidType.chip(
                        color: active
                            ? LiquidColors.textPrimary
                            : LiquidColors.textSecondary,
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

class _TimelineNode extends StatelessWidget {
  final Color accent;
  const _TimelineNode({required this.accent});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 22,
      height: 22,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        color: LiquidColors.abyss,
        border: Border.all(
          color: accent.withValues(alpha: 0.85),
          width: 1.8,
        ),
      ),
      alignment: Alignment.center,
      child: Container(
        width: 8,
        height: 8,
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          color: accent,
        ),
      ),
    );
  }
}
