import 'dart:ui' show FontFeature, PointerDeviceKind;
import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';
import '../data/portfolio_data.dart';
import '../theme/liquid_theme.dart';
import '../widgets/brand_icons.dart';
import '../widgets/section_header.dart';
import '../widgets/smooth_scroll_reveal.dart';

/// Custom scroll behavior enabling mouse-drag + touch + trackpad scrolling on
/// the horizontal projects carousel across Flutter Web & Mobile.
class _HorizontalDragBehavior extends MaterialScrollBehavior {
  const _HorizontalDragBehavior();

  @override
  Set<PointerDeviceKind> get dragDevices => const {
        PointerDeviceKind.touch,
        PointerDeviceKind.mouse,
        PointerDeviceKind.trackpad,
        PointerDeviceKind.stylus,
      };
}

/// Dashing Dribbble / App Store Editorial Projects Section:
/// - TOP (Pinned Flagship): **Qalb-e-Huda** (Heart of Guidance) rendered in a
///   luxury Deep Emerald & Metallic Gold 3-Phone Keynote Showcase with real app
///   icon, 3 real app screenshots (Home, Hadith, Duas), feature pillars & rich
///   full-overview modal.
/// - BOTTOM (Horizontal Scroll Carousel): All other projects arranged in a sleek
///   horizontal scrollable strip with mouse-drag support + Desktop `<` / `>` nav
///   controls + studio-framed thumbnails + instant full Case-Study Modal.
/// - Zero `AnimatedContainer` bloat, zero heavy `BoxShadow` blurs, locked 60fps.
class ProjectsSection extends StatefulWidget {
  const ProjectsSection({super.key});

  @override
  State<ProjectsSection> createState() => _ProjectsSectionState();
}

class _ProjectsSectionState extends State<ProjectsSection> {
  final ScrollController _carouselCtrl = ScrollController();

  static const Color _qalbEmerald = Color(0xFF10B981);
  static const Color _qalbGold = Color(0xFFD4AF37);

  static const List<Color> _projectAccents = [
    LiquidColors.cyan,
    LiquidColors.indigo,
    LiquidColors.emerald,
    LiquidColors.violet,
  ];

  @override
  void dispose() {
    _carouselCtrl.dispose();
    super.dispose();
  }

  void _scrollCarousel(double delta) {
    if (!_carouselCtrl.hasClients) return;
    final target = (_carouselCtrl.offset + delta)
        .clamp(0.0, _carouselCtrl.position.maxScrollExtent);
    _carouselCtrl.animateTo(
      target,
      duration: const Duration(milliseconds: 360),
      curve: Curves.easeOutCubic,
    );
  }

  Future<void> _openUrl(String url) async {
    await launchUrl(Uri.parse(url), mode: LaunchMode.externalApplication);
  }

  void _showProjectModal(
    BuildContext context,
    ProjectData project,
    Color accent, {
    Color? secondaryAccent,
    int initialScreenIndex = 0,
  }) {
    final screens = project.galleryAssets.isNotEmpty
        ? project.galleryAssets
        : <String>[project.imageAsset];
    int activeScreen = initialScreenIndex.clamp(0, screens.length - 1);
    const screenLabels = ['Home · Quran', 'Hadith Books', 'Daily Duas'];

    showDialog<void>(
      context: context,
      barrierColor: Colors.black.withValues(alpha: 0.84),
      builder: (dialogCtx) {
        return StatefulBuilder(
          builder: (ctx, setModalState) {
            final isMultiPhone = screens.length > 1;
            return Dialog(
              backgroundColor: Colors.transparent,
              insetPadding: const EdgeInsets.all(18),
              child: ConstrainedBox(
                constraints: const BoxConstraints(maxWidth: 740),
                child: Container(
                  padding: const EdgeInsets.all(1.2),
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(26),
                    gradient: LinearGradient(
                      begin: Alignment.topLeft,
                      end: Alignment.bottomRight,
                      colors: [
                        accent.withValues(alpha: 0.70),
                        (secondaryAccent ?? LiquidColors.indigo)
                            .withValues(alpha: 0.35),
                        const Color(0x2294A3B8),
                      ],
                    ),
                  ),
                  child: Container(
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(25),
                      color: const Color(0xF7070E1D),
                    ),
                    child: SingleChildScrollView(
                      padding: const EdgeInsets.all(24),
                      child: Column(
                        mainAxisSize: MainAxisSize.min,
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          // Header bar with app icon (if present) + close button
                          Row(
                            children: [
                              if (project.iconAsset != null) ...[
                                Container(
                                  width: 44,
                                  height: 44,
                                  padding: const EdgeInsets.all(1.2),
                                  decoration: BoxDecoration(
                                    borderRadius: BorderRadius.circular(12),
                                    gradient: LinearGradient(
                                      colors: [
                                        secondaryAccent ?? accent,
                                        accent,
                                      ],
                                    ),
                                  ),
                                  child: ClipRRect(
                                    borderRadius: BorderRadius.circular(11),
                                    clipBehavior: Clip.hardEdge,
                                    child: Image.asset(
                                      project.iconAsset!,
                                      semanticLabel: '${project.title} app icon',
                                      fit: BoxFit.cover,
                                      cacheWidth: 128,
                                    ),
                                  ),
                                ),
                                const SizedBox(width: 12),
                              ],
                              Expanded(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      project.category.toUpperCase(),
                                      style: TextStyle(
                                        fontSize: 11,
                                        fontWeight: FontWeight.w700,
                                        letterSpacing: 1.4,
                                        color: secondaryAccent ?? accent,
                                      ),
                                    ),
                                    const SizedBox(height: 2),
                                    Text(
                                      project.title,
                                      style: const TextStyle(
                                        fontSize: 22,
                                        fontWeight: FontWeight.w700,
                                        color: Colors.white,
                                        letterSpacing: -0.5,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                              MouseRegion(
                                cursor: SystemMouseCursors.click,
                                child: GestureDetector(
                                  onTap: () => Navigator.of(dialogCtx).pop(),
                                  child: Container(
                                    width: 36,
                                    height: 36,
                                    decoration: BoxDecoration(
                                      shape: BoxShape.circle,
                                      color: Colors.white.withValues(alpha: 0.06),
                                      border: Border.all(
                                        color:
                                            Colors.white.withValues(alpha: 0.16),
                                      ),
                                    ),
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
                          const SizedBox(height: 18),

                          // Studio Showcase Stage (supports multi-screen switcher for Qalb-e-Huda!)
                          Container(
                            width: double.infinity,
                            padding: const EdgeInsets.all(14),
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(18),
                              color: const Color(0xFF040914),
                              border: Border.all(
                                color: accent.withValues(alpha: 0.24),
                              ),
                            ),
                            child: Column(
                              children: [
                                if (isMultiPhone)
                                  ConstrainedBox(
                                    constraints:
                                        const BoxConstraints(maxHeight: 380),
                                    child: ClipRRect(
                                      borderRadius: BorderRadius.circular(16),
                                      clipBehavior: Clip.hardEdge,
                                      child: Image.asset(
                                        screens[activeScreen],
                                        semanticLabel:
                                            '${project.title} screen preview',
                                        fit: BoxFit.contain,
                                        cacheWidth: 680,
                                        filterQuality: FilterQuality.medium,
                                      ),
                                    ),
                                  )
                                else
                                  ClipRRect(
                                    borderRadius: BorderRadius.circular(12),
                                    clipBehavior: Clip.hardEdge,
                                    child: AspectRatio(
                                      aspectRatio: 16 / 10,
                                      child: Image.asset(
                                        screens[0],
                                        semanticLabel:
                                            '${project.title} showcase mockup',
                                        fit: BoxFit.cover,
                                        cacheWidth: 900,
                                        filterQuality: FilterQuality.medium,
                                      ),
                                    ),
                                  ),
                                if (isMultiPhone) ...[
                                  const SizedBox(height: 12),
                                  Wrap(
                                    spacing: 8,
                                    runSpacing: 8,
                                    alignment: WrapAlignment.center,
                                    children: List.generate(screens.length, (i) {
                                      final sel = i == activeScreen;
                                      return MouseRegion(
                                        cursor: SystemMouseCursors.click,
                                        child: GestureDetector(
                                          onTap: () => setModalState(
                                            () => activeScreen = i,
                                          ),
                                          child: Container(
                                            padding: const EdgeInsets.symmetric(
                                              horizontal: 12,
                                              vertical: 6,
                                            ),
                                            decoration: BoxDecoration(
                                              borderRadius:
                                                  BorderRadius.circular(8),
                                              color: sel
                                                  ? accent.withValues(
                                                      alpha: 0.18,
                                                    )
                                                  : Colors.white.withValues(
                                                      alpha: 0.04,
                                                    ),
                                              border: Border.all(
                                                color: sel
                                                    ? accent.withValues(
                                                        alpha: 0.60,
                                                      )
                                                    : Colors.white.withValues(
                                                        alpha: 0.10,
                                                      ),
                                              ),
                                            ),
                                            child: Text(
                                              i < screenLabels.length
                                                  ? screenLabels[i]
                                                  : 'Screen ${i + 1}',
                                              style: TextStyle(
                                                fontSize: 11.5,
                                                fontWeight: sel
                                                    ? FontWeight.w600
                                                    : FontWeight.w500,
                                                color: sel
                                                    ? Colors.white
                                                    : LiquidColors.textMuted,
                                              ),
                                            ),
                                          ),
                                        ),
                                      );
                                    }),
                                  ),
                                ],
                              ],
                            ),
                          ),
                          const SizedBox(height: 18),

                          Text(
                            project.description,
                            style: const TextStyle(
                              fontSize: 14,
                              height: 1.66,
                              color: LiquidColors.textSecondary,
                            ),
                          ),
                          const SizedBox(height: 18),

                          // Structured feature groups (for Qalb-e-Huda) or highlights
                          if (project.featureGroups.isNotEmpty)
                            ...project.featureGroups.map((group) {
                              return Padding(
                                padding: const EdgeInsets.only(bottom: 16),
                                child: Container(
                                  padding: const EdgeInsets.all(14),
                                  decoration: BoxDecoration(
                                    borderRadius: BorderRadius.circular(14),
                                    color: Colors.white.withValues(alpha: 0.03),
                                    border: Border.all(
                                      color:
                                          Colors.white.withValues(alpha: 0.08),
                                    ),
                                  ),
                                  child: Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      Text(
                                        group.heading,
                                        style: TextStyle(
                                          fontSize: 11,
                                          fontWeight: FontWeight.w700,
                                          letterSpacing: 1.3,
                                          color: secondaryAccent ?? accent,
                                        ),
                                      ),
                                      const SizedBox(height: 10),
                                      ...group.bullets.map((b) {
                                        return Padding(
                                          padding:
                                              const EdgeInsets.only(bottom: 7),
                                          child: Row(
                                            crossAxisAlignment:
                                                CrossAxisAlignment.start,
                                            children: [
                                              Container(
                                                width: 16,
                                                height: 16,
                                                margin: const EdgeInsets.only(
                                                  top: 2,
                                                ),
                                                decoration: BoxDecoration(
                                                  borderRadius:
                                                      BorderRadius.circular(4),
                                                  color: accent.withValues(
                                                    alpha: 0.14,
                                                  ),
                                                ),
                                                child: Icon(
                                                  Icons.check_rounded,
                                                  size: 11,
                                                  color: accent,
                                                ),
                                              ),
                                              const SizedBox(width: 9),
                                              Expanded(
                                                child: Text(
                                                  b,
                                                  style: const TextStyle(
                                                    fontSize: 13,
                                                    height: 1.5,
                                                    color: Color(0xFFE2E8F0),
                                                  ),
                                                ),
                                              ),
                                            ],
                                          ),
                                        );
                                      }),
                                    ],
                                  ),
                                ),
                              );
                            })
                          else
                            ...project.highlights.map((hl) {
                              return Padding(
                                padding: const EdgeInsets.only(bottom: 9),
                                child: Row(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Container(
                                      width: 18,
                                      height: 18,
                                      margin: const EdgeInsets.only(top: 2),
                                      decoration: BoxDecoration(
                                        borderRadius: BorderRadius.circular(5),
                                        color: accent.withValues(alpha: 0.14),
                                        border: Border.all(
                                          color: accent.withValues(alpha: 0.36),
                                        ),
                                      ),
                                      child: Icon(
                                        Icons.check_rounded,
                                        size: 12,
                                        color: accent,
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

                          const SizedBox(height: 12),
                          const Divider(color: Color(0x1F94A3B8)),
                          const SizedBox(height: 14),
                          Wrap(
                            spacing: 12,
                            runSpacing: 12,
                            alignment: WrapAlignment.spaceBetween,
                            crossAxisAlignment: WrapCrossAlignment.center,
                            children: [
                              Wrap(
                                spacing: 7,
                                runSpacing: 7,
                                children: project.tech.map((t) {
                                  return Container(
                                    padding: const EdgeInsets.symmetric(
                                      horizontal: 10,
                                      vertical: 5,
                                    ),
                                    decoration: BoxDecoration(
                                      borderRadius: BorderRadius.circular(7),
                                      color:
                                          Colors.white.withValues(alpha: 0.05),
                                      border: Border.all(
                                        color:
                                            Colors.white.withValues(alpha: 0.10),
                                      ),
                                    ),
                                    child: Text(
                                      t,
                                      style: const TextStyle(
                                        fontSize: 11.5,
                                        color: Color(0xFFE2E8F0),
                                      ),
                                    ),
                                  );
                                }).toList(),
                              ),
                              ElevatedButton.icon(
                                onPressed: () => _openUrl(project.githubUrl),
                                style: ElevatedButton.styleFrom(
                                  backgroundColor: accent,
                                  foregroundColor: LiquidColors.abyss,
                                  padding: const EdgeInsets.symmetric(
                                    horizontal: 18,
                                    vertical: 12,
                                  ),
                                  shape: RoundedRectangleBorder(
                                    borderRadius: BorderRadius.circular(11),
                                  ),
                                ),
                                icon: const Icon(
                                  Icons.open_in_new_rounded,
                                  size: 15,
                                ),
                                label: const Text(
                                  'View on GitHub',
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
              ),
            );
          },
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    final screenW = MediaQuery.sizeOf(context).width;
    final isDesktop = screenW >= 960;
    final isMobile = LiquidBreakpoints.isMobile(context);
    final hPad = LiquidBreakpoints.horizontalPadding(context);
    final flagship = PortfolioData.flagshipProject;
    final otherProjects = PortfolioData.projects;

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
              // Unified Shared Editorial Header + Right-Aligned GitHub CTA
              SmoothScrollReveal(
                direction: RevealDirection.bottom,
                duration: const Duration(milliseconds: 460),
                child: SectionHeader(
                  tag: '05  /  Selected Works',
                  titlePrefix: 'Featured',
                  titleHighlight: 'Projects',
                  subtitle:
                      'Production mobile products and UI systems built across Flutter, Native iOS, Native Android, and offline-first cloud architectures.',
                  trailing: _GithubOutlineCTA(
                    onTap: () => _openUrl(PortfolioData.githubUrl),
                  ),
                ),
              ),
              SizedBox(
                height: isDesktop
                    ? LiquidSpacing.headerGapDesktop
                    : LiquidSpacing.headerGapMobile,
              ),

              // 1. TOP PINNED FLAGSHIP: Qalb-e-Huda (Emerald & Gold 3-Phone Showcase)
              SmoothScrollReveal(
                direction: RevealDirection.bottom,
                duration: const Duration(milliseconds: 520),
                child: _QalbEHudaFlagshipShowcase(
                  project: flagship,
                  isDesktop: isDesktop,
                  isMobile: isMobile,
                  emerald: _qalbEmerald,
                  gold: _qalbGold,
                  onInspectScreen: (screenIdx) => _showProjectModal(
                    context,
                    flagship,
                    _qalbEmerald,
                    secondaryAccent: _qalbGold,
                    initialScreenIndex: screenIdx,
                  ),
                  onOpenGithub: () => _openUrl(flagship.githubUrl),
                ),
              ),
              SizedBox(height: isDesktop ? 38 : 28),

              // 2. BOTTOM HORIZONTAL SCROLL CAROUSEL HEADER + CONTROLS
              SmoothScrollReveal(
                direction: RevealDirection.bottom,
                delay: const Duration(milliseconds: 60),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    Expanded(
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Container(
                            width: 7,
                            height: 7,
                            decoration: const BoxDecoration(
                              shape: BoxShape.circle,
                              color: LiquidColors.cyan,
                            ),
                          ),
                          const SizedBox(width: 9),
                          Flexible(
                            child: Text(
                              isMobile
                                  ? 'MORE WORKS (0${otherProjects.length})'
                                  : 'MORE FEATURED WORKS  (0${otherProjects.length})',
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                              style: const TextStyle(
                                fontSize: 11,
                                fontWeight: FontWeight.w700,
                                letterSpacing: 1.4,
                                color: Color(0xFFCBD5E1),
                                fontFeatures: [FontFeature.tabularFigures()],
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(width: 10),
                    Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        if (!isMobile) ...[
                          const Text(
                            'Scroll or drag',
                            style: TextStyle(
                              fontSize: 11,
                              color: LiquidColors.textMuted,
                            ),
                          ),
                          const SizedBox(width: 12),
                        ] else ...[
                          const Text(
                            'Swipe',
                            style: TextStyle(
                              fontSize: 11.5,
                              fontWeight: FontWeight.w500,
                              color: LiquidColors.cyan,
                            ),
                          ),
                          const SizedBox(width: 8),
                        ],
                        _CarouselArrowBtn(
                          icon: Icons.chevron_left_rounded,
                          onTap: () => _scrollCarousel(-360),
                        ),
                        const SizedBox(width: 8),
                        _CarouselArrowBtn(
                          icon: Icons.chevron_right_rounded,
                          onTap: () => _scrollCarousel(360),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 16),

              // 3. HORIZONTAL SCROLLABLE SHOWCASE STRIP (Mouse Drag + Touch Swipe)
              SmoothScrollReveal(
                direction: RevealDirection.bottom,
                delay: const Duration(milliseconds: 90),
                child: ScrollConfiguration(
                  behavior: const _HorizontalDragBehavior(),
                  child: SingleChildScrollView(
                    controller: _carouselCtrl,
                    scrollDirection: Axis.horizontal,
                    physics: const BouncingScrollPhysics(),
                    padding: const EdgeInsets.only(bottom: 6),
                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: List.generate(otherProjects.length, (i) {
                        final project = otherProjects[i];
                        final accent =
                            _projectAccents[i % _projectAccents.length];
                        return Padding(
                          padding: EdgeInsets.only(
                            right: i < otherProjects.length - 1 ? 18 : 0,
                          ),
                          child: SizedBox(
                            width: isMobile ? 292 : 348,
                            child: _HorizontalProjectCard(
                              index: i,
                              project: project,
                              accent: accent,
                              isMobile: isMobile,
                              onTap: () =>
                                  _showProjectModal(context, project, accent),
                            ),
                          ),
                        );
                      }),
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _GithubOutlineCTA extends StatefulWidget {
  final VoidCallback onTap;
  const _GithubOutlineCTA({required this.onTap});

  @override
  State<_GithubOutlineCTA> createState() => _GithubOutlineCTAState();
}

class _GithubOutlineCTAState extends State<_GithubOutlineCTA> {
  bool _hovered = false;

  @override
  Widget build(BuildContext context) {
    return AccessibleTap(
      label: 'Explore all projects on GitHub',
      focusRadius: 12,
      onHover: (v) => setState(() => _hovered = v),
      onTap: widget.onTap,
      child: Transform.translate(
        offset: Offset(0, _hovered ? -2.0 : 0.0),
        child: Container(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 11),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(12),
            color: _hovered
                ? LiquidColors.cyan.withValues(alpha: 0.14)
                : const Color(0xCC070F20),
            border: Border.all(
              color: _hovered
                  ? LiquidColors.cyan.withValues(alpha: 0.58)
                  : const Color(0x2894A3B8),
            ),
          ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              BrandIcons.github(
                size: 16,
                color: _hovered ? Colors.white : LiquidColors.cyan,
              ),
              const SizedBox(width: 9),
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
    );
  }
}

/// Pinned Flagship Spotlight for **Qalb-e-Huda (Heart of Guidance)** featuring
/// a deep Emerald & Metallic Gold rim, 3-Phone Keynote Stage showcasing Home,
/// Hadith & Duas screens, real App Icon, structured feature highlights, and CTA.
class _QalbEHudaFlagshipShowcase extends StatefulWidget {
  final ProjectData project;
  final bool isDesktop;
  final bool isMobile;
  final Color emerald;
  final Color gold;
  final ValueChanged<int> onInspectScreen;
  final VoidCallback onOpenGithub;

  const _QalbEHudaFlagshipShowcase({
    required this.project,
    required this.isDesktop,
    required this.isMobile,
    required this.emerald,
    required this.gold,
    required this.onInspectScreen,
    required this.onOpenGithub,
  });

  @override
  State<_QalbEHudaFlagshipShowcase> createState() =>
      _QalbEHudaFlagshipShowcaseState();
}

class _QalbEHudaFlagshipShowcaseState
    extends State<_QalbEHudaFlagshipShowcase> {
  int _hoveredPhone = -1;
  int _activeMobileScreen = 0;

  static const List<String> _mobileTabLabels = [
    'Quran & Home',
    'Hadith',
    'Daily Duas',
  ];

  @override
  Widget build(BuildContext context) {
    final p = widget.project;
    final emerald = widget.emerald;
    final gold = widget.gold;
    final screens = p.galleryAssets;

    // 3-Phone Emerald & Gold Studio Keynote Stage
    final phoneStage = Container(
      padding: EdgeInsets.fromLTRB(
        widget.isMobile ? 12 : 18,
        16,
        widget.isMobile ? 12 : 18,
        16,
      ),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(18),
        gradient: const LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [
            Color(0xFF062119),
            Color(0xFF040D11),
            Color(0xFF071A15),
          ],
        ),
        border: Border.all(
          color: gold.withValues(alpha: 0.28),
        ),
      ),
      child: Column(
        children: [
          // Top Studio Stage Label Row
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Container(
                    width: 6.5,
                    height: 6.5,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      color: emerald,
                    ),
                  ),
                  const SizedBox(width: 7),
                  Text(
                    'APP SHOWCASE · 3 LIVE SCREENS',
                    style: TextStyle(
                      fontSize: 11,
                      fontWeight: FontWeight.w700,
                      letterSpacing: 1.2,
                      color: gold.withValues(alpha: 0.94),
                    ),
                  ),
                ],
              ),
              Container(
                padding:
                    const EdgeInsets.symmetric(horizontal: 8, vertical: 3.5),
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(6),
                  color: emerald.withValues(alpha: 0.16),
                  border: Border.all(color: emerald.withValues(alpha: 0.38)),
                ),
                child: Text(
                  'OFFLINE-FIRST',
                  style: TextStyle(
                    fontSize: 11,
                    fontWeight: FontWeight.w700,
                    letterSpacing: 0.9,
                    color: emerald,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 16),

          // Mobile: Interactive Single-Phone Showcase + Segmented Screen Switcher
          // (decodes 1 crisp screen at a time -> 3x faster & far more readable!)
          if (widget.isMobile) ...[
            AccessibleTap(
              label:
                  'Inspect Qalb-e-Huda ${_mobileTabLabels[_activeMobileScreen]} screenshot',
              focusRadius: 20,
              onTap: () => widget.onInspectScreen(_activeMobileScreen),
              child: Center(
                child: ConstrainedBox(
                  constraints: const BoxConstraints(maxWidth: 208),
                  child: Container(
                    padding: const EdgeInsets.all(6),
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(22),
                      color: const Color(0xFF030A0B),
                      border: Border.all(
                        color: gold.withValues(alpha: 0.56),
                        width: 1.2,
                      ),
                    ),
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Container(
                          width: 34,
                          height: 3.5,
                          margin: const EdgeInsets.only(top: 1, bottom: 5),
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(999),
                            color: Colors.white.withValues(alpha: 0.22),
                          ),
                        ),
                        ClipRRect(
                          borderRadius: BorderRadius.circular(15),
                          clipBehavior: Clip.hardEdge,
                          child: AspectRatio(
                            aspectRatio: 9 / 15.6,
                            child: Image.asset(
                              screens[_activeMobileScreen],
                              semanticLabel:
                                  'Qalb-e-Huda ${_mobileTabLabels[_activeMobileScreen]} screen',
                              fit: BoxFit.cover,
                              cacheWidth: 380,
                              filterQuality: FilterQuality.medium,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ),
            const SizedBox(height: 12),
            // Crisp 3-Tab Segmented Switcher
            Container(
              padding: const EdgeInsets.all(4),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(12),
                color: const Color(0xC0030A0B),
                border: Border.all(color: Colors.white.withValues(alpha: 0.10)),
              ),
              child: Row(
                children: List.generate(_mobileTabLabels.length, (i) {
                  final sel = i == _activeMobileScreen;
                  return Expanded(
                    child: AccessibleTap(
                      label: 'Show ${_mobileTabLabels[i]} screen',
                      selected: sel,
                      focusRadius: 9,
                      onTap: () => setState(() => _activeMobileScreen = i),
                      child: Container(
                        padding: const EdgeInsets.symmetric(vertical: 8),
                        alignment: Alignment.center,
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(9),
                          color: sel
                              ? emerald.withValues(alpha: 0.22)
                              : Colors.transparent,
                          border: Border.all(
                            color: sel
                                ? gold.withValues(alpha: 0.52)
                                : Colors.transparent,
                          ),
                        ),
                        child: Text(
                          _mobileTabLabels[i],
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: TextStyle(
                            fontSize: 11.5,
                            fontWeight: sel ? FontWeight.w700 : FontWeight.w500,
                            color: sel ? Colors.white : LiquidColors.textMuted,
                          ),
                        ),
                      ),
                    ),
                  );
                }),
              ),
            ),
          ] else
            // Desktop/Tablet: 3 Real App Screenshots arranged with elevated Center Hero Phone
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                // Left Phone: Hadith Collections
                Expanded(
                  flex: 9,
                  child: _PhoneMockupFrame(
                    asset: screens[1],
                    label: 'Hadith',
                    accent: emerald,
                    isCenter: false,
                    hovered: _hoveredPhone == 1,
                    isMobile: false,
                    onHover: (v) => setState(() => _hoveredPhone = v ? 1 : -1),
                    onTap: () => widget.onInspectScreen(1),
                  ),
                ),
                const SizedBox(width: 14),
                // Center Hero Phone: Home / Quran Mushaf
                Expanded(
                  flex: 11,
                  child: _PhoneMockupFrame(
                    asset: screens[0],
                    label: 'Quran & Home',
                    accent: gold,
                    isCenter: true,
                    hovered: _hoveredPhone == 0,
                    isMobile: false,
                    onHover: (v) => setState(() => _hoveredPhone = v ? 0 : -1),
                    onTap: () => widget.onInspectScreen(0),
                  ),
                ),
                const SizedBox(width: 14),
                // Right Phone: Daily Duas & Adhkar
                Expanded(
                  flex: 9,
                  child: _PhoneMockupFrame(
                    asset: screens[2],
                    label: 'Duas',
                    accent: emerald,
                    isCenter: false,
                    hovered: _hoveredPhone == 2,
                    isMobile: false,
                    onHover: (v) => setState(() => _hoveredPhone = v ? 2 : -1),
                    onTap: () => widget.onInspectScreen(2),
                  ),
                ),
              ],
            ),
          const SizedBox(height: 12),

          // Quick Metrics Strip inside Flagship Stage
          Container(
            padding: const EdgeInsets.symmetric(vertical: 9, horizontal: 10),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(11),
              color: const Color(0xB8030A0B),
              border: Border.all(color: Colors.white.withValues(alpha: 0.08)),
            ),
            child: Row(
              children: [
                Expanded(
                  child: _StageMiniStat(
                    value: '114',
                    label: 'Surahs · 30 Juz',
                    color: gold,
                  ),
                ),
                Container(
                  width: 1,
                  height: 22,
                  color: Colors.white.withValues(alpha: 0.09),
                ),
                Expanded(
                  child: _StageMiniStat(
                    value: '6 Qaris',
                    label: 'Audio + Tafsir',
                    color: emerald,
                  ),
                ),
                Container(
                  width: 1,
                  height: 22,
                  color: Colors.white.withValues(alpha: 0.09),
                ),
                Expanded(
                  child: _StageMiniStat(
                    value: '7 Books',
                    label: 'Offline Hadith',
                    color: gold,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );

    // Right Editorial Narrative Panel with Real App Icon
    final narrativePanel = Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        // Real Qalb-e-Huda App Icon + Flagship Title Block
        Row(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Container(
              width: 58,
              height: 58,
              padding: const EdgeInsets.all(1.5),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(16),
                gradient: LinearGradient(
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                  colors: [gold, emerald],
                ),
              ),
              child: ClipRRect(
                borderRadius: BorderRadius.circular(14.5),
                clipBehavior: Clip.hardEdge,
                child: Image.asset(
                  p.iconAsset!,
                  semanticLabel: '${p.title} app icon',
                  fit: BoxFit.cover,
                  cacheWidth: 160,
                  filterQuality: FilterQuality.medium,
                ),
              ),
            ),
            const SizedBox(width: 15),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 8.5,
                      vertical: 3,
                    ),
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(6),
                      color: gold.withValues(alpha: 0.14),
                      border: Border.all(color: gold.withValues(alpha: 0.40)),
                    ),
                    child: Text(
                      'LATEST FLAGSHIP RELEASE',
                      style: TextStyle(
                        fontSize: 11,
                        fontWeight: FontWeight.w700,
                        letterSpacing: 1.1,
                        color: gold,
                      ),
                    ),
                  ),
                  const SizedBox(height: 5),
                  Text(
                    p.title,
                    style: TextStyle(
                      fontSize: widget.isDesktop ? 28 : 24,
                      fontWeight: FontWeight.w700,
                      color: Colors.white,
                      letterSpacing: -0.7,
                      height: 1.1,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
        const SizedBox(height: 12),
        Text(
          p.tagline,
          style: TextStyle(
            fontSize: 13.5,
            fontWeight: FontWeight.w600,
            color: emerald,
          ),
        ),
        const SizedBox(height: 10),
        Text(
          p.description,
          style: const TextStyle(
            fontSize: 13.5,
            height: 1.64,
            color: LiquidColors.textSecondary,
          ),
        ),
        const SizedBox(height: 16),

        // 4 Core Highlights
        ...p.highlights.map((hl) {
          return Padding(
            padding: const EdgeInsets.only(bottom: 8),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Container(
                  width: 17,
                  height: 17,
                  margin: const EdgeInsets.only(top: 2),
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(5),
                    color: emerald.withValues(alpha: 0.16),
                    border: Border.all(color: emerald.withValues(alpha: 0.38)),
                  ),
                  child: Icon(Icons.check_rounded, size: 11, color: emerald),
                ),
                const SizedBox(width: 10),
                Expanded(
                  child: Text(
                    hl,
                    style: const TextStyle(
                      fontSize: 12.8,
                      height: 1.46,
                      color: Color(0xFFE2E8F0),
                    ),
                  ),
                ),
              ],
            ),
          );
        }),
        const SizedBox(height: 14),

        // Tech Stack Pills
        Wrap(
          spacing: 7,
          runSpacing: 7,
          children: p.tech.map((t) {
            return Container(
              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(7),
                color: emerald.withValues(alpha: 0.08),
                border: Border.all(color: emerald.withValues(alpha: 0.28)),
              ),
              child: Text(
                t,
                style: const TextStyle(
                  fontSize: 11,
                  fontWeight: FontWeight.w500,
                  color: Color(0xFFD1FAE5),
                ),
              ),
            );
          }).toList(),
        ),
        const SizedBox(height: 20),

        // Action Buttons (full-width equal row on mobile, compact wrap on desktop)
        if (widget.isMobile)
          Row(
            children: [
              Expanded(
                child: AccessibleTap(
                  label: 'View full overview of ${p.title}',
                  focusRadius: 11,
                  onTap: () => widget.onInspectScreen(0),
                  child: Container(
                    height: 46,
                    alignment: Alignment.center,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(11),
                      gradient: LinearGradient(colors: [emerald, gold]),
                    ),
                    child: const Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Text(
                          'App Overview',
                          style: TextStyle(
                            fontSize: 13,
                            fontWeight: FontWeight.w700,
                            color: LiquidColors.abyss,
                          ),
                        ),
                        SizedBox(width: 6),
                        Icon(
                          Icons.arrow_forward_rounded,
                          size: 15,
                          color: LiquidColors.abyss,
                        ),
                      ],
                    ),
                  ),
                ),
              ),
              const SizedBox(width: 10),
              Expanded(
                child: AccessibleTap(
                  label: 'Open GitHub profile for ${p.title}',
                  focusRadius: 11,
                  onTap: widget.onOpenGithub,
                  child: Container(
                    height: 46,
                    alignment: Alignment.center,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(11),
                      color: Colors.white.withValues(alpha: 0.06),
                      border: Border.all(
                        color: Colors.white.withValues(alpha: 0.18),
                      ),
                    ),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        BrandIcons.github(size: 15, color: Colors.white),
                        const SizedBox(width: 7),
                        const Text(
                          'GitHub',
                          style: TextStyle(
                            fontSize: 13,
                            fontWeight: FontWeight.w600,
                            color: Colors.white,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ],
          )
        else
          Wrap(
            spacing: 12,
            runSpacing: 10,
            children: [
              AccessibleTap(
                label: 'View full overview of ${p.title}',
                focusRadius: 11,
                onTap: () => widget.onInspectScreen(0),
                child: Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 18,
                    vertical: 11.5,
                  ),
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(11),
                    gradient: LinearGradient(
                      colors: [emerald, gold],
                    ),
                  ),
                  child: const Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Text(
                        'Full App Overview',
                        style: TextStyle(
                          fontSize: 13,
                          fontWeight: FontWeight.w700,
                          color: LiquidColors.abyss,
                        ),
                      ),
                      SizedBox(width: 7),
                      Icon(
                        Icons.arrow_forward_rounded,
                        size: 15,
                        color: LiquidColors.abyss,
                      ),
                    ],
                  ),
                ),
              ),
              AccessibleTap(
                label: 'Open GitHub profile for ${p.title}',
                focusRadius: 11,
                onTap: widget.onOpenGithub,
                child: Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 16,
                    vertical: 11.5,
                  ),
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(11),
                    color: Colors.white.withValues(alpha: 0.05),
                    border: Border.all(
                      color: Colors.white.withValues(alpha: 0.16),
                    ),
                  ),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      BrandIcons.github(size: 15, color: Colors.white),
                      const SizedBox(width: 8),
                      const Text(
                        'GitHub Profile',
                        style: TextStyle(
                          fontSize: 13,
                          fontWeight: FontWeight.w600,
                          color: Colors.white,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
      ],
    );

    return Container(
      padding: const EdgeInsets.all(1.3),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(24),
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [
            gold.withValues(alpha: 0.62),
            emerald.withValues(alpha: 0.48),
            const Color(0x2094A3B8),
            gold.withValues(alpha: 0.30),
          ],
        ),
      ),
      child: Container(
        padding: EdgeInsets.all(widget.isDesktop ? 28 : 18),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(23),
          gradient: const LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [
              Color(0xE8071917),
              Color(0xE2050C14),
              Color(0xE6040912),
            ],
          ),
        ),
        child: widget.isDesktop
            ? Row(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  Expanded(flex: 12, child: phoneStage),
                  const SizedBox(width: 30),
                  Expanded(flex: 10, child: narrativePanel),
                ],
              )
            : Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  phoneStage,
                  const SizedBox(height: 22),
                  narrativePanel,
                ],
              ),
      ),
    );
  }
}

class _PhoneMockupFrame extends StatelessWidget {
  final String asset;
  final String label;
  final Color accent;
  final bool isCenter;
  final bool hovered;
  final bool isMobile;
  final ValueChanged<bool> onHover;
  final VoidCallback onTap;

  const _PhoneMockupFrame({
    required this.asset,
    required this.label,
    required this.accent,
    required this.isCenter,
    required this.hovered,
    required this.isMobile,
    required this.onHover,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final frame = Transform.translate(
      offset: Offset(0, hovered ? -6.0 : (isCenter ? -4.0 : 4.0)),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Container(
            padding: const EdgeInsets.all(2.5),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(isCenter ? 18 : 15),
              color: const Color(0xFF0A1412),
              border: Border.all(
                color: (hovered || isCenter)
                    ? accent.withValues(alpha: hovered ? 0.85 : 0.55)
                    : Colors.white.withValues(alpha: 0.14),
                width: isCenter ? 1.3 : 1.0,
              ),
            ),
            child: ClipRRect(
              borderRadius: BorderRadius.circular(isCenter ? 15.5 : 12.5),
              clipBehavior: Clip.hardEdge,
              child: AspectRatio(
                aspectRatio: 9 / 17.2,
                child: Image.asset(
                  asset,
                  semanticLabel: 'Qalb-e-Huda $label screen',
                  fit: BoxFit.cover,
                  cacheWidth: isMobile ? 280 : 420,
                  filterQuality:
                      isMobile ? FilterQuality.low : FilterQuality.medium,
                ),
              ),
            ),
          ),
          const SizedBox(height: 7),
          Text(
            label,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: TextStyle(
              fontSize: 11,
              fontWeight: isCenter || hovered ? FontWeight.w600 : FontWeight.w500,
              color: isCenter || hovered ? accent : LiquidColors.textMuted,
            ),
          ),
        ],
      ),
    );

    if (isMobile) {
      return GestureDetector(onTap: onTap, child: frame);
    }

    return MouseRegion(
      cursor: SystemMouseCursors.click,
      onEnter: (_) => onHover(true),
      onExit: (_) => onHover(false),
      child: GestureDetector(onTap: onTap, child: frame),
    );
  }
}

class _StageMiniStat extends StatelessWidget {
  final String value;
  final String label;
  final Color color;

  const _StageMiniStat({
    required this.value,
    required this.label,
    required this.color,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Text(
          value,
          style: TextStyle(
            fontSize: 13.5,
            fontWeight: FontWeight.w700,
            color: color,
            fontFeatures: const [FontFeature.tabularFigures()],
          ),
        ),
        const SizedBox(height: 1),
        Text(
          label,
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
          style: const TextStyle(
            fontSize: 11,
            color: LiquidColors.textMuted,
          ),
        ),
      ],
    );
  }
}

class _CarouselArrowBtn extends StatefulWidget {
  final IconData icon;
  final VoidCallback onTap;

  const _CarouselArrowBtn({
    required this.icon,
    required this.onTap,
  });

  @override
  State<_CarouselArrowBtn> createState() => _CarouselArrowBtnState();
}

class _CarouselArrowBtnState extends State<_CarouselArrowBtn> {
  bool _hovered = false;

  @override
  Widget build(BuildContext context) {
    final dirLabel = widget.icon == Icons.chevron_left_rounded
        ? 'Scroll projects left'
        : 'Scroll projects right';
    return AccessibleTap(
      label: dirLabel,
      focusRadius: 999,
      onHover: (v) => setState(() => _hovered = v),
      onTap: widget.onTap,
      child: Container(
        width: 34,
        height: 34,
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          color: _hovered
              ? LiquidColors.cyan.withValues(alpha: 0.18)
              : const Color(0xCC070F20),
          border: Border.all(
            color: _hovered
                ? LiquidColors.cyan.withValues(alpha: 0.60)
                : const Color(0x2894A3B8),
          ),
        ),
        child: Icon(
          widget.icon,
          size: 19,
          color: _hovered ? LiquidColors.cyan : Colors.white,
        ),
      ),
    );
  }
}

/// Studio-framed Horizontal Carousel Project Card with crisp hover elevation.
class _HorizontalProjectCard extends StatefulWidget {
  final int index;
  final ProjectData project;
  final Color accent;
  final bool isMobile;
  final VoidCallback onTap;

  const _HorizontalProjectCard({
    required this.index,
    required this.project,
    required this.accent,
    required this.isMobile,
    required this.onTap,
  });

  @override
  State<_HorizontalProjectCard> createState() => _HorizontalProjectCardState();
}

class _HorizontalProjectCardState extends State<_HorizontalProjectCard> {
  bool _hovered = false;

  @override
  Widget build(BuildContext context) {
    final p = widget.project;
    final accent = widget.accent;
    final active = !widget.isMobile && _hovered;

    final card = Transform.translate(
      offset: Offset(0.0, active ? -4.0 : 0.0),
      child: Container(
        padding: const EdgeInsets.all(1.1),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(20),
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: active
                ? [
                    accent.withValues(alpha: 0.72),
                    const Color(0x2494A3B8),
                    accent.withValues(alpha: 0.28),
                  ]
                : [
                    accent.withValues(alpha: 0.26),
                    const Color(0x1E94A3B8),
                    const Color(0x10FFFFFF),
                  ],
          ),
        ),
        child: Container(
          padding: const EdgeInsets.all(14),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(19),
            gradient: LinearGradient(
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
              colors: active
                  ? const [Color(0xEC0B162B), Color(0xE6050A14)]
                  : const [Color(0xDC081122), Color(0xD8040812)],
            ),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Studio-framed dark bezel preview (softens bright white mockups)
              Container(
                padding: const EdgeInsets.all(7),
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(13),
                  color: const Color(0xFF040812),
                  border: Border.all(
                    color: Colors.white.withValues(alpha: 0.08),
                  ),
                ),
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(9),
                  clipBehavior: Clip.hardEdge,
                  child: AspectRatio(
                    aspectRatio: 16 / 10,
                    child: Stack(
                      fit: StackFit.expand,
                      children: [
                        Transform.scale(
                          scale: active ? 1.03 : 1.0,
                          child: Image.asset(
                            p.imageAsset,
                            semanticLabel: '${p.title} mobile app preview',
                            fit: BoxFit.cover,
                            cacheWidth: widget.isMobile ? 460 : 560,
                            filterQuality: widget.isMobile
                                ? FilterQuality.low
                                : FilterQuality.medium,
                          ),
                        ),
                        const DecoratedBox(
                          decoration: BoxDecoration(
                            gradient: LinearGradient(
                              begin: Alignment.topCenter,
                              end: Alignment.bottomCenter,
                              colors: [
                                Color(0x20030712),
                                Colors.transparent,
                                Color(0xA8030712),
                              ],
                              stops: [0.0, 0.45, 1.0],
                            ),
                          ),
                        ),
                        Positioned(
                          left: 8,
                          top: 8,
                          child: Container(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 8,
                              vertical: 3.5,
                            ),
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(6),
                              color: const Color(0xDC040915),
                              border: Border.all(
                                color: accent.withValues(alpha: 0.42),
                              ),
                            ),
                            child: Text(
                              '0${widget.index + 1} · ${p.category}',
                              style: TextStyle(
                                fontSize: 11,
                                fontWeight: FontWeight.w600,
                                color: accent,
                              ),
                            ),
                          ),
                        ),
                        Positioned(
                          right: 8,
                          bottom: 8,
                          child: Container(
                            width: 32,
                            height: 32,
                            decoration: BoxDecoration(
                              shape: BoxShape.circle,
                              color: active
                                  ? accent
                                  : const Color(0xD8040915),
                              border: Border.all(
                                color: active
                                    ? Colors.transparent
                                    : accent.withValues(alpha: 0.45),
                              ),
                            ),
                            child: Icon(
                              Icons.north_east_rounded,
                              size: 15,
                              color: active ? LiquidColors.abyss : accent,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
              const SizedBox(height: 14),
              Text(
                p.title,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: const TextStyle(
                  fontSize: 17,
                  fontWeight: FontWeight.w700,
                  color: Colors.white,
                  letterSpacing: -0.3,
                ),
              ),
              const SizedBox(height: 5),
              Text(
                p.tagline,
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
                style: const TextStyle(
                  fontSize: 12.5,
                  height: 1.5,
                  color: LiquidColors.textMuted,
                ),
              ),
              const SizedBox(height: 14),
              Container(
                height: 1,
                color: Colors.white.withValues(alpha: 0.07),
              ),
              const SizedBox(height: 12),
              Row(
                children: [
                  Expanded(
                    child: Wrap(
                      spacing: 6,
                      runSpacing: 6,
                      children: p.tech.take(3).map((t) {
                        return Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 8.5,
                            vertical: 4,
                          ),
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(6),
                            color: active
                                ? accent.withValues(alpha: 0.10)
                                : Colors.white.withValues(alpha: 0.045),
                            border: Border.all(
                              color: active
                                  ? accent.withValues(alpha: 0.32)
                                  : Colors.white.withValues(alpha: 0.09),
                            ),
                          ),
                          child: Text(
                            t,
                            style: TextStyle(
                              fontSize: 11,
                              color: active
                                  ? Colors.white
                                  : const Color(0xFFCBD5E1),
                            ),
                          ),
                        );
                      }).toList(),
                    ),
                  ),
                  const SizedBox(width: 8),
                  Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Text(
                        'View',
                        style: TextStyle(
                          fontSize: 11.5,
                          fontWeight: FontWeight.w600,
                          color: accent,
                        ),
                      ),
                      const SizedBox(width: 3),
                      Icon(
                        Icons.arrow_forward_rounded,
                        size: 13,
                        color: accent,
                      ),
                    ],
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );

    if (widget.isMobile) {
      return GestureDetector(onTap: widget.onTap, child: card);
    }

    return RepaintBoundary(
      child: MouseRegion(
        cursor: SystemMouseCursors.click,
        onEnter: (_) => setState(() => _hovered = true),
        onExit: (_) => setState(() => _hovered = false),
        child: GestureDetector(onTap: widget.onTap, child: card),
      ),
    );
  }
}
