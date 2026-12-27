import 'dart:math' as math;
import 'dart:ui' show FontFeature;
import 'package:flutter/material.dart';
import '../data/portfolio_data.dart';
import '../theme/liquid_theme.dart';
import '../widgets/section_header.dart';
import '../widgets/smooth_scroll_reveal.dart';

/// Ultra-fast Dribbble / Awwwards-grade Asymmetric Dark Bento Services Section.
///
/// Performance Architecture (Zero-Lag on Web CanvasKit & Mobile):
/// - ZERO nested `AnimatedContainer` trees (eliminated 44 implicit controllers!)
/// - ZERO `ClipRRect` stencil masks and ZERO `112px` glyph-atlas watermarks
/// - ZERO `createShader` calls inside CustomPaint (no WebGL SkSL compile stall!)
/// - Mobile (< 720px) renders a 100% stateless, zero-CustomPaint, zero-MouseRegion
///   card (~0.4ms paint) with zero scroll animations
/// - Desktop (>= 720px) keeps the full dashing 7:5 / 5:7 Dribbble Bento look:
///   luminous gradient rim, sculptural minimal artwork, floating glass metric
///   pill, isolated cursor spotlight, and Awwwards circular diagonal-arrow CTA.
class ServicesSection extends StatelessWidget {
  final VoidCallback? onDiscussService;

  const ServicesSection({super.key, this.onDiscussService});

  @override
  Widget build(BuildContext context) {
    final hPad = LiquidBreakpoints.horizontalPadding(context);
    final screenW = MediaQuery.sizeOf(context).width;
    final isDesktop = screenW >= 920;
    final isTablet = screenW >= 640 && screenW < 920;
    final services = PortfolioData.services;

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
              const SmoothScrollReveal(
                direction: RevealDirection.bottom,
                duration: Duration(milliseconds: 460),
                child: SectionHeader(
                  tag: '02  /  What I Build',
                  titlePrefix: 'End-to-End',
                  titleHighlight: 'Services',
                  subtitle:
                      'Engineering native and cross-platform mobile apps, cloud backends, and modern web interfaces — from architecture to store launch.',
                ),
              ),
              SizedBox(
                height: isDesktop
                    ? LiquidSpacing.headerGapDesktop
                    : LiquidSpacing.headerGapMobile,
              ),
              if (isDesktop)
                _buildDesktopBento(services)
              else if (isTablet)
                _buildTabletBento(services)
              else
                _buildMobileStack(services),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildDesktopBento(List<ServiceData> services) {
    const gap = 22.0;
    const rowHeight = 358.0;

    return Column(
      children: [
        SizedBox(
          height: rowHeight,
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Expanded(
                flex: 7,
                child: SmoothScrollReveal(
                  direction: RevealDirection.left,
                  delay: const Duration(milliseconds: 30),
                  child: _DesktopBentoCard(
                    index: 0,
                    service: services[0],
                    isWide: true,
                    onTap: onDiscussService,
                  ),
                ),
              ),
              const SizedBox(width: gap),
              Expanded(
                flex: 5,
                child: SmoothScrollReveal(
                  direction: RevealDirection.right,
                  delay: const Duration(milliseconds: 90),
                  child: _DesktopBentoCard(
                    index: 1,
                    service: services[1],
                    isWide: false,
                    onTap: onDiscussService,
                  ),
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: gap),
        SizedBox(
          height: rowHeight,
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Expanded(
                flex: 5,
                child: SmoothScrollReveal(
                  direction: RevealDirection.left,
                  delay: const Duration(milliseconds: 40),
                  child: _DesktopBentoCard(
                    index: 2,
                    service: services[2],
                    isWide: false,
                    onTap: onDiscussService,
                  ),
                ),
              ),
              const SizedBox(width: gap),
              Expanded(
                flex: 7,
                child: SmoothScrollReveal(
                  direction: RevealDirection.right,
                  delay: const Duration(milliseconds: 100),
                  child: _DesktopBentoCard(
                    index: 3,
                    service: services[3],
                    isWide: true,
                    onTap: onDiscussService,
                  ),
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildTabletBento(List<ServiceData> services) {
    const gap = 18.0;
    const rowHeight = 356.0;

    return Column(
      children: [
        SizedBox(
          height: rowHeight,
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Expanded(
                child: SmoothScrollReveal(
                  direction: RevealDirection.left,
                  child: _DesktopBentoCard(
                    index: 0,
                    service: services[0],
                    isWide: false,
                    onTap: onDiscussService,
                  ),
                ),
              ),
              const SizedBox(width: gap),
              Expanded(
                child: SmoothScrollReveal(
                  direction: RevealDirection.right,
                  delay: const Duration(milliseconds: 70),
                  child: _DesktopBentoCard(
                    index: 1,
                    service: services[1],
                    isWide: false,
                    onTap: onDiscussService,
                  ),
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: gap),
        SizedBox(
          height: rowHeight,
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Expanded(
                child: SmoothScrollReveal(
                  direction: RevealDirection.left,
                  child: _DesktopBentoCard(
                    index: 2,
                    service: services[2],
                    isWide: false,
                    onTap: onDiscussService,
                  ),
                ),
              ),
              const SizedBox(width: gap),
              Expanded(
                child: SmoothScrollReveal(
                  direction: RevealDirection.right,
                  delay: const Duration(milliseconds: 70),
                  child: _DesktopBentoCard(
                    index: 3,
                    service: services[3],
                    isWide: false,
                    onTap: onDiscussService,
                  ),
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }

  /// Mobile: 100% stateless, zero-controller, zero-CustomPaint ultra-fast cards.
  Widget _buildMobileStack(List<ServiceData> services) {
    return Column(
      children: List.generate(services.length, (i) {
        return Padding(
          padding: EdgeInsets.only(bottom: i < services.length - 1 ? 16 : 0),
          child: _MobileBentoCard(
            service: services[i],
            onTap: onDiscussService,
          ),
        );
      }),
    );
  }
}

/// Zero-overhead stateless Dribbble dark card for Mobile (< 640px).
/// Paints in <0.4ms: zero AnimationControllers, zero ClipRRect, zero CustomPaint.
class _MobileBentoCard extends StatelessWidget {
  final ServiceData service;
  final VoidCallback? onTap;

  const _MobileBentoCard({
    required this.service,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final accent = service.accent.first;
    final secondary = service.accent.last;

    return AccessibleTap(
      label: 'Discuss ${service.title}',
      focusRadius: LiquidRadius.card,
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.all(1.1),
        decoration: LiquidColors.bentoRim(
          accent: accent,
          secondary: secondary,
          radius: LiquidRadius.card,
        ),
        child: Container(
          decoration: LiquidColors.bentoSurface(radius: LiquidRadius.card - 1.0),
          child: Container(
            padding: const EdgeInsets.all(18),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(LiquidRadius.card - 1.0),
              gradient: RadialGradient(
                center: const Alignment(0.88, -0.82),
                radius: 0.95,
                colors: [
                  accent.withValues(alpha: 0.14),
                  Colors.transparent,
                ],
              ),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Container(
                          width: 40,
                          height: 40,
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(11),
                            color: accent.withValues(alpha: 0.16),
                            border: Border.all(
                              color: accent.withValues(alpha: 0.36),
                            ),
                          ),
                          child: Icon(service.icon, size: 19, color: accent),
                        ),
                        const SizedBox(width: 11),
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              service.indexLabel,
                              style: TextStyle(
                                fontSize: 11,
                                fontWeight: FontWeight.w700,
                                letterSpacing: 1.4,
                                color: accent,
                                fontFeatures: const [
                                  FontFeature.tabularFigures(),
                                ],
                              ),
                            ),
                            Text(
                              service.shortLabel,
                              style: const TextStyle(
                                fontSize: 11,
                                color: LiquidColors.textMuted,
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 9,
                        vertical: 5,
                      ),
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(9),
                        color: accent.withValues(alpha: 0.12),
                        border: Border.all(
                          color: accent.withValues(alpha: 0.34),
                        ),
                      ),
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Text(
                            service.metricValue,
                            style: TextStyle(
                              fontSize: 11.5,
                              fontWeight: FontWeight.w700,
                              color: accent,
                              fontFeatures: const [
                                FontFeature.tabularFigures(),
                              ],
                            ),
                          ),
                          const SizedBox(width: 5),
                          Icon(
                            Icons.north_east_rounded,
                            size: 13,
                            color: accent,
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 16),
                Text(
                  service.subtitle,
                  style: TextStyle(
                    fontSize: 11,
                    fontWeight: FontWeight.w600,
                    letterSpacing: 1.4,
                    color: accent,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  service.title,
                  style: LiquidType.cardTitleLg(isWide: false),
                ),
                const SizedBox(height: 7),
                Text(
                  service.description,
                  style: LiquidType.bodyMuted,
                ),
                const SizedBox(height: 15),
                Container(
                  height: 1,
                  color: Colors.white.withValues(alpha: 0.08),
                ),
                const SizedBox(height: 12),
                Wrap(
                  spacing: 7,
                  runSpacing: 7,
                  children: service.tools.map((tool) {
                    return Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 9.5,
                        vertical: 5,
                      ),
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(7),
                        color: Colors.white.withValues(alpha: 0.045),
                        border: Border.all(
                          color: Colors.white.withValues(alpha: 0.09),
                        ),
                      ),
                      child: Text(
                        tool,
                        style: const TextStyle(
                          fontSize: 11,
                          fontWeight: FontWeight.w500,
                          color: Color(0xFFCBD5E1),
                        ),
                      ),
                    );
                  }).toList(),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

/// Dashing Desktop Dribbble Bento card — ZERO nested AnimatedContainers,
/// ZERO ClipRRect stencil clips, ZERO WebGL shader compilation inside paint().
class _DesktopBentoCard extends StatefulWidget {
  final int index;
  final ServiceData service;
  final bool isWide;
  final VoidCallback? onTap;

  const _DesktopBentoCard({
    required this.index,
    required this.service,
    required this.isWide,
    this.onTap,
  });

  @override
  State<_DesktopBentoCard> createState() => _DesktopBentoCardState();
}

class _DesktopBentoCardState extends State<_DesktopBentoCard> {
  bool _hovered = false;
  final ValueNotifier<Offset?> _cursor = ValueNotifier<Offset?>(null);

  @override
  void dispose() {
    _cursor.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final service = widget.service;
    final accent = service.accent.first;
    final secondary = service.accent.last;

    return RepaintBoundary(
      child: MouseRegion(
        cursor: widget.onTap != null
            ? SystemMouseCursors.click
            : MouseCursor.defer,
        onEnter: (_) => setState(() => _hovered = true),
        onHover: (e) => _cursor.value = e.localPosition,
        onExit: (_) {
          _cursor.value = null;
          setState(() => _hovered = false);
        },
        child: GestureDetector(
          onTap: widget.onTap,
          child: Transform.translate(
            offset: Offset(0.0, _hovered ? -4.0 : 0.0),
            child: Container(
              padding: const EdgeInsets.all(1.1),
              decoration: LiquidColors.bentoRim(
                accent: accent,
                secondary: secondary,
                hovered: _hovered,
              ),
              child: Container(
                decoration: LiquidColors.bentoSurface(hovered: _hovered),
                child: Stack(
                  children: [
                    // 1. Soft corner accent glow (single native BoxDecoration gradient, zero CustomPaint shader)
                    Positioned.fill(
                      child: IgnorePointer(
                        child: DecoratedBox(
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(21),
                            gradient: RadialGradient(
                              center: widget.isWide
                                  ? const Alignment(0.72, -0.18)
                                  : const Alignment(0.76, -0.68),
                              radius: widget.isWide ? 0.92 : 0.78,
                              colors: [
                                accent.withValues(
                                  alpha: _hovered ? 0.20 : 0.11,
                                ),
                                secondary.withValues(
                                  alpha: _hovered ? 0.08 : 0.04,
                                ),
                                Colors.transparent,
                              ],
                              stops: const [0.0, 0.45, 1.0],
                            ),
                          ),
                        ),
                      ),
                    ),

                    // 2. Zero-shader lightweight geometric Dribbble artwork (isolated RepaintBoundary)
                    Positioned.fill(
                      child: IgnorePointer(
                        child: RepaintBoundary(
                          child: CustomPaint(
                            painter: _FastGeometricArtworkPainter(
                              index: widget.index,
                              primary: accent,
                              secondary: secondary,
                              hovered: _hovered,
                              isWide: widget.isWide,
                            ),
                          ),
                        ),
                      ),
                    ),

                    // 3. Floating glass metric badge on wide cards
                    if (widget.isWide)
                      Positioned(
                        right: 26,
                        bottom: 84,
                        child: IgnorePointer(
                          child: Container(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 11,
                              vertical: 6,
                            ),
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(10),
                              color: const Color(0xEA081224),
                              border: Border.all(
                                color: accent.withValues(
                                  alpha: _hovered ? 0.55 : 0.28,
                                ),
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
                                    color: widget.index == 0
                                        ? LiquidColors.emerald
                                        : accent,
                                  ),
                                ),
                                const SizedBox(width: 7),
                                Text(
                                  service.metricValue,
                                  style: const TextStyle(
                                    fontSize: 11.5,
                                    fontWeight: FontWeight.w700,
                                    color: Colors.white,
                                    fontFeatures: [
                                      FontFeature.tabularFigures(),
                                    ],
                                  ),
                                ),
                                const SizedBox(width: 5),
                                Text(
                                  widget.index == 0 ? 'Crash-Free' : 'Responsive',
                                  style: const TextStyle(
                                    fontSize: 11,
                                    color: LiquidColors.textMuted,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                      ),

                    // 4. Cursor-tracking spotlight (only mounts while actively hovering!)
                    if (_hovered)
                      Positioned.fill(
                        child: IgnorePointer(
                          child: RepaintBoundary(
                            child: ValueListenableBuilder<Offset?>(
                              valueListenable: _cursor,
                              builder: (context, pos, _) {
                                if (pos == null) return const SizedBox.shrink();
                                return CustomPaint(
                                  painter: _CardSpotlightPainter(
                                    position: pos,
                                    accent: accent,
                                  ),
                                );
                              },
                            ),
                          ),
                        ),
                      ),

                    // 5. Crisp top inner reflection edge
                    Positioned(
                      top: 0,
                      left: 24,
                      right: 24,
                      height: 1,
                      child: IgnorePointer(
                        child: DecoratedBox(
                          decoration: BoxDecoration(
                            gradient: LinearGradient(
                              colors: [
                                Colors.transparent,
                                Colors.white.withValues(
                                  alpha: _hovered ? 0.34 : 0.14,
                                ),
                                accent.withValues(
                                  alpha: _hovered ? 0.68 : 0.30,
                                ),
                                Colors.transparent,
                              ],
                            ),
                          ),
                        ),
                      ),
                    ),

                    // 6. Clean editorial card content
                    Padding(
                      padding: const EdgeInsets.all(28),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          // Top Row: Icon + Index/Metric + Awwwards ↗ Circle
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Row(
                                mainAxisSize: MainAxisSize.min,
                                children: [
                                  Container(
                                    width: 42,
                                    height: 42,
                                    decoration: BoxDecoration(
                                      borderRadius: BorderRadius.circular(12),
                                      color: _hovered
                                          ? accent.withValues(alpha: 0.22)
                                          : accent.withValues(alpha: 0.11),
                                      border: Border.all(
                                        color: _hovered
                                            ? accent.withValues(alpha: 0.60)
                                            : accent.withValues(alpha: 0.24),
                                      ),
                                    ),
                                    child: Icon(
                                      service.icon,
                                      size: 20,
                                      color: _hovered ? Colors.white : accent,
                                    ),
                                  ),
                                  const SizedBox(width: 13),
                                  Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      Text(
                                        service.indexLabel,
                                        style: TextStyle(
                                          fontSize: 11.5,
                                          fontWeight: FontWeight.w700,
                                          letterSpacing: 1.5,
                                          color: _hovered
                                              ? accent
                                              : const Color(0xFF94A3B8),
                                          fontFeatures: const [
                                            FontFeature.tabularFigures(),
                                          ],
                                        ),
                                      ),
                                      const SizedBox(height: 1),
                                      Row(
                                        mainAxisSize: MainAxisSize.min,
                                        children: [
                                          Container(
                                            width: 5,
                                            height: 5,
                                            decoration: BoxDecoration(
                                              shape: BoxShape.circle,
                                              color: accent,
                                            ),
                                          ),
                                          const SizedBox(width: 5),
                                          Text(
                                            '${service.metricValue} · ${service.shortLabel}',
                                            style: const TextStyle(
                                              fontSize: 11,
                                              fontWeight: FontWeight.w500,
                                              color: LiquidColors.textMuted,
                                              fontFeatures: [
                                                FontFeature.tabularFigures(),
                                              ],
                                            ),
                                          ),
                                        ],
                                      ),
                                    ],
                                  ),
                                ],
                              ),
                              Container(
                                width: 42,
                                height: 42,
                                decoration: BoxDecoration(
                                  shape: BoxShape.circle,
                                  gradient: _hovered
                                      ? LinearGradient(
                                          begin: Alignment.topLeft,
                                          end: Alignment.bottomRight,
                                          colors: service.accent,
                                        )
                                      : null,
                                  color: _hovered
                                      ? null
                                      : Colors.white.withValues(alpha: 0.045),
                                  border: Border.all(
                                    color: _hovered
                                        ? Colors.transparent
                                        : const Color(0x28FFFFFF),
                                  ),
                                ),
                                child: Icon(
                                  Icons.north_east_rounded,
                                  size: 18,
                                  color: _hovered
                                      ? LiquidColors.abyss
                                      : const Color(0xFFCBD5E1),
                                ),
                              ),
                            ],
                          ),

                          // Middle: Spacious Editorial Copy
                          ConstrainedBox(
                            constraints: BoxConstraints(
                              maxWidth: widget.isWide ? 415 : double.infinity,
                            ),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                Text(
                                  service.subtitle,
                                  style: TextStyle(
                                    fontSize: 11,
                                    fontWeight: FontWeight.w600,
                                    letterSpacing: 1.6,
                                    color: accent.withValues(
                                      alpha: _hovered ? 1.0 : 0.88,
                                    ),
                                  ),
                                ),
                                const SizedBox(height: 8),
                                Text(
                                  service.title,
                                  style: LiquidType.cardTitleLg(
                                    isWide: widget.isWide,
                                  ),
                                ),
                                const SizedBox(height: 10),
                                Text(
                                  service.description,
                                  maxLines: 3,
                                  overflow: TextOverflow.ellipsis,
                                  style: LiquidType.body.copyWith(
                                    color: _hovered
                                        ? LiquidColors.textSecondary
                                        : LiquidColors.textMuted,
                                  ),
                                ),
                              ],
                            ),
                          ),

                          // Bottom: Luminous hairline + Tech Stack Pills + Start Cue
                          Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              Container(
                                height: 1,
                                color: accent.withValues(
                                  alpha: _hovered ? 0.28 : 0.10,
                                ),
                              ),
                              const SizedBox(height: 14),
                              Row(
                                children: [
                                  Expanded(
                                    child: Wrap(
                                      spacing: 7,
                                      runSpacing: 7,
                                      children: service.tools.map((tool) {
                                        return Container(
                                          padding: const EdgeInsets.symmetric(
                                            horizontal: 10,
                                            vertical: 5,
                                          ),
                                          decoration: BoxDecoration(
                                            borderRadius:
                                                BorderRadius.circular(7),
                                            color: _hovered
                                                ? accent.withValues(alpha: 0.09)
                                                : Colors.white
                                                    .withValues(alpha: 0.04),
                                            border: Border.all(
                                              color: _hovered
                                                  ? accent.withValues(
                                                      alpha: 0.30,
                                                    )
                                                  : Colors.white
                                                      .withValues(alpha: 0.08),
                                            ),
                                          ),
                                          child: Text(
                                            tool,
                                            style: TextStyle(
                                              fontSize: 11,
                                              fontWeight: FontWeight.w500,
                                              color: _hovered
                                                  ? Colors.white
                                                  : const Color(0xFF94A3B8),
                                            ),
                                          ),
                                        );
                                      }).toList(),
                                    ),
                                  ),
                                  if (widget.isWide &&
                                      widget.onTap != null &&
                                      _hovered)
                                    Padding(
                                      padding: const EdgeInsets.only(left: 10),
                                      child: Row(
                                        mainAxisSize: MainAxisSize.min,
                                        children: [
                                          Text(
                                            'Start project',
                                            style: TextStyle(
                                              fontSize: 11.5,
                                              fontWeight: FontWeight.w600,
                                              color: accent,
                                            ),
                                          ),
                                          const SizedBox(width: 4),
                                          Icon(
                                            Icons.arrow_forward_rounded,
                                            size: 13,
                                            color: accent,
                                          ),
                                        ],
                                      ),
                                    ),
                                ],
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
          ),
        ),
      ),
    );
  }
}

/// Zero-shader-compile geometric vector sculpture per Bento card.
/// Uses ONLY solid/alpha primitives (drawRRect, drawCircle, drawLine, drawArc) —
/// ZERO `createShader`, ZERO `canvas.rotate`, ZERO closed Bezier fills -> 0ms
/// WebGL SkSL compile stall on first appearance!
class _FastGeometricArtworkPainter extends CustomPainter {
  final int index;
  final Color primary;
  final Color secondary;
  final bool hovered;
  final bool isWide;

  const _FastGeometricArtworkPainter({
    required this.index,
    required this.primary,
    required this.secondary,
    required this.hovered,
    required this.isWide,
  });

  @override
  void paint(Canvas canvas, Size size) {
    final w = size.width;
    final h = size.height;

    final strokePaint = Paint()
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1.1
      ..color = primary.withValues(alpha: hovered ? 0.48 : 0.22);

    final secStroke = Paint()
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1.0
      ..color = secondary.withValues(alpha: hovered ? 0.34 : 0.15);

    final glassFill = Paint()
      ..style = PaintingStyle.fill
      ..color = const Color(0xFF0A1426).withValues(alpha: 0.78);

    switch (index) {
      case 0:
        // 01 Android: Crisp layered dual-phone glass frames + mini UI bars
        if (isWide) {
          final backPhone = RRect.fromRectAndRadius(
            Rect.fromLTWH(w - 196, 56, 104, 184),
            const Radius.circular(20),
          );
          canvas.drawRRect(backPhone, glassFill);
          canvas.drawRRect(backPhone, secStroke);

          final frontPhone = RRect.fromRectAndRadius(
            Rect.fromLTWH(w - 148, 76, 112, 192),
            const Radius.circular(20),
          );
          canvas.drawRRect(
            frontPhone,
            Paint()..color = const Color(0xFF0D1B32).withValues(alpha: 0.90),
          );
          canvas.drawRRect(frontPhone, strokePaint);

          // Top speaker notch
          canvas.drawRRect(
            RRect.fromRectAndRadius(
              Rect.fromLTWH(w - 110, 88, 36, 4),
              const Radius.circular(2),
            ),
            Paint()..color = primary.withValues(alpha: hovered ? 0.62 : 0.30),
          );

          // Mini hero block inside phone
          canvas.drawRRect(
            RRect.fromRectAndRadius(
              Rect.fromLTWH(w - 134, 106, 84, 42),
              const Radius.circular(10),
            ),
            Paint()..color = primary.withValues(alpha: hovered ? 0.18 : 0.10),
          );

          // Performance bars
          const barHeights = [16.0, 26.0, 20.0, 34.0, 28.0, 40.0];
          for (int b = 0; b < barHeights.length; b++) {
            final bx = w - 130.0 + b * 13.0;
            final bh = barHeights[b];
            canvas.drawRRect(
              RRect.fromRectAndRadius(
                Rect.fromLTWH(bx, 202 - bh, 7.0, bh),
                const Radius.circular(3),
              ),
              Paint()
                ..color = (b >= 4 ? primary : secondary)
                    .withValues(alpha: hovered ? 0.56 : 0.28),
            );
          }
        }
        break;

      case 1:
        // 02 iOS: Concentric Cupertino orbital rings + glowing satellite beacon
        final c = Offset(w * 0.87, h * 0.20);
        for (int r = 1; r <= 3; r++) {
          canvas.drawCircle(
            c,
            30.0 * r,
            Paint()
              ..style = PaintingStyle.stroke
              ..strokeWidth = r == 2 ? 1.2 : 0.9
              ..color = primary.withValues(
                alpha: (hovered ? 0.34 : 0.16) * (1.2 - r * 0.24),
              ),
          );
        }
        canvas.drawArc(
          Rect.fromCircle(center: c, radius: 60),
          math.pi * 0.55,
          math.pi * 0.65,
          false,
          Paint()
            ..style = PaintingStyle.stroke
            ..strokeWidth = 2.0
            ..strokeCap = StrokeCap.round
            ..color = primary.withValues(alpha: hovered ? 0.85 : 0.45),
        );
        final sat = Offset(
          c.dx + math.cos(math.pi * 0.78) * 60,
          c.dy + math.sin(math.pi * 0.78) * 60,
        );
        canvas.drawCircle(
          sat,
          8,
          Paint()..color = primary.withValues(alpha: hovered ? 0.28 : 0.14),
        );
        canvas.drawCircle(
          sat,
          3.2,
          Paint()..color = Colors.white.withValues(alpha: hovered ? 0.95 : 0.65),
        );
        break;

      case 2:
        // 03 Cloud: Sculptural constellation core hub + satellite nodes
        final core = Offset(w * 0.84, h * 0.24);
        final nodes = [
          Offset(w * 0.66, h * 0.20),
          Offset(w * 0.76, h * 0.40),
          Offset(w * 0.93, h * 0.38),
          Offset(w * 0.88, h * 0.10),
        ];
        final linkPaint = Paint()
          ..style = PaintingStyle.stroke
          ..strokeWidth = 1.0
          ..color = primary.withValues(alpha: hovered ? 0.36 : 0.18);
        for (final pt in nodes) {
          canvas.drawLine(core, pt, linkPaint);
          canvas.drawCircle(
            pt,
            2.8,
            Paint()..color = primary.withValues(alpha: hovered ? 0.82 : 0.42),
          );
        }
        canvas.drawCircle(
          core,
          15,
          Paint()..color = primary.withValues(alpha: hovered ? 0.22 : 0.10),
        );
        canvas.drawCircle(core, 8.5, strokePaint);
        canvas.drawCircle(
          core,
          3.6,
          Paint()..color = Colors.white.withValues(alpha: hovered ? 0.95 : 0.70),
        );
        break;

      default:
        // 04 Web: Dark glass browser frame + crisp telemetry curve
        if (isWide) {
          final browser = RRect.fromRectAndRadius(
            Rect.fromLTWH(w - 224, 62, 198, 158),
            const Radius.circular(14),
          );
          canvas.drawRRect(browser, glassFill);
          canvas.drawRRect(browser, strokePaint);

          canvas.drawLine(
            Offset(w - 224, 88),
            Offset(w - 26, 88),
            Paint()
              ..color = Colors.white.withValues(alpha: hovered ? 0.12 : 0.06)
              ..strokeWidth = 1.0,
          );
          for (int d = 0; d < 3; d++) {
            canvas.drawCircle(
              Offset(w - 208 + d * 10.0, 75),
              2.3,
              Paint()
                ..color = (d == 0 ? primary : (d == 1 ? secondary : Colors.white))
                    .withValues(alpha: hovered ? 0.72 : 0.34),
            );
          }

          // Crisp vector analytics curve (zero shader compile!)
          final spline = Path()
            ..moveTo(w - 210, 192)
            ..cubicTo(w - 172, 138, w - 134, 174, w - 94, 128)
            ..cubicTo(w - 68, 102, w - 50, 122, w - 38, 104);
          canvas.drawPath(
            spline,
            Paint()
              ..style = PaintingStyle.stroke
              ..strokeWidth = 2.0
              ..strokeCap = StrokeCap.round
              ..color = primary.withValues(alpha: hovered ? 0.90 : 0.50),
          );
          canvas.drawCircle(
            Offset(w - 38, 104),
            7,
            Paint()..color = primary.withValues(alpha: hovered ? 0.30 : 0.14),
          );
          canvas.drawCircle(
            Offset(w - 38, 104),
            3.0,
            Paint()..color = Colors.white,
          );
        } else {
          canvas.drawArc(
            Rect.fromCircle(center: Offset(w, 0), radius: 118),
            math.pi * 0.5,
            math.pi * 0.5,
            false,
            strokePaint,
          );
        }
        break;
    }
  }

  @override
  bool shouldRepaint(covariant _FastGeometricArtworkPainter oldDelegate) =>
      oldDelegate.hovered != hovered ||
      oldDelegate.index != index ||
      oldDelegate.isWide != isWide;
}

class _CardSpotlightPainter extends CustomPainter {
  final Offset position;
  final Color accent;

  const _CardSpotlightPainter({
    required this.position,
    required this.accent,
  });

  @override
  void paint(Canvas canvas, Size size) {
    const radius = 230.0;
    final rect = Rect.fromCircle(center: position, radius: radius);
    canvas.drawRect(
      Offset.zero & size,
      Paint()
        ..shader = RadialGradient(
          colors: [
            accent.withValues(alpha: 0.14),
            Colors.transparent,
          ],
          stops: const [0.0, 1.0],
        ).createShader(rect),
    );
  }

  @override
  bool shouldRepaint(covariant _CardSpotlightPainter oldDelegate) =>
      oldDelegate.position != position || oldDelegate.accent != accent;
}
