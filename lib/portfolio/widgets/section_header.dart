import 'package:flutter/material.dart';
import '../theme/liquid_theme.dart';

/// Unified Editorial Section Header shared identically across ALL 6 sections
/// (`01 About`, `02 Services`, `03 Expertise`, `04 Experience`, `05 Projects`,
/// `06 Contact`) for strict typography, alignment, and layout consistency.
class SectionHeader extends StatelessWidget {
  final String tag;
  final String titlePrefix;
  final String titleHighlight;
  final String? subtitle;
  final Widget? trailing;

  const SectionHeader({
    super.key,
    required this.tag,
    required this.titlePrefix,
    required this.titleHighlight,
    this.subtitle,
    this.trailing,
  });

  @override
  Widget build(BuildContext context) {
    final isDesktop = MediaQuery.sizeOf(context).width >= 940;
    final titleStyle = LiquidType.sectionTitle(isDesktop: isDesktop);

    final titleBlock = Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              width: 24,
              height: 2.0,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(2),
                gradient: LiquidColors.liquidAccentGradient,
              ),
            ),
            const SizedBox(width: 10),
            Text(
              tag.toUpperCase(),
              style: LiquidType.eyebrow(),
            ),
          ],
        ),
        const SizedBox(height: 14),
        Wrap(
          crossAxisAlignment: WrapCrossAlignment.center,
          children: [
            Text('$titlePrefix ', style: titleStyle),
            GradientText(titleHighlight, style: titleStyle),
          ],
        ),
        if (subtitle != null) ...[
          const SizedBox(height: 12),
          ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 600),
            child: Text(
              subtitle!,
              style: LiquidType.bodyLg.copyWith(color: LiquidColors.textMuted),
            ),
          ),
        ],
      ],
    );

    if (trailing == null) return titleBlock;

    if (!isDesktop) {
      return Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          titleBlock,
          const SizedBox(height: 18),
          trailing!,
        ],
      );
    }

    return Row(
      crossAxisAlignment: CrossAxisAlignment.end,
      children: [
        Expanded(child: titleBlock),
        const SizedBox(width: 32),
        trailing!,
      ],
    );
  }
}
