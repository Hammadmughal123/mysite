import 'package:flutter/material.dart';

class LiquidColors {
  LiquidColors._();

  static const Color abyss = Color(0xFF030712);
  static const Color surface = Color(0xFF0B1222);
  static const Color surfaceElevated = Color(0xFF111C33);
  static const Color cyan = Color(0xFF22D3EE);
  static const Color sky = Color(0xFF38BDF8);
  static const Color indigo = Color(0xFF6366F1);
  static const Color violet = Color(0xFF8B5CF6);
  static const Color emerald = Color(0xFF34D399);
  static const Color textPrimary = Color(0xFFF8FAFC);
  static const Color textSecondary = Color(0xFFCBD5E1);
  static const Color textMuted = Color(0xFF94A3B8);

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

  /// Fast GPU-friendly glass card decoration (no expensive BackdropFilter blur).
  static BoxDecoration glassCard({
    double radius = 24,
    bool highlighted = false,
    Color? borderColor,
  }) {
    return BoxDecoration(
      borderRadius: BorderRadius.circular(radius),
      gradient: LinearGradient(
        begin: Alignment.topLeft,
        end: Alignment.bottomRight,
        colors: highlighted
            ? [
                const Color(0xBD0D2038),
                const Color(0xAD071324),
              ]
            : [
                const Color(0x9E0A1B30),
                const Color(0x8C051020),
              ],
      ),
      border: Border.all(
        color: borderColor ??
            (highlighted
                ? cyan.withValues(alpha: 0.48)
                : const Color(0x2E7DD3FC)),
        width: highlighted ? 1.3 : 1.0,
      ),
      boxShadow: [
        BoxShadow(
          color: highlighted
              ? cyan.withValues(alpha: 0.14)
              : Colors.black.withValues(alpha: 0.30),
          blurRadius: highlighted ? 16 : 10,
          offset: const Offset(0, 6),
        ),
      ],
    );
  }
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
        bodyLarge: TextStyle(
          color: LiquidColors.textSecondary,
          height: 1.65,
        ),
        bodyMedium: TextStyle(
          color: LiquidColors.textMuted,
          height: 1.6,
        ),
      ),
    );
  }
}

class LiquidBreakpoints {
  LiquidBreakpoints._();

  static bool isMobile(BuildContext context) =>
      MediaQuery.sizeOf(context).width < 720;

  static bool isTablet(BuildContext context) {
    final w = MediaQuery.sizeOf(context).width;
    return w >= 720 && w < 1080;
  }

  static bool isDesktop(BuildContext context) =>
      MediaQuery.sizeOf(context).width >= 1080;

  static double horizontalPadding(BuildContext context) {
    final w = MediaQuery.sizeOf(context).width;
    if (w < 600) return 20;
    if (w < 1080) return 36;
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
    if (MediaQuery.sizeOf(context).width < 720) {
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
