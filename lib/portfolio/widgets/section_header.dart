import 'package:flutter/material.dart';
import '../theme/liquid_theme.dart';

class SectionHeader extends StatelessWidget {
  final String tag;
  final String titlePrefix;
  final String titleHighlight;
  final String? subtitle;
  final bool centered;

  const SectionHeader({
    super.key,
    required this.tag,
    required this.titlePrefix,
    required this.titleHighlight,
    this.subtitle,
    this.centered = false,
  });

  @override
  Widget build(BuildContext context) {
    final isMobile = LiquidBreakpoints.isMobile(context);
    final titleSize = isMobile ? 30.0 : 44.0;

    return Column(
      crossAxisAlignment:
          centered ? CrossAxisAlignment.center : CrossAxisAlignment.start,
      children: [
        Text(
          tag.toUpperCase(),
          style: const TextStyle(
            fontSize: 12,
            fontWeight: FontWeight.w600,
            letterSpacing: 2.2,
            color: LiquidColors.cyan,
          ),
        ),
        const SizedBox(height: 10),
        Wrap(
          alignment: centered ? WrapAlignment.center : WrapAlignment.start,
          crossAxisAlignment: WrapCrossAlignment.center,
          children: [
            Text(
              '$titlePrefix ',
              style: TextStyle(
                fontSize: titleSize,
                fontWeight: FontWeight.w700,
                letterSpacing: -1.0,
                height: 1.15,
                color: LiquidColors.textPrimary,
              ),
            ),
            GradientText(
              titleHighlight,
              style: TextStyle(
                fontSize: titleSize,
                fontWeight: FontWeight.w700,
                letterSpacing: -1.0,
                height: 1.15,
              ),
            ),
          ],
        ),
        if (subtitle != null) ...[
          const SizedBox(height: 12),
          ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 620),
            child: Text(
              subtitle!,
              textAlign: centered ? TextAlign.center : TextAlign.start,
              style: TextStyle(
                fontSize: isMobile ? 14 : 15.5,
                height: 1.65,
                color: LiquidColors.textMuted,
              ),
            ),
          ),
        ],
      ],
    );
  }
}
