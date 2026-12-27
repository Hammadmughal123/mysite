import 'dart:async';
import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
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
import 'widgets/cosmic_space_background.dart';
import 'widgets/liquid_navbar.dart';
import 'widgets/smooth_scroll_reveal.dart';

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
  final ValueNotifier<Offset> _pulseOrigin =
      ValueNotifier<Offset>(const Offset(0.5, 0.5));
  final ValueNotifier<int> _pulseTriggerCount = ValueNotifier<int>(0);
  final ValueNotifier<int> _activeNav = ValueNotifier<int>(0);
  final ValueNotifier<bool> _isScrolled = ValueNotifier<bool>(false);
  final ValueNotifier<int> _visibilityTick = ValueNotifier<int>(0);

  double _lastScrollPx = 0.0;
  final Stopwatch _scrollClock = Stopwatch()..start();
  int _lastScrollUs = 0;
  int _lastTickMs = 0;
  Timer? _scrollIdleTimer;
  bool _isMobileViewport = false;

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
    _pulseOrigin.dispose();
    _pulseTriggerCount.dispose();
    _activeNav.dispose();
    _isScrolled.dispose();
    _visibilityTick.dispose();
    super.dispose();
  }

  void _onScroll() {
    if (!_scrollController.hasClients) return;
    final pos = _scrollController.position;
    final pixels = pos.pixels;
    final scrolledNow = pixels > 36;
    if (_isScrolled.value != scrolledNow) {
      _isScrolled.value = scrolledNow;
    }

    final nowUs = _scrollClock.elapsedMicroseconds;
    final nowMs = nowUs ~/ 1000;

    // Mobile fast path: zero velocity math, zero parallax/reveal dispatches,
    // only lightweight throttled active-dock tracking -> locked 60fps!
    if (_isMobileViewport) {
      _scrollIdleTimer?.cancel();
      _scrollIdleTimer = Timer(const Duration(milliseconds: 120), () {
        if (mounted) _updateActiveNav();
      });
      if (nowMs - _lastTickMs >= 160) {
        _lastTickMs = nowMs;
        _updateActiveNav();
      }
      return;
    }

    final maxExtent = pos.maxScrollExtent <= 0 ? 1.0 : pos.maxScrollExtent;
    final dtSec = ((nowUs - _lastScrollUs) / 1000000.0).clamp(0.008, 0.25);
    final rawVel = ((pixels - _lastScrollPx) / dtSec) / 1600.0;
    _lastScrollPx = pixels;
    _lastScrollUs = nowUs;

    _scrollPixels.value = pixels;
    _scrollNorm.value = (pixels / maxExtent).clamp(0.0, 1.0);
    _scrollVelocity.value = rawVel.clamp(-1.2, 1.2);

    // Single centralized scroll-idle settle timer for nav + desktop reveals
    _scrollIdleTimer?.cancel();
    _scrollIdleTimer = Timer(const Duration(milliseconds: 110), () {
      if (mounted) {
        _scrollVelocity.value = 0.0;
        _updateActiveNav();
        _visibilityTick.value = _visibilityTick.value + 1;
      }
    });

    // Single throttled tick (~85ms) drives active nav + all desktop scroll reveals
    if (nowMs - _lastTickMs >= 85) {
      _lastTickMs = nowMs;
      _updateActiveNav();
      _visibilityTick.value = _visibilityTick.value + 1;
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

  void _triggerGravityPulse(Offset globalPosition, Size viewportSize) {
    if (viewportSize.width <= 0 || viewportSize.height <= 0) return;
    _pulseOrigin.value = Offset(
      (globalPosition.dx / viewportSize.width).clamp(0.0, 1.0),
      (globalPosition.dy / viewportSize.height).clamp(0.0, 1.0),
    );
    _pulseTriggerCount.value = _pulseTriggerCount.value + 1;
  }

  void _scrollToSection(int index, {int attempt = 0}) {
    _activeNav.value = index;
    if (!_scrollController.hasClients) return;
    if (index == 0) {
      _scrollController.animateTo(
        0,
        duration: const Duration(milliseconds: 680),
        curve: Curves.easeOutCubic,
      );
      return;
    }

    final ctx = _sectionKeys[index].currentContext;
    if (ctx != null) {
      final box = ctx.findRenderObject() as RenderBox?;
      if (box != null && box.attached) {
        final dy = box.localToGlobal(Offset.zero).dy;
        final target = (_scrollController.offset + dy - 88.0)
            .clamp(0.0, _scrollController.position.maxScrollExtent);
        _scrollController.animateTo(
          target,
          duration: const Duration(milliseconds: 680),
          curve: Curves.easeOutCubic,
        );
        return;
      }
    }

    // Target section is lazily deferred by SliverList.builder: step toward it
    // so Flutter materializes its RenderBox, then refine cleanly.
    if (attempt >= 8) return;
    final pos = _scrollController.position;
    final maxExt = pos.maxScrollExtent;
    final viewportH = pos.viewportDimension;
    int? minBuilt;
    int? maxBuilt;
    for (int i = 0; i < _sectionKeys.length; i++) {
      if (_sectionKeys[i].currentContext != null) {
        minBuilt ??= i;
        maxBuilt = i;
      }
    }

    final estFraction =
        (index / (kPortfolioNavItems.length - 1)).clamp(0.0, 1.0);
    final approx = (maxExt * estFraction).clamp(0.0, maxExt);
    double nextOffset = approx;

    if (maxBuilt != null && index > maxBuilt) {
      final minForward =
          (_scrollController.offset + viewportH * 0.85).clamp(0.0, maxExt);
      nextOffset = approx > minForward ? approx : minForward;
    } else if (minBuilt != null && index < minBuilt) {
      final maxBackward =
          (_scrollController.offset - viewportH * 0.85).clamp(0.0, maxExt);
      nextOffset = approx < maxBackward ? approx : maxBackward;
    }

    _scrollController.jumpTo(nextOffset);
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (mounted) _scrollToSection(index, attempt: attempt + 1);
    });
  }

  Widget _buildSection(BuildContext context, int index) {
    switch (index) {
      case 0:
        return KeyedSubtree(
          key: _sectionKeys[0],
          child: HeroSection(
            onStartProject: () => _scrollToSection(6),
          ),
        );
      case 1:
        return KeyedSubtree(
          key: _sectionKeys[1],
          child: const AboutSection(),
        );
      case 2:
        return KeyedSubtree(
          key: _sectionKeys[2],
          child: ServicesSection(
            onDiscussService: () => _scrollToSection(6),
          ),
        );
      case 3:
        return KeyedSubtree(
          key: _sectionKeys[3],
          child: const ExpertiseSection(),
        );
      case 4:
        return KeyedSubtree(
          key: _sectionKeys[4],
          child: const ExperienceSection(),
        );
      case 5:
        return KeyedSubtree(
          key: _sectionKeys[5],
          child: const ProjectsSection(),
        );
      default:
        return KeyedSubtree(
          key: _sectionKeys[6],
          child: ContactSection(
            onBackToTop: () => _scrollToSection(0),
          ),
        );
    }
  }

  @override
  Widget build(BuildContext context) {
    final viewportSize = MediaQuery.sizeOf(context);
    final isMobile = viewportSize.width <= 760;
    _isMobileViewport = isMobile;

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
        onPointerDown: isMobile
            ? null
            : (event) => _triggerGravityPulse(event.position, viewportSize),
        child: MouseRegion(
          onHover: isMobile
              ? null
              : (event) {
                  if (viewportSize.width > 0 && viewportSize.height > 0) {
                    _pointerNorm.value = Offset(
                      (event.position.dx / viewportSize.width).clamp(0.0, 1.0),
                      (event.position.dy / viewportSize.height).clamp(0.0, 1.0),
                    );
                  }
                },
          child: PortfolioScrollScope(
            scrollPixels: _scrollPixels,
            visibilityTick: _visibilityTick,
            child: Stack(
              children: [
                // Cached GPU Space Backdrop + Event-Driven Desktop Interactive FX
                Positioned.fill(
                  child: CosmicSpaceBackground(
                    pointerNormalized: _pointerNorm,
                    scrollNormalized: _scrollNorm,
                    scrollPixels: _scrollPixels,
                    scrollVelocity: _scrollVelocity,
                    pulseOrigin: _pulseOrigin,
                    pulseTriggerCount: _pulseTriggerCount,
                  ),
                ),

                // Truly lazy CustomScrollView: ONLY builds visible sections on Frame 1
                // (saves ~550+ KiB offscreen image fetches & ~75% first-frame build work!)
                RepaintBoundary(
                  child: CustomScrollView(
                    scrollCacheExtent: ScrollCacheExtent.pixels(isMobile ? 120 : 200), controller: _scrollController,
                    physics: isMobile
                        ? const BouncingScrollPhysics(
                            parent: AlwaysScrollableScrollPhysics(),
                          )
                        : const AlwaysScrollableScrollPhysics(),
                    slivers: [
                      SliverList(
                        delegate: SliverChildBuilderDelegate(
                          _buildSection,
                          childCount: kPortfolioNavItems.length,
                          addAutomaticKeepAlives: false,
                          addRepaintBoundaries: true,
                        ),
                      ),
                    ],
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

                // Floating WhatsApp Quick Action (clean safe-area-aware FAB, no bottom navbar)
                Positioned(
                  right: isMobile ? 16 : 20,
                  bottom: MediaQuery.paddingOf(context).bottom +
                      (isMobile ? 16 : 20),
                  child: Tooltip(
                    message: 'Chat on WhatsApp',
                    child: AccessibleTap(
                      label: 'Chat with Hammad on WhatsApp',
                      focusRadius: isMobile ? 16 : 18,
                      onTap: () => launchUrl(
                        Uri.parse(PortfolioData.whatsappUrl),
                        mode: LaunchMode.externalApplication,
                      ),
                      child: Container(
                        width: isMobile ? 48 : 52,
                        height: isMobile ? 48 : 52,
                        decoration: BoxDecoration(
                          borderRadius:
                              BorderRadius.circular(isMobile ? 16 : 18),
                          gradient: const LinearGradient(
                            begin: Alignment.topLeft,
                            end: Alignment.bottomRight,
                            colors: [Color(0xFF34D399), Color(0xFF14B8A6)],
                          ),
                          boxShadow: isMobile
                              ? null
                              : [
                                  BoxShadow(
                                    color: const Color(0xFF10B981)
                                        .withValues(alpha: 0.42),
                                    blurRadius: 16,
                                    offset: const Offset(0, 6),
                                  ),
                                ],
                        ),
                        child: Icon(
                          Icons.chat_rounded,
                          color: LiquidColors.abyss,
                          size: isMobile ? 22 : 24,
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
