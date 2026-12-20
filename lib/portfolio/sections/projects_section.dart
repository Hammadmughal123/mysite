import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';
import '../data/portfolio_data.dart';
import '../theme/liquid_theme.dart';
import '../widgets/brand_icons.dart';
import '../widgets/section_header.dart';
import '../widgets/smooth_scroll_reveal.dart';
import '../widgets/tilt_3d_card.dart';

class ProjectsSection extends StatelessWidget {
  const ProjectsSection({super.key});

  Future<void> _openUrl(String url) async {
    await launchUrl(Uri.parse(url), mode: LaunchMode.externalApplication);
  }

  void _showProjectModal(BuildContext context, ProjectData project) {
    showDialog<void>(
      context: context,
      barrierColor: Colors.black.withValues(alpha: 0.78),
      builder: (dialogCtx) {
        return Dialog(
          backgroundColor: Colors.transparent,
          insetPadding: const EdgeInsets.all(20),
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 660),
            child: Container(
              decoration: LiquidColors.glassCard(
                radius: 28,
                highlighted: true,
              ),
              child: SingleChildScrollView(
                padding: const EdgeInsets.all(24),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Stack(
                      children: [
                        ClipRRect(
                          borderRadius: BorderRadius.circular(18),
                          child: AspectRatio(
                            aspectRatio: 16 / 10,
                            child: Image.asset(
                              project.imageAsset,
                              fit: BoxFit.cover,
                              cacheWidth: 960,
                            ),
                          ),
                        ),
                        Positioned(
                          right: 10,
                          top: 10,
                          child: InkWell(
                            onTap: () => Navigator.of(dialogCtx).pop(),
                            borderRadius: BorderRadius.circular(12),
                            child: Container(
                              width: 36,
                              height: 36,
                              decoration: LiquidColors.glassCard(radius: 12),
                              child: const Icon(
                                Icons.close_rounded,
                                color: Colors.white,
                                size: 18,
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 20),
                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 12,
                        vertical: 5,
                      ),
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(999),
                        color: LiquidColors.cyan.withValues(alpha: 0.14),
                        border: Border.all(
                          color: LiquidColors.cyan.withValues(alpha: 0.35),
                        ),
                      ),
                      child: Text(
                        project.category,
                        style: const TextStyle(
                          fontSize: 11.5,
                          fontWeight: FontWeight.w600,
                          color: LiquidColors.cyan,
                        ),
                      ),
                    ),
                    const SizedBox(height: 12),
                    Text(
                      project.title,
                      style: const TextStyle(
                        fontSize: 26,
                        fontWeight: FontWeight.w700,
                        color: Colors.white,
                        letterSpacing: -0.5,
                      ),
                    ),
                    const SizedBox(height: 10),
                    Text(
                      project.description,
                      style: const TextStyle(
                        fontSize: 14.5,
                        height: 1.65,
                        color: LiquidColors.textSecondary,
                      ),
                    ),
                    const SizedBox(height: 18),
                    ...project.highlights.map((hl) {
                      return Padding(
                        padding: const EdgeInsets.only(bottom: 8),
                        child: Row(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            const Padding(
                              padding: EdgeInsets.only(top: 2),
                              child: Icon(
                                Icons.check_circle_rounded,
                                size: 16,
                                color: LiquidColors.cyan,
                              ),
                            ),
                            const SizedBox(width: 10),
                            Expanded(
                              child: Text(
                                hl,
                                style: const TextStyle(
                                  fontSize: 13.5,
                                  color: LiquidColors.textPrimary,
                                ),
                              ),
                            ),
                          ],
                        ),
                      );
                    }),
                    const SizedBox(height: 18),
                    const Divider(color: Color(0x1F94A3B8)),
                    const SizedBox(height: 14),
                    Row(
                      children: [
                        Expanded(
                          child: Wrap(
                            spacing: 7,
                            runSpacing: 7,
                            children: project.tech.map((t) {
                              return Container(
                                padding: const EdgeInsets.symmetric(
                                  horizontal: 10,
                                  vertical: 5,
                                ),
                                decoration: BoxDecoration(
                                  borderRadius: BorderRadius.circular(8),
                                  color: Colors.white.withValues(alpha: 0.06),
                                ),
                                child: Text(
                                  t,
                                  style: const TextStyle(
                                    fontSize: 11.5,
                                    color: Color(0xFFA5F3FC),
                                  ),
                                ),
                              );
                            }).toList(),
                          ),
                        ),
                        const SizedBox(width: 12),
                        ElevatedButton.icon(
                          onPressed: () => _openUrl(project.githubUrl),
                          style: ElevatedButton.styleFrom(
                            backgroundColor: LiquidColors.cyan,
                            foregroundColor: LiquidColors.abyss,
                            padding: const EdgeInsets.symmetric(
                              horizontal: 18,
                              vertical: 12,
                            ),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(12),
                            ),
                          ),
                          icon: const Icon(Icons.open_in_new_rounded, size: 16),
                          label: const Text(
                            'View Source',
                            style: TextStyle(fontWeight: FontWeight.w700),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
          ),
        );
      },
    );
  }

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
              SmoothScrollReveal(
                direction: RevealDirection.bottom,
                distance: 28,
                duration: const Duration(milliseconds: 650),
                child: Wrap(
                  spacing: 20,
                  runSpacing: 16,
                  alignment: WrapAlignment.spaceBetween,
                  crossAxisAlignment: WrapCrossAlignment.end,
                  children: [
                    const SectionHeader(
                      tag: '05 / Selected Works',
                      titlePrefix: 'Featured',
                      titleHighlight: 'Projects',
                    ),
                    InkWell(
                      onTap: () => _openUrl(PortfolioData.githubUrl),
                      borderRadius: BorderRadius.circular(14),
                      child: Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 16,
                          vertical: 11,
                        ),
                        decoration: LiquidColors.glassCard(radius: 14),
                        child: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            BrandIcons.github(
                              size: 16,
                              color: LiquidColors.cyan,
                            ),
                            const SizedBox(width: 8),
                            const Text(
                              'Explore All on GitHub',
                              style: TextStyle(
                                fontSize: 12.5,
                                fontWeight: FontWeight.w600,
                                color: Colors.white,
                              ),
                            ),
                            const SizedBox(width: 6),
                            const Icon(
                              Icons.north_east_rounded,
                              size: 14,
                              color: LiquidColors.cyan,
                            ),
                          ],
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 40),
              LayoutBuilder(
                builder: (context, constraints) {
                  final cols = constraints.maxWidth >= 740 ? 2 : 1;
                  const spacing = 24.0;
                  final itemWidth =
                      (constraints.maxWidth - spacing * (cols - 1)) / cols;

                  return Wrap(
                    spacing: spacing,
                    runSpacing: spacing,
                    children: List.generate(PortfolioData.projects.length, (i) {
                      final project = PortfolioData.projects[i];
                      final dir = cols == 2
                          ? (i.isEven
                              ? RevealDirection.left
                              : RevealDirection.right)
                          : RevealDirection.bottom;
                      return SizedBox(
                        width: itemWidth,
                        child: SmoothScrollReveal(
                          direction: dir,
                          distance: 44,
                          initialScale: 0.97,
                          delay: Duration(milliseconds: (i % cols) * 110),
                          duration: const Duration(milliseconds: 740),
                          child: Tilt3DCard(
                          padding: const EdgeInsets.all(14),
                          borderRadius: 26,
                          maxTiltRadians: 0.065,
                          onTap: () => _showProjectModal(context, project),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              ClipRRect(
                                borderRadius: BorderRadius.circular(18),
                                child: AspectRatio(
                                  aspectRatio: 16 / 10,
                                  child: Stack(
                                    fit: StackFit.expand,
                                    children: [
                                      Image.asset(
                                        project.imageAsset,
                                        fit: BoxFit.cover,
                                        cacheWidth: 900,
                                        filterQuality: FilterQuality.medium,
                                      ),
                                      const DecoratedBox(
                                        decoration: BoxDecoration(
                                          gradient: LinearGradient(
                                            begin: Alignment.topCenter,
                                            end: Alignment.bottomCenter,
                                            colors: [
                                              Colors.transparent,
                                              Color(0xD8030712),
                                            ],
                                            stops: [0.55, 1.0],
                                          ),
                                        ),
                                      ),
                                      Positioned(
                                        left: 12,
                                        top: 12,
                                        child: Container(
                                          padding: const EdgeInsets.symmetric(
                                            horizontal: 11,
                                            vertical: 5,
                                          ),
                                          decoration: LiquidColors.glassCard(
                                            radius: 999,
                                          ),
                                          child: Text(
                                            project.category,
                                            style: const TextStyle(
                                              fontSize: 11,
                                              fontWeight: FontWeight.w600,
                                              color: Color(0xFFA5F3FC),
                                            ),
                                          ),
                                        ),
                                      ),
                                      Positioned(
                                        right: 12,
                                        bottom: 12,
                                        child: Container(
                                          width: 36,
                                          height: 36,
                                          decoration: LiquidColors.glassCard(
                                            radius: 11,
                                            highlighted: true,
                                          ),
                                          child: const Icon(
                                            Icons.north_east_rounded,
                                            size: 17,
                                            color: LiquidColors.cyan,
                                          ),
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                              ),
                              Padding(
                                padding: const EdgeInsets.fromLTRB(8, 18, 8, 8),
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      project.title,
                                      style: const TextStyle(
                                        fontSize: 20,
                                        fontWeight: FontWeight.w700,
                                        color: Colors.white,
                                        letterSpacing: -0.3,
                                      ),
                                    ),
                                    const SizedBox(height: 6),
                                    Text(
                                      project.tagline,
                                      style: const TextStyle(
                                        fontSize: 13.5,
                                        height: 1.5,
                                        color: LiquidColors.textSecondary,
                                      ),
                                    ),
                                    const SizedBox(height: 16),
                                    Row(
                                      children: [
                                        Expanded(
                                          child: Wrap(
                                            spacing: 6,
                                            runSpacing: 6,
                                            children: project.tech.map((t) {
                                              return Container(
                                                padding:
                                                    const EdgeInsets.symmetric(
                                                  horizontal: 9,
                                                  vertical: 4,
                                                ),
                                                decoration: BoxDecoration(
                                                  borderRadius:
                                                      BorderRadius.circular(8),
                                                  color: Colors.white
                                                      .withValues(alpha: 0.05),
                                                  border: Border.all(
                                                    color: Colors.white
                                                        .withValues(alpha: 0.1),
                                                  ),
                                                ),
                                                child: Text(
                                                  t,
                                                  style: const TextStyle(
                                                    fontSize: 11,
                                                    color: LiquidColors
                                                        .textSecondary,
                                                  ),
                                                ),
                                              );
                                            }).toList(),
                                          ),
                                        ),
                                        const Text(
                                          'Details →',
                                          style: TextStyle(
                                            fontSize: 12,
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
