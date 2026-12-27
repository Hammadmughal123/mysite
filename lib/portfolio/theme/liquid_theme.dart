import 'dart:ui' show FontFeature;
import 'package:flutter/material.dart';

/// Strict, disciplined 3-tone Dark-Space Design System for the entire portfolio.
/// Guarantees uniform contrast (WCAG AA >= 4.8:1), consistent radii, and zero
/// off-palette clutter across all 7 sections.
class LiquidColors {
  LiquidColors._();

  // Core Dark Surfaces
  static const Color abyss = Color(0xFF030712);
  static const Color surface = Color(0xFF070F20);
  static const Color surfaceElevated = Color(0xFF0C172C);
  static const Color cardTop = Color(0xDC081122);
  static const Color cardBottom = Color(0xD8040812);
  static const Color cardHoverTop = Color(0xEB0C172C);
  static const Color cardHoverBottom = Color(0xE6050B16);

  // Disciplined Brand Accents (Cyan · Indigo · Emerald)
  static const Color cyan = Color(0xFF22D3EE);
  static const Color sky = Color(0xFF38BDF8);
  static const Color indigo = Color(0xFF818CF8);
  static const Color violet = Color(0xFFA78BFA);
  static const Color emerald = Color(0xFF34D399);

  // WCAG AA/AAA Typography Contrast Hierarchy (passes >= 4.5:1 even on translucent cards)
  static const Color textPrimary = Color(0xFFF8FAFC);
  static const Color textSecondary = Color(0xFFD5E0EE);
  static const Color textMuted = Color(0xFFA8B8CC);

  // Unified Hairline Borders
  static const Color borderSubtle = Color(0x2694A3B8);
  static const Color borderFaint = Color(0x18FFFFFF);

  static const LinearGradient liquidAccentGradient = LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: [cyan, sky, indigo],
  );

  static const LinearGradient textHighlightGradient = LinearGradient(
    begin: Alignment.centerLeft,
    end: Alignment.centerRight,
    colors: [Colors.white, Color(0xFF67E8F9), Color(0xFF818CF8), Color(0xFFC084FC)],
  );

  /// Outer 1px Luminous Gradient Border Shell used uniformly on Bento cards.
  static BoxDecoration bentoRim({
    required Color accent,
    Color? secondary,
    bool hovered = false,
    double radius = LiquidRadius.card,
  }) {
    final sec = secondary ?? indigo;
    return BoxDecoration(
      borderRadius: BorderRadius.circular(radius),
      gradient: LinearGradient(
        begin: Alignment.topLeft,
        end: Alignment.bottomRight,
        colors: hovered
            ? [
                accent.withValues(alpha: 0.72),
                sec.withValues(alpha: 0.34),
                const Color(0x22FFFFFF),
                accent.withValues(alpha: 0.28),
              ]
            : [
                accent.withValues(alpha: 0.30),
                const Color(0x2294A3B8),
                const Color(0x10FFFFFF),
                sec.withValues(alpha: 0.16),
              ],
        stops: const [0.0, 0.35, 0.70, 1.0],
      ),
    );
  }

  /// Inner Frosted Obsidian Bento Surface paired inside [bentoRim].
  static BoxDecoration bentoSurface({
    bool hovered = false,
    double radius = LiquidRadius.card - 1.0,
  }) {
    return BoxDecoration(
      borderRadius: BorderRadius.circular(radius),
      gradient: LinearGradient(
        begin: Alignment.topLeft,
        end: Alignment.bottomRight,
        colors: hovered
            ? const [cardHoverTop, cardHoverBottom]
            : const [cardTop, cardBottom],
      ),
    );
  }

  /// Fast GPU-friendly glass card decoration (no expensive BackdropFilter blur).
  static BoxDecoration glassCard({
    double radius = LiquidRadius.card,
    bool highlighted = false,
    Color? borderColor,
  }) {
    return BoxDecoration(
      borderRadius: BorderRadius.circular(radius),
      gradient: LinearGradient(
        begin: Alignment.topLeft,
        end: Alignment.bottomRight,
        colors: highlighted
            ? const [cardHoverTop, cardHoverBottom]
            : const [cardTop, cardBottom],
      ),
      border: Border.all(
        color: borderColor ??
            (highlighted
                ? cyan.withValues(alpha: 0.48)
                : borderSubtle),
        width: highlighted ? 1.2 : 1.0,
      ),
      boxShadow: highlighted
          ? [
              BoxShadow(
                color: cyan.withValues(alpha: 0.12),
                blurRadius: 14,
                offset: const Offset(0, 6),
              ),
            ]
          : null,
    );
  }
}

/// Strict 4-step corner radius scale across the entire site.
class LiquidRadius {
  LiquidRadius._();

  static const double card = 20.0;
  static const double inner = 14.0;
  static const double chip = 8.0;
  static const double pill = 999.0;
}

/// Strict unified layout container & section vertical rhythm.
class LiquidSpacing {
  LiquidSpacing._();

  static const double maxContentWidth = 1180.0;
  static const double sectionVerticalDesktop = 88.0;
  static const double sectionVerticalMobile = 48.0;
  static const double headerGapDesktop = 38.0;
  static const double headerGapMobile = 22.0;
  static const double gridGap = 20.0;
}

/// Strict Typography Scale — ZERO unreadable sub-11px fonts anywhere on site.
class LiquidType {
  LiquidType._();

  static TextStyle eyebrow({Color color = LiquidColors.cyan}) => TextStyle(
        fontSize: 11.5,
        fontWeight: FontWeight.w600,
        letterSpacing: 2.0,
        color: color,
        fontFeatures: const [FontFeature.tabularFigures()],
      );

  static TextStyle sectionTitle({required bool isDesktop}) => TextStyle(
        fontSize: isDesktop ? 44.0 : 28.0,
        fontWeight: FontWeight.w700,
        letterSpacing: isDesktop ? -1.3 : -0.9,
        height: 1.12,
        color: LiquidColors.textPrimary,
      );

  static TextStyle cardTitleLg({required bool isWide}) => TextStyle(
        fontSize: isWide ? 24.0 : 20.0,
        fontWeight: FontWeight.w700,
        letterSpacing: -0.5,
        height: 1.2,
        color: LiquidColors.textPrimary,
      );

  static const TextStyle cardTitle = TextStyle(
    fontSize: 18.0,
    fontWeight: FontWeight.w700,
    letterSpacing: -0.35,
    height: 1.24,
    color: LiquidColors.textPrimary,
  );

  static const TextStyle bodyLg = TextStyle(
    fontSize: 15.0,
    fontWeight: FontWeight.w400,
    height: 1.65,
    color: LiquidColors.textSecondary,
  );

  static const TextStyle body = TextStyle(
    fontSize: 14.0,
    fontWeight: FontWeight.w400,
    height: 1.62,
    color: LiquidColors.textSecondary,
  );

  static const TextStyle bodyMuted = TextStyle(
    fontSize: 14.0,
    fontWeight: FontWeight.w400,
    height: 1.62,
    color: LiquidColors.textMuted,
  );

  static const TextStyle bodySm = TextStyle(
    fontSize: 13.0,
    fontWeight: FontWeight.w400,
    height: 1.55,
    color: LiquidColors.textSecondary,
  );

  static TextStyle chip({Color color = LiquidColors.textSecondary}) => TextStyle(
        fontSize: 11.5,
        fontWeight: FontWeight.w500,
        color: color,
      );

  static TextStyle micro({Color color = LiquidColors.textMuted}) => TextStyle(
        fontSize: 11.0,
        fontWeight: FontWeight.w600,
        letterSpacing: 1.1,
        color: color,
        fontFeatures: const [FontFeature.tabularFigures()],
      );
}

class LiquidTheme {
  LiquidTheme._();

  static ThemeData build() {
    return ThemeData(
      useMaterial3: true,
      brightness: Brightness.dark,
      fontFamily: 'Poppins',
      scaffoldBackgroundColor: LiquidColors.abyss,
      colorScheme: const ColorScheme.dark(
        primary: LiquidColors.cyan,
        secondary: LiquidColors.indigo,
        surface: LiquidColors.surface,
      ),
      textTheme: const TextTheme(
        displayLarge: TextStyle(
          color: LiquidColors.textPrimary,
          fontWeight: FontWeight.w700,
          letterSpacing: -1.5,
          height: 1.08,
        ),
        headlineLarge: TextStyle(
          color: LiquidColors.textPrimary,
          fontWeight: FontWeight.w700,
          letterSpacing: -0.9,
          height: 1.15,
        ),
        titleLarge: TextStyle(
          color: LiquidColors.textPrimary,
          fontWeight: FontWeight.w600,
          letterSpacing: -0.3,
        ),
        bodyLarge: LiquidType.bodyLg,
        bodyMedium: LiquidType.bodyMuted,
      ),
    );
  }
}

class LiquidBreakpoints {
  LiquidBreakpoints._();

  static bool isMobile(BuildContext context) =>
      MediaQuery.sizeOf(context).width <= 760;

  static bool isTablet(BuildContext context) {
    final w = MediaQuery.sizeOf(context).width;
    return w > 760 && w < 1080;
  }

  static bool isDesktop(BuildContext context) =>
      MediaQuery.sizeOf(context).width >= 1080;

  static double horizontalPadding(BuildContext context) {
    final w = MediaQuery.sizeOf(context).width;
    if (w < 600) return 18;
    if (w < 1080) return 32;
    return 48;
  }
}

class GradientText extends StatelessWidget {
  final String text;
  final TextStyle style;
  final Gradient gradient;
  final TextAlign? textAlign;

  const GradientText(
    this.text, {
    super.key,
    required this.style,
    this.gradient = LiquidColors.textHighlightGradient,
    this.textAlign,
  });

  @override
  Widget build(BuildContext context) {
    // On mobile skip ShaderMask offscreen saveLayer FBO for zero-jank scrolling
    if (MediaQuery.sizeOf(context).width <= 760) {
      return Text(
        text,
        style: style.copyWith(color: const Color(0xFF67E8F9)),
        textAlign: textAlign,
      );
    }
    return RepaintBoundary(
      child: ShaderMask(
        blendMode: BlendMode.srcIn,
        shaderCallback: (bounds) => gradient.createShader(
          Rect.fromLTWH(0, 0, bounds.width, bounds.height),
        ),
        child: Text(text, style: style, textAlign: textAlign),
      ),
    );
  }
}

/// Zero-lag WCAG-compliant interactive control providing:
/// - Proper ARIA `role="button"` + label + selected state via [Semantics]
/// - Full keyboard Tab focus & Enter/Space activation via [FocusableActionDetector]
/// - Crisp high-contrast keyboard focus ring without Material ripple bloat.
class AccessibleTap extends StatefulWidget {
  final VoidCallback? onTap;
  final String label;
  final bool selected;
  final double focusRadius;
  final ValueChanged<bool>? onHover;
  final Widget child;

  const AccessibleTap({
    super.key,
    required this.label,
    required this.child,
    this.onTap,
    this.selected = false,
    this.focusRadius = LiquidRadius.inner,
    this.onHover,
  });

  @override
  State<AccessibleTap> createState() => _AccessibleTapState();
}

class _AccessibleTapState extends State<AccessibleTap> {
  bool _focused = false;

  @override
  Widget build(BuildContext context) {
    final enabled = widget.onTap != null;
    return Semantics(
      button: true,
      enabled: enabled,
      selected: widget.selected,
      label: widget.label,
      onTap: widget.onTap,
      excludeSemantics: true,
      child: FocusableActionDetector(
        enabled: enabled,
        mouseCursor:
            enabled ? SystemMouseCursors.click : MouseCursor.defer,
        onShowFocusHighlight: (v) {
          if (_focused != v) setState(() => _focused = v);
        },
        onShowHoverHighlight: widget.onHover,
        actions: enabled
            ? <Type, Action<Intent>>{
                ActivateIntent: CallbackAction<ActivateIntent>(
                  onInvoke: (_) {
                    widget.onTap?.call();
                    return null;
                  },
                ),
                ButtonActivateIntent: CallbackAction<ButtonActivateIntent>(
                  onInvoke: (_) {
                    widget.onTap?.call();
                    return null;
                  },
                ),
              }
            : const <Type, Action<Intent>>{},
        child: GestureDetector(
          behavior: HitTestBehavior.opaque,
          onTap: widget.onTap,
          child: DecoratedBox(
            position: DecorationPosition.foreground,
            decoration: _focused
                ? BoxDecoration(
                    borderRadius: BorderRadius.circular(widget.focusRadius),
                    border: Border.all(
                      color: LiquidColors.cyan,
                      width: 2.0,
                    ),
                  )
                : const BoxDecoration(),
            child: widget.child,
          ),
        ),
      ),
    );
  }
}
