import 'dart:async';
import 'dart:math' as math;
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

class _HeroSectionState extends State<HeroSection>
    with SingleTickerProviderStateMixin {
  int _roleIndex = 0;
  Timer? _roleTimer;

  @override
  void initState() {
    super.initState();
    _roleTimer = Timer.periodic(const Duration(milliseconds: 3200), (_) {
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
            ? (MediaQuery.sizeOf(context).height).clamp(720.0, 960.0)
            : 0,
      ),
      padding: EdgeInsets.fromLTRB(
        hPad,
        isDesktop ? 132 : 112,
        hPad,
        isDesktop ? 72 : 56,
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
                          distance: 56,
                          initialScale: 0.94,
                          delay: Duration(milliseconds: 140),
                          duration: Duration(milliseconds: 850),
                          curve: Curves.easeOutQuart,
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
                        direction: RevealDirection.right,
                        animateOnMount: true,
                        distance: 44,
                        initialScale: 0.95,
                        delay: Duration(milliseconds: 100),
                        duration: Duration(milliseconds: 800),
                        curve: Curves.easeOutQuart,
                        child: _Floating3DPortraitStage(),
                      ),
                    ),
                    const SizedBox(height: 40),
                    _buildCopyColumn(isMobile),
                  ],
                ),
        ),
      ),
    );
  }

  Widget _buildCopyColumn(bool isMobile) {
    final headlineSize = isMobile ? 38.0 : 62.0;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisSize: MainAxisSize.min,
      children: [
        // Live availability badge
        SmoothScrollReveal(
          direction: RevealDirection.left,
          animateOnMount: true,
          distance: 36,
          delay: const Duration(milliseconds: 60),
          duration: const Duration(milliseconds: 650),
          child: Container(
            padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 7),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(999),
              color: LiquidColors.cyan.withValues(alpha: 0.08),
              border: Border.all(
                color: LiquidColors.cyan.withValues(alpha: 0.30),
              ),
            ),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Container(
                  width: 8,
                  height: 8,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: LiquidColors.emerald,
                    boxShadow: [
                      BoxShadow(
                        color: LiquidColors.emerald.withValues(alpha: 0.7),
                        blurRadius: 10,
                      ),
                    ],
                  ),
                ),
                const SizedBox(width: 10),
                const Flexible(
                  child: Text(
                    PortfolioData.availability,
                    style: TextStyle(
                      fontSize: 12,
                      fontWeight: FontWeight.w500,
                      color: Color(0xFFA5F3FC),
                      letterSpacing: 0.3,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
        const SizedBox(height: 24),

        // Display Headline
        SmoothScrollReveal(
          direction: RevealDirection.left,
          animateOnMount: true,
          distance: 48,
          delay: const Duration(milliseconds: 140),
          duration: const Duration(milliseconds: 750),
          curve: Curves.easeOutQuart,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(
                'Building Fluid',
                style: TextStyle(
                  fontSize: headlineSize,
                  fontWeight: FontWeight.w700,
                  letterSpacing: -1.8,
                  height: 1.06,
                  color: Colors.white,
                ),
              ),
              GradientText(
                'Mobile Experiences',
                style: TextStyle(
                  fontSize: headlineSize,
                  fontWeight: FontWeight.w700,
                  letterSpacing: -1.8,
                  height: 1.08,
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: 20),

        // Name + Animated Role Switcher
        SmoothScrollReveal(
          direction: RevealDirection.left,
          animateOnMount: true,
          distance: 40,
          delay: const Duration(milliseconds: 220),
          duration: const Duration(milliseconds: 700),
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
                  fontSize: 19,
                  color: Colors.white,
                  fontWeight: FontWeight.w700,
                ),
              ),
              AnimatedSwitcher(
                duration: const Duration(milliseconds: 350),
                transitionBuilder: (child, anim) => FadeTransition(
                  opacity: anim,
                  child: SlideTransition(
                    position: Tween<Offset>(
                      begin: const Offset(0, 0.25),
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
                      color: LiquidColors.indigo.withValues(alpha: 0.40),
                    ),
                  ),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      const Icon(
                        Icons.auto_awesome_rounded,
                        size: 14,
                        color: LiquidColors.cyan,
                      ),
                      const SizedBox(width: 6),
                      Text(
                        PortfolioData.roles[_roleIndex],
                        style: const TextStyle(
                          fontSize: 13.5,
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
        const SizedBox(height: 20),

        // Bio pitch
        SmoothScrollReveal(
          direction: RevealDirection.left,
          animateOnMount: true,
          distance: 36,
          delay: const Duration(milliseconds: 300),
          duration: const Duration(milliseconds: 700),
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 590),
            child: Text(
              PortfolioData.heroSummary,
              style: TextStyle(
                fontSize: isMobile ? 14.5 : 16,
                height: 1.7,
                color: LiquidColors.textSecondary,
              ),
            ),
          ),
        ),
        const SizedBox(height: 30),

        // Primary CTAs + Social Icon Buttons
        SmoothScrollReveal(
          direction: RevealDirection.left,
          animateOnMount: true,
          distance: 34,
          delay: const Duration(milliseconds: 380),
          duration: const Duration(milliseconds: 700),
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
                iconBuilder: (color) => BrandIcons.github(size: 19, color: color),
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
        const SizedBox(height: 36),

        // Metrics Strip
        SmoothScrollReveal(
          direction: RevealDirection.bottom,
          animateOnMount: true,
          distance: 28,
          delay: const Duration(milliseconds: 460),
          duration: const Duration(milliseconds: 700),
          child: Wrap(
            spacing: 12,
            runSpacing: 12,
            children: PortfolioData.stats.map((stat) {
              return Container(
                width: isMobile ? 150 : 138,
                padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
                decoration: LiquidColors.glassCard(radius: 18),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      stat.value,
                      style: const TextStyle(
                        fontSize: 22,
                        fontWeight: FontWeight.w700,
                        color: Colors.white,
                        letterSpacing: -0.5,
                      ),
                    ),
                    const SizedBox(height: 2),
                    Text(
                      stat.label.toUpperCase(),
                      style: const TextStyle(
                        fontSize: 10,
                        fontWeight: FontWeight.w600,
                        letterSpacing: 0.9,
                        color: LiquidColors.textMuted,
                      ),
                    ),
                  ],
                ),
              );
            }).toList(),
          ),
        ),
      ],
    );
  }
}

/// Interactive 3D Floating Liquid Portrait Stage showcasing Hammad's grey pent
/// coat + black shirt studio photo with buoyant floating motion, orbital ring,
/// mouse-driven 3D Matrix4 tilt, and Z-depth parallax badges.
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
  ValueListenable<double>? _scrollListenable;

  @override
  void initState() {
    super.initState();
    _floatCtrl = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 7),
    )..repeat();
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    final next = PortfolioScrollScope.maybeOf(context);
    if (next != _scrollListenable) {
      _scrollListenable?.removeListener(_syncAnimationWithScroll);
      _scrollListenable = next;
      _scrollListenable?.addListener(_syncAnimationWithScroll);
      _syncAnimationWithScroll();
    }
  }

  void _syncAnimationWithScroll() {
    final px = _scrollListenable?.value ?? 0.0;
    final shouldRun = px < 950.0;
    if (shouldRun && !_floatCtrl.isAnimating) {
      _floatCtrl.repeat();
    } else if (!shouldRun && _floatCtrl.isAnimating) {
      _floatCtrl.stop(canceled: false);
    }
  }

  @override
  void dispose() {
    _scrollListenable?.removeListener(_syncAnimationWithScroll);
    _floatCtrl.dispose();
    _tiltOffset.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final isMobile = LiquidBreakpoints.isMobile(context);
    final frameWidth = isMobile ? 300.0 : 370.0;
    final frameHeight = frameWidth * 1.12;

    final portraitCard = Container(
      width: frameWidth,
      height: frameHeight,
      padding: const EdgeInsets.all(8),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(32),
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [
            LiquidColors.cyan.withValues(alpha: 0.55),
            LiquidColors.indigo.withValues(alpha: 0.35),
            LiquidColors.violet.withValues(alpha: 0.45),
          ],
        ),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.65),
            blurRadius: 40,
            offset: const Offset(0, 24),
          ),
        ],
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(25),
        child: Stack(
          fit: StackFit.expand,
          children: [
            Image.asset(
              PortfolioData.heroPortrait,
              fit: BoxFit.cover,
              alignment: const Alignment(0, -0.25),
              cacheWidth: 900,
              filterQuality: FilterQuality.medium,
            ),
            // Bottom dark liquid veil
            const DecoratedBox(
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                  colors: [
                    Colors.transparent,
                    Color(0x22030712),
                    Color(0xE8030712),
                  ],
                  stops: [0.55, 0.78, 1.0],
                ),
              ),
            ),
            // Embedded ID footer inside portrait
            Positioned(
              left: 14,
              right: 14,
              bottom: 14,
              child: Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 14,
                  vertical: 10,
                ),
                decoration: LiquidColors.glassCard(
                  radius: 16,
                  highlighted: true,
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
                            ),
                          ),
                          SizedBox(height: 2),
                          Row(
                            children: [
                              Icon(
                                Icons.location_on_rounded,
                                size: 12,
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
                        horizontal: 10,
                        vertical: 5,
                      ),
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(8),
                        color: LiquidColors.cyan.withValues(alpha: 0.16),
                      ),
                      child: const Text(
                        'FLUTTER',
                        style: TextStyle(
                          fontSize: 10.5,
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
    );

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
          width: frameWidth + (isMobile ? 24 : 76),
          height: frameHeight + 48,
          child: AnimatedBuilder(
            animation: Listenable.merge([_floatCtrl, _tiltOffset]),
            child: portraitCard,
            builder: (context, child) {
              final phase = _floatCtrl.value * 2 * math.pi;
              final floatY = math.sin(phase) * 9.0;
              final tilt = _tiltOffset.value;
              final rx = -tilt.dy * 0.14;
              final ry = tilt.dx * 0.14;

              final stageMatrix = Matrix4.identity()
                ..setEntry(3, 2, 0.0010)
                ..setTranslationRaw(0.0, floatY, 0.0)
                ..rotateX(rx)
                ..rotateY(ry);

              return Stack(
                alignment: Alignment.center,
                clipBehavior: Clip.none,
                children: [
                  // Soft liquid cyan-indigo halo
                  Container(
                    width: frameWidth * 0.92,
                    height: frameHeight * 0.88,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(40),
                      boxShadow: [
                        BoxShadow(
                          color: LiquidColors.cyan.withValues(alpha: 0.28),
                          blurRadius: 72,
                          spreadRadius: 6,
                        ),
                        BoxShadow(
                          color: LiquidColors.indigo.withValues(alpha: 0.25),
                          blurRadius: 90,
                          offset: const Offset(20, 24),
                        ),
                      ],
                    ),
                  ),

                  // Rotating holographic orbital ring
                  Transform.rotate(
                    angle: phase * 0.5,
                    child: CustomPaint(
                      size: Size(frameWidth + 32, frameWidth + 32),
                      painter: _OrbitRingPainter(),
                    ),
                  ),

                  // Main 3D Portrait Card (cached static subtree)
                  Transform(
                    alignment: Alignment.center,
                    transform: stageMatrix,
                    child: child,
                  ),

                  // Floating 3D Parallax Badge 1 (Top Left)
                  if (!isMobile)
                    Positioned(
                      left: 0,
                      top: 44 + math.sin(phase + 1.1) * 7.0 + tilt.dy * 12,
                      child: Transform.translate(
                        offset: Offset(tilt.dx * 14, 0),
                        child: const _FloatingGlassChip(
                          icon: Icons.smartphone_rounded,
                          iconColor: LiquidColors.cyan,
                          title: 'Android & iOS',
                          subtitle: 'Single Codebase',
                        ),
                      ),
                    ),

                  // Floating 3D Parallax Badge 2 (Middle Right)
                  if (!isMobile)
                    Positioned(
                      right: 0,
                      top: 128 + math.cos(phase + 0.5) * 8.0 + tilt.dy * 16,
                      child: Transform.translate(
                        offset: Offset(tilt.dx * 18, 0),
                        child: const _FloatingGlassChip(
                          icon: Icons.local_fire_department_rounded,
                          iconColor: Color(0xFFFBBF24),
                          title: 'Firebase + Cloud',
                        ),
                      ),
                    ),

                  // Floating 3D Parallax Badge 3 (Bottom Left)
                  if (!isMobile)
                    Positioned(
                      left: 8,
                      bottom: 108 + math.sin(phase + 2.4) * 6.0 + tilt.dy * 10,
                      child: Transform.translate(
                        offset: Offset(tilt.dx * 12, 0),
                        child: const _FloatingGlassChip(
                          icon: Icons.verified_user_rounded,
                          iconColor: LiquidColors.emerald,
                          title: 'Clean Architecture',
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
      padding: const EdgeInsets.symmetric(horizontal: 13, vertical: 9),
      decoration: LiquidColors.glassCard(radius: 16, highlighted: true),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Container(
            width: 30,
            height: 30,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(9),
              color: iconColor.withValues(alpha: 0.16),
            ),
            child: Icon(icon, size: 16, color: iconColor),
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
                    fontSize: 10,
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
      ..color = LiquidColors.cyan.withValues(alpha: 0.24)
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1.2;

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
        child: AnimatedScale(
          duration: const Duration(milliseconds: 160),
          scale: _hover ? 1.03 : 1.0,
          child: Container(
            padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 14),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(16),
              gradient: LiquidColors.liquidAccentGradient,
              boxShadow: [
                BoxShadow(
                  color: LiquidColors.cyan.withValues(alpha: _hover ? 0.55 : 0.35),
                  blurRadius: _hover ? 28 : 18,
                  offset: const Offset(0, 8),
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
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 180),
          padding: const EdgeInsets.symmetric(horizontal: 22, vertical: 14),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(16),
            color: _hover
                ? LiquidColors.cyan.withValues(alpha: 0.14)
                : Colors.white.withValues(alpha: 0.05),
            border: Border.all(
              color: _hover
                  ? LiquidColors.cyan.withValues(alpha: 0.55)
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
          child: AnimatedContainer(
            duration: const Duration(milliseconds: 180),
            width: 46,
            height: 46,
            alignment: Alignment.center,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(14),
              color: _hover
                  ? LiquidColors.cyan.withValues(alpha: 0.14)
                  : Colors.white.withValues(alpha: 0.05),
              border: Border.all(
                color: _hover
                    ? LiquidColors.cyan.withValues(alpha: 0.55)
                    : Colors.white.withValues(alpha: 0.14),
              ),
            ),
            child: widget.iconBuilder(iconColor),
          ),
        ),
      ),
    );
  }
}
