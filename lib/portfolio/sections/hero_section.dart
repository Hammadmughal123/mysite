import 'dart:async';
import 'dart:math' as math;
import 'dart:ui' show FontFeature;
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:mysite/app/utils/cv/download_cv.dart';
import 'package:url_launcher/url_launcher.dart';
import '../data/portfolio_data.dart';
import '../theme/liquid_theme.dart';
import '../widgets/brand_icons.dart';
import '../widgets/smooth_scroll_reveal.dart';

class HeroSection extends StatefulWidget {
  final VoidCallback onStartProject;

  const HeroSection({super.key, required this.onStartProject});

  @override
  State<HeroSection> createState() => _HeroSectionState();
}

class _HeroSectionState extends State<HeroSection> {
  int _roleIndex = 0;
  Timer? _roleTimer;

  static const List<_StackPill> _coreStacks = [
    _StackPill('Flutter', LiquidColors.cyan),
    _StackPill('Swift · iOS', Color(0xFFFB923C)),
    _StackPill('Kotlin', Color(0xFFA78BFA)),
    _StackPill('Java · Android', Color(0xFF38BDF8)),
    _StackPill('Firebase', LiquidColors.emerald),
  ];

  @override
  void initState() {
    super.initState();
    _roleTimer = Timer.periodic(const Duration(milliseconds: 3000), (_) {
      if (mounted) {
        setState(() {
          _roleIndex = (_roleIndex + 1) % PortfolioData.roles.length;
        });
      }
    });
  }

  @override
  void dispose() {
    _roleTimer?.cancel();
    super.dispose();
  }

  Future<void> _openUrl(String url) async {
    final uri = Uri.parse(url);
    await launchUrl(uri, mode: LaunchMode.externalApplication);
  }

  @override
  Widget build(BuildContext context) {
    final isDesktop = LiquidBreakpoints.isDesktop(context);
    final isMobile = LiquidBreakpoints.isMobile(context);
    final hPad = LiquidBreakpoints.horizontalPadding(context);

    return Container(
      width: double.infinity,
      constraints: BoxConstraints(
        minHeight: isDesktop
            ? (MediaQuery.sizeOf(context).height).clamp(720.0, 940.0)
            : 0,
      ),
      padding: EdgeInsets.fromLTRB(
        hPad,
        isDesktop ? 124 : 104,
        hPad,
        isDesktop ? 68 : 48,
      ),
      child: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 1180),
          child: isDesktop
              ? Row(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    Expanded(flex: 7, child: _buildCopyColumn(isMobile)),
                    const SizedBox(width: 44),
                    const Expanded(
                      flex: 5,
                      child: Center(
                        child: SmoothScrollReveal(
                          direction: RevealDirection.right,
                          animateOnMount: true,
                          animateOnMobile: true,
                          distance: 34,
                          delay: Duration(milliseconds: 100),
                          duration: Duration(milliseconds: 520),
                          child: _Floating3DPortraitStage(),
                        ),
                      ),
                    ),
                  ],
                )
              : Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Center(
                      child: SmoothScrollReveal(
                        direction: RevealDirection.bottom,
                        animateOnMount: true,
                        animateOnMobile: true,
                        distance: 26,
                        duration: Duration(milliseconds: 500),
                        child: _Floating3DPortraitStage(),
                      ),
                    ),
                    const SizedBox(height: 36),
                    _buildCopyColumn(isMobile),
                  ],
                ),
        ),
      ),
    );
  }

  Widget _buildCopyColumn(bool isMobile) {
    final headlineSize = isMobile ? 36.0 : 60.0;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisSize: MainAxisSize.min,
      children: [
        // Live availability telemetry pill
        SmoothScrollReveal(
          direction: RevealDirection.left,
          animateOnMount: true,
          distance: 26,
          delay: const Duration(milliseconds: 40),
          duration: const Duration(milliseconds: 460),
          child: Container(
            padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 7),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(999),
              color: const Color(0xCC061020),
              border: Border.all(
                color: LiquidColors.cyan.withValues(alpha: 0.32),
              ),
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
                const Flexible(
                  child: Text(
                    PortfolioData.availability,
                    style: TextStyle(
                      fontSize: 12,
                      fontWeight: FontWeight.w500,
                      color: Color(0xFFCFFAFE),
                      letterSpacing: 0.25,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
        const SizedBox(height: 22),

        // Monumental Display Headline
        SmoothScrollReveal(
          direction: RevealDirection.left,
          animateOnMount: true,
          distance: 32,
          delay: const Duration(milliseconds: 90),
          duration: const Duration(milliseconds: 500),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(
                'Building Fluid',
                style: TextStyle(
                  fontSize: headlineSize,
                  fontWeight: FontWeight.w700,
                  letterSpacing: -1.9,
                  height: 1.05,
                  color: Colors.white,
                ),
              ),
              GradientText(
                'Mobile Experiences',
                style: TextStyle(
                  fontSize: headlineSize,
                  fontWeight: FontWeight.w700,
                  letterSpacing: -1.9,
                  height: 1.07,
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: 18),

        // Name + Animated Native & Cross-Platform Role Switcher
        SmoothScrollReveal(
          direction: RevealDirection.left,
          animateOnMount: true,
          distance: 28,
          delay: const Duration(milliseconds: 140),
          duration: const Duration(milliseconds: 500),
          child: Wrap(
            crossAxisAlignment: WrapCrossAlignment.center,
            spacing: 10,
            runSpacing: 10,
            children: [
              const Text(
                "I'm",
                style: TextStyle(
                  fontSize: 18,
                  color: LiquidColors.textMuted,
                  fontWeight: FontWeight.w400,
                ),
              ),
              const Text(
                PortfolioData.name,
                style: TextStyle(
                  fontSize: 19.5,
                  color: Colors.white,
                  fontWeight: FontWeight.w700,
                  letterSpacing: -0.3,
                ),
              ),
              AnimatedSwitcher(
                duration: const Duration(milliseconds: 300),
                transitionBuilder: (child, anim) => FadeTransition(
                  opacity: anim,
                  child: SlideTransition(
                    position: Tween<Offset>(
                      begin: const Offset(0, 0.22),
                      end: Offset.zero,
                    ).animate(anim),
                    child: child,
                  ),
                ),
                child: Container(
                  key: ValueKey<int>(_roleIndex),
                  padding:
                      const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(10),
                    color: LiquidColors.indigo.withValues(alpha: 0.16),
                    border: Border.all(
                      color: LiquidColors.indigo.withValues(alpha: 0.42),
                    ),
                  ),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      const Icon(
                        Icons.auto_awesome_rounded,
                        size: 13.5,
                        color: LiquidColors.cyan,
                      ),
                      const SizedBox(width: 6),
                      Text(
                        PortfolioData.roles[_roleIndex],
                        style: const TextStyle(
                          fontSize: 13,
                          fontWeight: FontWeight.w600,
                          color: LiquidColors.cyan,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: 16),

        // Core Native & Cross-Platform Stack Strip (Flutter · Swift · Kotlin · Java · Firebase)
        SmoothScrollReveal(
          direction: RevealDirection.left,
          animateOnMount: true,
          distance: 24,
          delay: const Duration(milliseconds: 175),
          duration: const Duration(milliseconds: 480),
          child: Wrap(
            spacing: 8,
            runSpacing: 8,
            children: _coreStacks.map((stack) {
              return Container(
                padding:
                    const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(8),
                  color: const Color(0xC2071020),
                  border: Border.all(
                    color: stack.color.withValues(alpha: 0.28),
                  ),
                ),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Container(
                      width: 6,
                      height: 6,
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        color: stack.color,
                      ),
                    ),
                    const SizedBox(width: 6),
                    Text(
                      stack.label,
                      style: const TextStyle(
                        fontSize: 11.5,
                        fontWeight: FontWeight.w600,
                        color: Color(0xFFE2E8F0),
                        letterSpacing: 0.1,
                      ),
                    ),
                  ],
                ),
              );
            }).toList(),
          ),
        ),
        const SizedBox(height: 18),

        // Bio pitch
        SmoothScrollReveal(
          direction: RevealDirection.left,
          animateOnMount: true,
          distance: 24,
          delay: const Duration(milliseconds: 210),
          duration: const Duration(milliseconds: 480),
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 590),
            child: Text(
              PortfolioData.heroSummary,
              style: TextStyle(
                fontSize: isMobile ? 14 : 15.5,
                height: 1.68,
                color: LiquidColors.textSecondary,
              ),
            ),
          ),
        ),
        const SizedBox(height: 28),

        // Primary CTAs + Social Icon Buttons
        SmoothScrollReveal(
          direction: RevealDirection.left,
          animateOnMount: true,
          distance: 24,
          delay: const Duration(milliseconds: 245),
          duration: const Duration(milliseconds: 480),
          child: Wrap(
            spacing: 12,
            runSpacing: 12,
            crossAxisAlignment: WrapCrossAlignment.center,
            children: [
              _HeroPrimaryButton(
                label: 'Start a Project',
                icon: Icons.arrow_forward_rounded,
                onTap: widget.onStartProject,
              ),
              _HeroSecondaryButton(
                label: 'Download CV',
                icon: Icons.download_rounded,
                onTap: () => downloadCV(),
              ),
              _HeroBrandIconButton(
                tooltip: 'GitHub',
                iconBuilder: (color) =>
                    BrandIcons.github(size: 19, color: color),
                onTap: () => _openUrl(PortfolioData.githubUrl),
              ),
              _HeroBrandIconButton(
                tooltip: 'LinkedIn',
                iconBuilder: (color) =>
                    BrandIcons.linkedin(size: 18, color: color),
                onTap: () => _openUrl(PortfolioData.linkedinUrl),
              ),
            ],
          ),
        ),
        const SizedBox(height: 32),

        // Unified Equal-Height Dribbble / Linear Hairline Telemetry Strip
        SmoothScrollReveal(
          direction: RevealDirection.bottom,
          animateOnMount: true,
          distance: 22,
          delay: const Duration(milliseconds: 280),
          duration: const Duration(milliseconds: 480),
          child: _UnifiedMetricsBar(isMobile: isMobile),
        ),
      ],
    );
  }
}

class _StackPill {
  final String label;
  final Color color;
  const _StackPill(this.label, this.color);
}

/// Precision equal-height hairline Bento metrics bar (eliminates uneven multi-line
/// box heights and gives the hero a sharp Vercel / Linear finish).
class _UnifiedMetricsBar extends StatelessWidget {
  final bool isMobile;

  const _UnifiedMetricsBar({required this.isMobile});

  static const List<Color> _accents = [
    LiquidColors.cyan,
    Color(0xFF818CF8),
    Color(0xFFFB923C),
    LiquidColors.emerald,
  ];

  @override
  Widget build(BuildContext context) {
    final stats = PortfolioData.stats;

    return ConstrainedBox(
      constraints: const BoxConstraints(maxWidth: 580),
      child: Container(
        padding: const EdgeInsets.all(1.0),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(18),
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [
              LiquidColors.cyan.withValues(alpha: 0.34),
              const Color(0x2294A3B8),
              LiquidColors.indigo.withValues(alpha: 0.24),
            ],
          ),
        ),
        child: Container(
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(17),
            gradient: const LinearGradient(
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
              colors: [
                Color(0xDC081224),
                Color(0xD8050A14),
              ],
            ),
          ),
          child: isMobile
              ? Column(
                  children: [
                    Row(
                      children: [
                        Expanded(
                          child: _buildStatCell(stats[0], _accents[0]),
                        ),
                        Container(
                          width: 1,
                          height: 44,
                          color: Colors.white.withValues(alpha: 0.08),
                        ),
                        Expanded(
                          child: _buildStatCell(stats[1], _accents[1]),
                        ),
                      ],
                    ),
                    Container(
                      height: 1,
                      color: Colors.white.withValues(alpha: 0.08),
                    ),
                    Row(
                      children: [
                        Expanded(
                          child: _buildStatCell(stats[2], _accents[2]),
                        ),
                        Container(
                          width: 1,
                          height: 44,
                          color: Colors.white.withValues(alpha: 0.08),
                        ),
                        Expanded(
                          child: _buildStatCell(stats[3], _accents[3]),
                        ),
                      ],
                    ),
                  ],
                )
              : Row(
                  children: List.generate(stats.length, (i) {
                    return Expanded(
                      child: Row(
                        children: [
                          if (i > 0)
                            Container(
                              width: 1,
                              height: 36,
                              color: Colors.white.withValues(alpha: 0.09),
                            ),
                          Expanded(
                            child: _buildStatCell(stats[i], _accents[i]),
                          ),
                        ],
                      ),
                    );
                  }),
                ),
        ),
      ),
    );
  }

  Widget _buildStatCell(StatMetric stat, Color accent) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 15),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisSize: MainAxisSize.min,
        children: [
          Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(
                stat.value,
                style: const TextStyle(
                  fontSize: 22,
                  fontWeight: FontWeight.w700,
                  color: Colors.white,
                  letterSpacing: -0.6,
                  fontFeatures: [FontFeature.tabularFigures()],
                ),
              ),
              const SizedBox(width: 5),
              Container(
                width: 5,
                height: 5,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: accent,
                ),
              ),
            ],
          ),
          const SizedBox(height: 2),
          Text(
            stat.label.toUpperCase(),
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: const TextStyle(
              fontSize: 9.8,
              fontWeight: FontWeight.w600,
              letterSpacing: 0.9,
              color: LiquidColors.textMuted,
            ),
          ),
        ],
      ),
    );
  }
}

/// Luxury 1.5px luminous glass bezel 3D Floating Portrait Stage with clean
/// non-overlapping Native + Cross-Platform parallax chips. Runs smoothly on
/// desktop (pauses off-screen) and stays 0%-CPU static on mobile after load.
class _Floating3DPortraitStage extends StatefulWidget {
  const _Floating3DPortraitStage();

  @override
  State<_Floating3DPortraitStage> createState() =>
      _Floating3DPortraitStageState();
}

class _Floating3DPortraitStageState extends State<_Floating3DPortraitStage>
    with SingleTickerProviderStateMixin {
  late final AnimationController _floatCtrl;
  final ValueNotifier<Offset> _tiltOffset = ValueNotifier<Offset>(Offset.zero);
  ValueListenable<int>? _visTickListenable;
  ValueListenable<double>? _scrollPixelsListenable;

  @override
  void initState() {
    super.initState();
    _floatCtrl = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 7),
    );
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    _scrollPixelsListenable = PortfolioScrollScope.maybeOf(context);
    final next = PortfolioScrollScope.visibilityTickOf(context);
    if (next != _visTickListenable) {
      _visTickListenable?.removeListener(_syncAnimationWithScroll);
      _visTickListenable = next;
      _visTickListenable?.addListener(_syncAnimationWithScroll);
    }
    _syncAnimationWithScroll();
  }

  void _syncAnimationWithScroll() {
    if (!mounted) return;
    // Mobile: keep portrait clean & crisp with zero continuous background ticker
    if (LiquidBreakpoints.isMobile(context)) {
      if (_floatCtrl.isAnimating) {
        _floatCtrl.stop(canceled: false);
      }
      return;
    }
    final px = _scrollPixelsListenable?.value ?? 0.0;
    final shouldRun = px < 950.0;
    if (shouldRun && !_floatCtrl.isAnimating) {
      _floatCtrl.repeat();
    } else if (!shouldRun && _floatCtrl.isAnimating) {
      _floatCtrl.stop(canceled: false);
    }
  }

  @override
  void dispose() {
    _visTickListenable?.removeListener(_syncAnimationWithScroll);
    _floatCtrl.dispose();
    _tiltOffset.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final isMobile = LiquidBreakpoints.isMobile(context);
    final frameWidth = isMobile ? 296.0 : 356.0;
    final frameHeight = frameWidth * 1.14;

    // Sleek 1.5px luminous gradient rim + recessed 6px dark obsidian mat
    final portraitCard = Container(
      width: frameWidth,
      height: frameHeight,
      padding: const EdgeInsets.all(1.5),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(30),
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [
            LiquidColors.cyan.withValues(alpha: 0.72),
            LiquidColors.indigo.withValues(alpha: 0.40),
            const Color(0x22FFFFFF),
            LiquidColors.violet.withValues(alpha: 0.48),
          ],
          stops: const [0.0, 0.35, 0.68, 1.0],
        ),
        boxShadow: const [
          BoxShadow(
            color: Color(0x88000000),
            blurRadius: 18,
            offset: Offset(0, 12),
          ),
        ],
      ),
      child: Container(
        padding: const EdgeInsets.all(6),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(28.5),
          color: const Color(0xE8060D1C),
        ),
        child: ClipRRect(
          borderRadius: BorderRadius.circular(23),
          clipBehavior: Clip.hardEdge,
          child: Stack(
            fit: StackFit.expand,
            children: [
              Image.asset(
                PortfolioData.heroPortrait,
                fit: BoxFit.cover,
                alignment: const Alignment(0, -0.22),
                cacheWidth: isMobile ? 540 : 720,
                filterQuality: isMobile ? FilterQuality.low : FilterQuality.medium,
              ),
              // Subtle top + bottom midnight grading so studio background melts into space theme
              const DecoratedBox(
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    begin: Alignment.topCenter,
                    end: Alignment.bottomCenter,
                    colors: [
                      Color(0x52030712),
                      Colors.transparent,
                      Color(0x28030712),
                      Color(0xF0030712),
                    ],
                    stops: [0.0, 0.22, 0.60, 1.0],
                  ),
                ),
              ),
              // Embedded sleek ID footer inside portrait
              Positioned(
                left: 12,
                right: 12,
                bottom: 12,
                child: Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 14,
                    vertical: 10,
                  ),
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(15),
                    color: const Color(0xDC060E1F),
                    border: Border.all(
                      color: LiquidColors.cyan.withValues(alpha: 0.34),
                    ),
                  ),
                  child: Row(
                    children: [
                      const Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Text(
                              PortfolioData.name,
                              style: TextStyle(
                                fontSize: 13.5,
                                fontWeight: FontWeight.w700,
                                color: Colors.white,
                                letterSpacing: -0.2,
                              ),
                            ),
                            SizedBox(height: 2),
                            Row(
                              children: [
                                Icon(
                                  Icons.location_on_rounded,
                                  size: 11.5,
                                  color: LiquidColors.cyan,
                                ),
                                SizedBox(width: 4),
                                Text(
                                  PortfolioData.location,
                                  style: TextStyle(
                                    fontSize: 11,
                                    color: LiquidColors.cyan,
                                  ),
                                ),
                              ],
                            ),
                          ],
                        ),
                      ),
                      Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 9,
                          vertical: 5,
                        ),
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(8),
                          color: LiquidColors.cyan.withValues(alpha: 0.14),
                          border: Border.all(
                            color: LiquidColors.cyan.withValues(alpha: 0.32),
                          ),
                        ),
                        child: const Text(
                          'MOBILE DEV',
                          style: TextStyle(
                            fontSize: 9.5,
                            fontWeight: FontWeight.w700,
                            letterSpacing: 1.0,
                            color: LiquidColors.cyan,
                          ),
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

    // Mobile: return crisp static portrait with soft ambient radial glow (0 tickers!)
    if (isMobile) {
      return Stack(
        alignment: Alignment.center,
        children: [
          Positioned.fill(
            child: IgnorePointer(
              child: DecoratedBox(
                decoration: BoxDecoration(
                  gradient: RadialGradient(
                    radius: 0.65,
                    colors: [
                      LiquidColors.cyan.withValues(alpha: 0.18),
                      LiquidColors.indigo.withValues(alpha: 0.10),
                      Colors.transparent,
                    ],
                  ),
                ),
              ),
            ),
          ),
          portraitCard,
        ],
      );
    }

    // Desktop: interactive 3D tilt + floating motion + non-overlapping outer glass chips
    return RepaintBoundary(
      child: MouseRegion(
        onHover: (e) {
          final box = context.findRenderObject() as RenderBox?;
          if (box == null || box.size.isEmpty) return;
          final nx = ((e.localPosition.dx / box.size.width) - 0.5) * 2.0;
          final ny = ((e.localPosition.dy / box.size.height) - 0.5) * 2.0;
          _tiltOffset.value = Offset(nx.clamp(-1.0, 1.0), ny.clamp(-1.0, 1.0));
        },
        onExit: (_) => _tiltOffset.value = Offset.zero,
        child: SizedBox(
          width: frameWidth + 104,
          height: frameHeight + 48,
          child: AnimatedBuilder(
            animation: Listenable.merge([_floatCtrl, _tiltOffset]),
            child: portraitCard,
            builder: (context, child) {
              final phase = _floatCtrl.value * 2 * math.pi;
              final floatY = math.sin(phase) * 7.5;
              final tilt = _tiltOffset.value;
              final rx = -tilt.dy * 0.11;
              final ry = tilt.dx * 0.11;

              final stageMatrix = Matrix4.identity()
                ..setEntry(3, 2, 0.0010)
                ..setTranslationRaw(0.0, floatY, 0.0)
                ..rotateX(rx)
                ..rotateY(ry);

              return Stack(
                alignment: Alignment.center,
                clipBehavior: Clip.none,
                children: [
                  // GPU-free radial ambient halo
                  Positioned.fill(
                    child: IgnorePointer(
                      child: DecoratedBox(
                        decoration: BoxDecoration(
                          gradient: RadialGradient(
                            center: const Alignment(0.0, 0.04),
                            radius: 0.60,
                            colors: [
                              LiquidColors.cyan.withValues(alpha: 0.20),
                              LiquidColors.indigo.withValues(alpha: 0.12),
                              Colors.transparent,
                            ],
                            stops: const [0.0, 0.52, 1.0],
                          ),
                        ),
                      ),
                    ),
                  ),

                  // Rotating holographic orbital ring (cached in RepaintBoundary)
                  Transform.rotate(
                    angle: phase * 0.45,
                    child: RepaintBoundary(
                      child: CustomPaint(
                        size: Size(frameWidth + 36, frameWidth + 36),
                        painter: _OrbitRingPainter(),
                      ),
                    ),
                  ),

                  // Main 3D Portrait Card (cached static subtree)
                  Transform(
                    alignment: Alignment.center,
                    transform: stageMatrix,
                    child: child,
                  ),

                  // Outer Top-Left Chip: Flutter Cross-Platform (clear of face!)
                  Positioned(
                    left: 0,
                    top: 26 + math.sin(phase + 1.0) * 6.0 + tilt.dy * 10,
                    child: Transform.translate(
                      offset: Offset(tilt.dx * 12, 0),
                      child: const _FloatingGlassChip(
                        icon: Icons.bolt_rounded,
                        iconColor: LiquidColors.cyan,
                        title: 'Flutter & Dart',
                        subtitle: 'Cross-Platform',
                      ),
                    ),
                  ),

                  // Outer Upper-Right Chip: Native iOS Swift (clear of shoulders!)
                  Positioned(
                    right: 0,
                    top: 102 + math.cos(phase + 0.4) * 6.5 + tilt.dy * 12,
                    child: Transform.translate(
                      offset: Offset(tilt.dx * 14, 0),
                      child: const _FloatingGlassChip(
                        icon: Icons.phone_iphone_rounded,
                        iconColor: Color(0xFFFB923C),
                        title: 'Native iOS',
                        subtitle: 'Swift · SwiftUI',
                      ),
                    ),
                  ),

                  // Outer Lower-Left Chip: Native Android Kotlin & Java (clear of ID bar!)
                  Positioned(
                    left: 0,
                    bottom: 112 + math.sin(phase + 2.3) * 5.5 + tilt.dy * 9,
                    child: Transform.translate(
                      offset: Offset(tilt.dx * 11, 0),
                      child: const _FloatingGlassChip(
                        icon: Icons.android_rounded,
                        iconColor: Color(0xFFA78BFA),
                        title: 'Native Android',
                        subtitle: 'Kotlin · Java',
                      ),
                    ),
                  ),
                ],
              );
            },
          ),
        ),
      ),
    );
  }
}

class _FloatingGlassChip extends StatelessWidget {
  final IconData icon;
  final Color iconColor;
  final String title;
  final String? subtitle;

  const _FloatingGlassChip({
    required this.icon,
    required this.iconColor,
    required this.title,
    this.subtitle,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(14),
        color: const Color(0xE6071122),
        border: Border.all(
          color: iconColor.withValues(alpha: 0.40),
          width: 1.0,
        ),
        boxShadow: const [
          BoxShadow(
            color: Color(0x66000000),
            blurRadius: 12,
            offset: Offset(0, 6),
          ),
        ],
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Container(
            width: 28,
            height: 28,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(8),
              color: iconColor.withValues(alpha: 0.16),
              border: Border.all(
                color: iconColor.withValues(alpha: 0.30),
              ),
            ),
            child: Icon(icon, size: 15, color: iconColor),
          ),
          const SizedBox(width: 9),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(
                title,
                style: const TextStyle(
                  fontSize: 11.5,
                  fontWeight: FontWeight.w700,
                  color: Colors.white,
                ),
              ),
              if (subtitle != null)
                Text(
                  subtitle!,
                  style: const TextStyle(
                    fontSize: 9.8,
                    color: LiquidColors.textMuted,
                  ),
                ),
            ],
          ),
        ],
      ),
    );
  }
}

class _OrbitRingPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final center = Offset(size.width / 2, size.height / 2);
    final radius = size.shortestSide / 2;
    final paint = Paint()
      ..color = LiquidColors.cyan.withValues(alpha: 0.22)
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1.1;

    const dashCount = 36;
    const sweep = (2 * math.pi) / dashCount;
    for (int i = 0; i < dashCount; i++) {
      canvas.drawArc(
        Rect.fromCircle(center: center, radius: radius),
        i * sweep,
        sweep * 0.45,
        false,
        paint,
      );
    }
  }

  @override
  bool shouldRepaint(covariant _OrbitRingPainter oldDelegate) => false;
}

class _HeroPrimaryButton extends StatefulWidget {
  final String label;
  final IconData icon;
  final VoidCallback onTap;

  const _HeroPrimaryButton({
    required this.label,
    required this.icon,
    required this.onTap,
  });

  @override
  State<_HeroPrimaryButton> createState() => _HeroPrimaryButtonState();
}

class _HeroPrimaryButtonState extends State<_HeroPrimaryButton> {
  bool _hover = false;

  @override
  Widget build(BuildContext context) {
    return MouseRegion(
      cursor: SystemMouseCursors.click,
      onEnter: (_) => setState(() => _hover = true),
      onExit: (_) => setState(() => _hover = false),
      child: GestureDetector(
        onTap: widget.onTap,
        child: Transform.translate(
          offset: Offset(0, _hover ? -2.0 : 0.0),
          child: Container(
            padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 14),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(14),
              gradient: LiquidColors.liquidAccentGradient,
              boxShadow: [
                BoxShadow(
                  color: LiquidColors.cyan.withValues(alpha: _hover ? 0.45 : 0.26),
                  blurRadius: _hover ? 20 : 14,
                  offset: const Offset(0, 6),
                ),
              ],
            ),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(
                  widget.label,
                  style: const TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.w700,
                    color: LiquidColors.abyss,
                  ),
                ),
                const SizedBox(width: 8),
                Icon(widget.icon, size: 17, color: LiquidColors.abyss),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _HeroSecondaryButton extends StatefulWidget {
  final String label;
  final IconData icon;
  final VoidCallback onTap;

  const _HeroSecondaryButton({
    required this.label,
    required this.icon,
    required this.onTap,
  });

  @override
  State<_HeroSecondaryButton> createState() => _HeroSecondaryButtonState();
}

class _HeroSecondaryButtonState extends State<_HeroSecondaryButton> {
  bool _hover = false;

  @override
  Widget build(BuildContext context) {
    return MouseRegion(
      cursor: SystemMouseCursors.click,
      onEnter: (_) => setState(() => _hover = true),
      onExit: (_) => setState(() => _hover = false),
      child: GestureDetector(
        onTap: widget.onTap,
        child: Transform.translate(
          offset: Offset(0, _hover ? -2.0 : 0.0),
          child: Container(
            padding: const EdgeInsets.symmetric(horizontal: 22, vertical: 14),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(14),
              color: _hover
                  ? LiquidColors.cyan.withValues(alpha: 0.14)
                  : const Color(0xB8071020),
              border: Border.all(
                color: _hover
                    ? LiquidColors.cyan.withValues(alpha: 0.58)
                    : Colors.white.withValues(alpha: 0.18),
              ),
            ),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Icon(widget.icon, size: 17, color: LiquidColors.cyan),
                const SizedBox(width: 8),
                Text(
                  widget.label,
                  style: const TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.w600,
                    color: Colors.white,
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _HeroBrandIconButton extends StatefulWidget {
  final String tooltip;
  final Widget Function(Color color) iconBuilder;
  final VoidCallback onTap;

  const _HeroBrandIconButton({
    required this.tooltip,
    required this.iconBuilder,
    required this.onTap,
  });

  @override
  State<_HeroBrandIconButton> createState() => _HeroBrandIconButtonState();
}

class _HeroBrandIconButtonState extends State<_HeroBrandIconButton> {
  bool _hover = false;

  @override
  Widget build(BuildContext context) {
    final iconColor = _hover ? LiquidColors.cyan : LiquidColors.textSecondary;
    return Tooltip(
      message: widget.tooltip,
      child: MouseRegion(
        cursor: SystemMouseCursors.click,
        onEnter: (_) => setState(() => _hover = true),
        onExit: (_) => setState(() => _hover = false),
        child: GestureDetector(
          onTap: widget.onTap,
          child: Transform.translate(
            offset: Offset(0, _hover ? -2.0 : 0.0),
            child: Container(
              width: 46,
              height: 46,
              alignment: Alignment.center,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(14),
                color: _hover
                    ? LiquidColors.cyan.withValues(alpha: 0.14)
                    : const Color(0xB8071020),
                border: Border.all(
                  color: _hover
                      ? LiquidColors.cyan.withValues(alpha: 0.55)
                      : Colors.white.withValues(alpha: 0.15),
                ),
              ),
              child: widget.iconBuilder(iconColor),
            ),
          ),
        ),
      ),
    );
  }
}
