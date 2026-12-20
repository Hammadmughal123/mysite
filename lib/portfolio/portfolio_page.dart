import 'dart:async';
import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';
import 'data/portfolio_data.dart';
import 'sections/about_section.dart';
import 'sections/contact_section.dart';
import 'sections/experience_section.dart';
import 'sections/expertise_section.dart';
import 'sections/hero_section.dart';
import 'sections/projects_section.dart';
import 'sections/services_section.dart';
import 'theme/liquid_theme.dart';
import 'widgets/liquid_navbar.dart';
import 'widgets/liquid_water_background.dart';
import 'widgets/smooth_scroll_reveal.dart';

/// Buoyant fluid scroll physics with gentle hydrodynamic glide.
class _WaterScrollPhysics extends BouncingScrollPhysics {
  const _WaterScrollPhysics({super.parent});

  @override
  _WaterScrollPhysics applyTo(ScrollPhysics? ancestor) {
    return _WaterScrollPhysics(parent: buildParent(ancestor));
  }

  @override
  double get dragStartDistanceMotionThreshold => 3.5;

  @override
  SpringDescription get spring => const SpringDescription(
        mass: 1.15,
        stiffness: 92.0,
        damping: 17.0,
      );
}

class PortfolioPage extends StatefulWidget {
  const PortfolioPage({super.key});

  @override
  State<PortfolioPage> createState() => _PortfolioPageState();
}

class _PortfolioPageState extends State<PortfolioPage> {
  final GlobalKey<ScaffoldState> _scaffoldKey = GlobalKey<ScaffoldState>();
  final ScrollController _scrollController = ScrollController();

  final ValueNotifier<Offset> _pointerNorm =
      ValueNotifier<Offset>(const Offset(0.52, 0.45));
  final ValueNotifier<double> _scrollNorm = ValueNotifier<double>(0.0);
  final ValueNotifier<double> _scrollPixels = ValueNotifier<double>(0.0);
  final ValueNotifier<double> _scrollVelocity = ValueNotifier<double>(0.0);
  final ValueNotifier<Offset> _rippleOrigin =
      ValueNotifier<Offset>(const Offset(0.5, 0.5));
  final ValueNotifier<int> _rippleTriggerCount = ValueNotifier<int>(0);
  final ValueNotifier<int> _activeNav = ValueNotifier<int>(0);
  final ValueNotifier<bool> _isScrolled = ValueNotifier<bool>(false);

  double _lastScrollPx = 0.0;
  DateTime _lastScrollTime = DateTime.now();
  DateTime _lastNavCheck = DateTime.fromMillisecondsSinceEpoch(0);
  Timer? _scrollIdleTimer;

  late final List<GlobalKey> _sectionKeys = List.generate(
    kPortfolioNavItems.length,
    (_) => GlobalKey(),
  );

  @override
  void initState() {
    super.initState();
    _scrollController.addListener(_onScroll);
  }

  @override
  void dispose() {
    _scrollIdleTimer?.cancel();
    _scrollController.removeListener(_onScroll);
    _scrollController.dispose();
    _pointerNorm.dispose();
    _scrollNorm.dispose();
    _scrollPixels.dispose();
    _scrollVelocity.dispose();
    _rippleOrigin.dispose();
    _rippleTriggerCount.dispose();
    _activeNav.dispose();
    _isScrolled.dispose();
    super.dispose();
  }

  void _onScroll() {
    if (!_scrollController.hasClients) return;
    final pos = _scrollController.position;
    final pixels = pos.pixels;
    final maxExtent = pos.maxScrollExtent <= 0 ? 1.0 : pos.maxScrollExtent;

    final now = DateTime.now();
    final dtSec =
        (now.difference(_lastScrollTime).inMicroseconds / 1000000.0).clamp(0.008, 0.25);
    final rawVel = ((pixels - _lastScrollPx) / dtSec) / 1600.0;
    _lastScrollPx = pixels;
    _lastScrollTime = now;

    _scrollPixels.value = pixels;
    _scrollNorm.value = (pixels / maxExtent).clamp(0.0, 1.0);
    _scrollVelocity.value = rawVel.clamp(-1.2, 1.2);
    _isScrolled.value = pixels > 36;

    // Reset raw velocity cleanly when scrolling pauses so water wake glides to rest
    _scrollIdleTimer?.cancel();
    _scrollIdleTimer = Timer(const Duration(milliseconds: 90), () {
      if (mounted) {
        _scrollVelocity.value = 0.0;
        _updateActiveNav();
      }
    });

    // Throttled active-section detection (~80ms) for zero scroll jank on mobile & web
    if (now.difference(_lastNavCheck).inMilliseconds >= 80) {
      _lastNavCheck = now;
      _updateActiveNav();
    }
  }

  void _updateActiveNav() {
    if (!_scrollController.hasClients) return;
    if (_scrollController.position.pixels <= 80) {
      if (_activeNav.value != 0) _activeNav.value = 0;
      return;
    }
    int current = 0;
    for (int i = 0; i < _sectionKeys.length; i++) {
      final ctx = _sectionKeys[i].currentContext;
      if (ctx == null) continue;
      final box = ctx.findRenderObject() as RenderBox?;
      if (box == null || !box.attached) continue;
      final dy = box.localToGlobal(Offset.zero).dy;
      if (dy <= 160) {
        current = i;
      }
    }
    if (_activeNav.value != current) {
      _activeNav.value = current;
    }
  }

  void _triggerWaterRipple(Offset globalPosition, Size viewportSize) {
    if (viewportSize.width <= 0 || viewportSize.height <= 0) return;
    _rippleOrigin.value = Offset(
      (globalPosition.dx / viewportSize.width).clamp(0.0, 1.0),
      (globalPosition.dy / viewportSize.height).clamp(0.0, 1.0),
    );
    _rippleTriggerCount.value = _rippleTriggerCount.value + 1;
  }

  void _scrollToSection(int index) {
    _activeNav.value = index;
    if (index == 0) {
      _scrollController.animateTo(
        0,
        duration: const Duration(milliseconds: 780),
        curve: Curves.easeOutCubic,
      );
      return;
    }
    final ctx = _sectionKeys[index].currentContext;
    if (ctx != null && _scrollController.hasClients) {
      final box = ctx.findRenderObject() as RenderBox?;
      if (box != null && box.attached) {
        final dy = box.localToGlobal(Offset.zero).dy;
        final target = (_scrollController.offset + dy - 88.0)
            .clamp(0.0, _scrollController.position.maxScrollExtent);
        _scrollController.animateTo(
          target,
          duration: const Duration(milliseconds: 780),
          curve: Curves.easeOutCubic,
        );
        return;
      }
      Scrollable.ensureVisible(
        ctx,
        duration: const Duration(milliseconds: 780),
        curve: Curves.easeOutCubic,
        alignment: 0.12,
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final viewportSize = MediaQuery.sizeOf(context);
    return Scaffold(
      key: _scaffoldKey,
      backgroundColor: LiquidColors.abyss,
      endDrawer: ValueListenableBuilder<int>(
        valueListenable: _activeNav,
        builder: (context, active, _) => LiquidMobileDrawer(
          activeIndex: active,
          onSelect: _scrollToSection,
        ),
      ),
      body: Listener(
        behavior: HitTestBehavior.translucent,
        onPointerDown: (event) =>
            _triggerWaterRipple(event.position, viewportSize),
        child: MouseRegion(
          onHover: (event) {
            if (viewportSize.width > 0 && viewportSize.height > 0) {
              _pointerNorm.value = Offset(
                (event.position.dx / viewportSize.width).clamp(0.0, 1.0),
                (event.position.dy / viewportSize.height).clamp(0.0, 1.0),
              );
            }
          },
          child: PortfolioScrollScope(
            scrollPixels: _scrollPixels,
            child: Stack(
              children: [
              // GPU Underwater Caustics, Sunbeams, Waves & Rising Bubbles
              Positioned.fill(
                child: LiquidWaterBackground(
                  pointerNormalized: _pointerNorm,
                  scrollNormalized: _scrollNorm,
                  scrollPixels: _scrollPixels,
                  scrollVelocity: _scrollVelocity,
                  rippleOrigin: _rippleOrigin,
                  rippleTriggerCount: _rippleTriggerCount,
                ),
              ),

              // Single high-FPS CustomScrollView with buoyant water scroll physics
              RepaintBoundary(
                child: CustomScrollView(
                  controller: _scrollController,
                  physics: const _WaterScrollPhysics(
                    parent: AlwaysScrollableScrollPhysics(),
                  ),
                  slivers: [
                    SliverToBoxAdapter(
                      child: KeyedSubtree(
                        key: _sectionKeys[0],
                        child: HeroSection(
                          onStartProject: () => _scrollToSection(6),
                        ),
                      ),
                    ),
                    SliverToBoxAdapter(
                      child: KeyedSubtree(
                        key: _sectionKeys[1],
                        child: const AboutSection(),
                      ),
                    ),
                    SliverToBoxAdapter(
                      child: KeyedSubtree(
                        key: _sectionKeys[2],
                        child: const ServicesSection(),
                      ),
                    ),
                    SliverToBoxAdapter(
                      child: KeyedSubtree(
                        key: _sectionKeys[3],
                        child: const ExpertiseSection(),
                      ),
                    ),
                    SliverToBoxAdapter(
                      child: KeyedSubtree(
                        key: _sectionKeys[4],
                        child: const ExperienceSection(),
                      ),
                    ),
                    SliverToBoxAdapter(
                      child: KeyedSubtree(
                        key: _sectionKeys[5],
                        child: const ProjectsSection(),
                      ),
                    ),
                    SliverToBoxAdapter(
                      child: KeyedSubtree(
                        key: _sectionKeys[6],
                        child: ContactSection(
                          onBackToTop: () => _scrollToSection(0),
                        ),
                      ),
                    ),
                  ],
                ),
              ),

              // Subtle foreground underwater bubbles & scroll caustic light wash
              Positioned.fill(
                child: LiquidWaterForegroundOverlay(
                  pointerNormalized: _pointerNorm,
                  scrollPixels: _scrollPixels,
                  scrollVelocity: _scrollVelocity,
                ),
              ),

              // Floating Liquid-Glass Top Navbar
              Positioned(
                top: 0,
                left: 0,
                right: 0,
                child: ValueListenableBuilder<bool>(
                  valueListenable: _isScrolled,
                  builder: (context, scrolled, _) {
                    return ValueListenableBuilder<int>(
                      valueListenable: _activeNav,
                      builder: (context, active, _) {
                        return LiquidNavbar(
                          activeIndex: active,
                          scrolled: scrolled,
                          onSelect: _scrollToSection,
                          onOpenDrawer: () =>
                              _scaffoldKey.currentState?.openEndDrawer(),
                        );
                      },
                    );
                  },
                ),
              ),

              // Floating WhatsApp Quick Action
              Positioned(
                right: 20,
                bottom: 20,
                child: Tooltip(
                  message: 'Chat on WhatsApp',
                  child: InkWell(
                    onTap: () => launchUrl(
                      Uri.parse(PortfolioData.whatsappUrl),
                      mode: LaunchMode.externalApplication,
                    ),
                    borderRadius: BorderRadius.circular(18),
                    child: Container(
                      width: 52,
                      height: 52,
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(18),
                        gradient: const LinearGradient(
                          begin: Alignment.topLeft,
                          end: Alignment.bottomRight,
                          colors: [Color(0xFF34D399), Color(0xFF14B8A6)],
                        ),
                        boxShadow: [
                          BoxShadow(
                            color:
                                const Color(0xFF10B981).withValues(alpha: 0.55),
                            blurRadius: 24,
                            offset: const Offset(0, 8),
                          ),
                        ],
                      ),
                      child: const Icon(
                        Icons.chat_rounded,
                        color: LiquidColors.abyss,
                        size: 24,
                      ),
                    ),
                  ),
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
