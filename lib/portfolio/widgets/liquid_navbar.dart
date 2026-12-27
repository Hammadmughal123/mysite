import 'package:flutter/material.dart';
import 'package:mysite/app/utils/cv/download_cv.dart';
import 'package:url_launcher/url_launcher.dart';
import '../data/portfolio_data.dart';
import '../theme/liquid_theme.dart';
import 'brand_icons.dart';

class NavDestination {
  final String label;
  final IconData icon;
  const NavDestination({required this.label, required this.icon});
}

const List<NavDestination> kPortfolioNavItems = [
  NavDestination(label: 'Home', icon: Icons.home_rounded),
  NavDestination(label: 'About', icon: Icons.person_rounded),
  NavDestination(label: 'Services', icon: Icons.design_services_rounded),
  NavDestination(label: 'Expertise', icon: Icons.memory_rounded),
  NavDestination(label: 'Experience', icon: Icons.work_history_rounded),
  NavDestination(label: 'Works', icon: Icons.apps_rounded),
  NavDestination(label: 'Contact', icon: Icons.send_rounded),
];

class LiquidNavbar extends StatelessWidget {
  final int activeIndex;
  final bool scrolled;
  final ValueChanged<int> onSelect;
  final VoidCallback onOpenDrawer;

  const LiquidNavbar({
    super.key,
    required this.activeIndex,
    required this.scrolled,
    required this.onSelect,
    required this.onOpenDrawer,
  });

  @override
  Widget build(BuildContext context) {
    final isDesktop = LiquidBreakpoints.isDesktop(context);
    final isMobile = LiquidBreakpoints.isMobile(context);

    return SafeArea(
      bottom: false,
      child: Padding(
        padding: EdgeInsets.fromLTRB(
          isMobile ? 14 : 24,
          12,
          isMobile ? 14 : 24,
          0,
        ),
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(
              maxWidth: LiquidSpacing.maxContentWidth,
            ),
            child: Container(
              padding: EdgeInsets.symmetric(
                horizontal: isMobile ? 12 : 20,
                vertical: isMobile ? 8 : 10,
              ),
              decoration: LiquidColors.glassCard(
                radius: isMobile ? 16 : LiquidRadius.inner + 4,
                highlighted: scrolled,
              ),
              child: Row(
                children: [
                  // Brand Logo
                  AccessibleTap(
                    label: 'Hammad.dev Home',
                    focusRadius: 12,
                    onTap: () => onSelect(0),
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Container(
                          width: isMobile ? 34 : 36,
                          height: isMobile ? 34 : 36,
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(10),
                            gradient: LiquidColors.liquidAccentGradient,
                            boxShadow: isMobile
                                ? null
                                : [
                                    BoxShadow(
                                      color: LiquidColors.cyan
                                          .withValues(alpha: 0.35),
                                      blurRadius: 14,
                                      offset: const Offset(0, 4),
                                    ),
                                  ],
                          ),
                          alignment: Alignment.center,
                          child: const Text(
                            'HR',
                            style: TextStyle(
                              color: LiquidColors.abyss,
                              fontWeight: FontWeight.w800,
                              fontSize: 13,
                              letterSpacing: -0.3,
                            ),
                          ),
                        ),
                        const SizedBox(width: 10),
                        Column(
                          mainAxisSize: MainAxisSize.min,
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            RichText(
                              text: const TextSpan(
                                style: TextStyle(
                                  fontFamily: 'Poppins',
                                  fontSize: 14,
                                  fontWeight: FontWeight.w700,
                                  color: Colors.white,
                                ),
                                children: [
                                  TextSpan(text: 'Hammad'),
                                  TextSpan(
                                    text: '.dev',
                                    style: TextStyle(color: LiquidColors.cyan),
                                  ),
                                ],
                              ),
                            ),
                            const Text(
                              'MOBILE ARCHITECT',
                              style: TextStyle(
                                fontSize: 11,
                                fontWeight: FontWeight.w600,
                                letterSpacing: 1.0,
                                color: LiquidColors.textMuted,
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),

                  const Spacer(),

                  // Desktop Nav Links
                  if (isDesktop)
                    Row(
                      mainAxisSize: MainAxisSize.min,
                      children: List.generate(kPortfolioNavItems.length, (i) {
                        final selected = i == activeIndex;
                        return Padding(
                          padding: const EdgeInsets.symmetric(horizontal: 2),
                          child: _NavPillButton(
                            label: kPortfolioNavItems[i].label,
                            selected: selected,
                            onTap: () => onSelect(i),
                          ),
                        );
                      }),
                    ),

                  if (isDesktop) const Spacer(),

                  // Resume CTA (desktop + sleek compact Resume pill on mobile)
                  if (!isMobile)
                    _GradientPillCTA(
                      label: 'Resume',
                      icon: Icons.download_rounded,
                      onTap: () => downloadCV(),
                    )
                  else
                    AccessibleTap(
                      label: 'Download Resume',
                      focusRadius: 10,
                      onTap: () => downloadCV(),
                      child: Container(
                        height: 36,
                        padding: const EdgeInsets.symmetric(horizontal: 11),
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(10),
                          gradient: LiquidColors.liquidAccentGradient,
                        ),
                        child: const Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Icon(
                              Icons.download_rounded,
                              color: LiquidColors.abyss,
                              size: 14,
                            ),
                            SizedBox(width: 5),
                            Text(
                              'Resume',
                              style: TextStyle(
                                fontSize: 12,
                                fontWeight: FontWeight.w700,
                                color: LiquidColors.abyss,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),

                  if (!isDesktop) ...[
                    const SizedBox(width: 8),
                    AccessibleTap(
                      label: 'Open sidebar menu',
                      focusRadius: 10,
                      onTap: onOpenDrawer,
                      child: Container(
                        width: 36,
                        height: 36,
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(10),
                          color: Colors.white.withValues(alpha: 0.06),
                          border: Border.all(
                            color: Colors.white.withValues(alpha: 0.14),
                          ),
                        ),
                        child: const Icon(
                          Icons.menu_rounded,
                          color: Colors.white,
                          size: 19,
                        ),
                      ),
                    ),
                  ],
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class _NavPillButton extends StatefulWidget {
  final String label;
  final bool selected;
  final VoidCallback onTap;

  const _NavPillButton({
    required this.label,
    required this.selected,
    required this.onTap,
  });

  @override
  State<_NavPillButton> createState() => _NavPillButtonState();
}

class _NavPillButtonState extends State<_NavPillButton> {
  bool _hover = false;

  @override
  Widget build(BuildContext context) {
    final active = widget.selected;
    return AccessibleTap(
      label: 'Navigate to ${widget.label}',
      selected: active,
      focusRadius: 12,
      onHover: (v) => setState(() => _hover = v),
      onTap: widget.onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(12),
          color: active
              ? LiquidColors.cyan.withValues(alpha: 0.16)
              : (_hover
                  ? Colors.white.withValues(alpha: 0.07)
                  : Colors.transparent),
          border: Border.all(
            color: active
                ? LiquidColors.cyan.withValues(alpha: 0.42)
                : Colors.transparent,
          ),
        ),
        child: Text(
          widget.label,
          style: TextStyle(
            fontSize: 12.5,
            fontWeight: active ? FontWeight.w600 : FontWeight.w500,
            color: active
                ? LiquidColors.cyan
                : (_hover ? Colors.white : LiquidColors.textSecondary),
          ),
        ),
      ),
    );
  }
}

class _GradientPillCTA extends StatefulWidget {
  final String label;
  final IconData icon;
  final VoidCallback onTap;

  const _GradientPillCTA({
    required this.label,
    required this.icon,
    required this.onTap,
  });

  @override
  State<_GradientPillCTA> createState() => _GradientPillCTAState();
}

class _GradientPillCTAState extends State<_GradientPillCTA> {
  bool _hover = false;

  @override
  Widget build(BuildContext context) {
    return AccessibleTap(
      label: 'Download ${widget.label}',
      focusRadius: 12,
      onHover: (v) => setState(() => _hover = v),
      onTap: widget.onTap,
      child: Transform.translate(
        offset: Offset(0, _hover ? -1.5 : 0.0),
        child: Container(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 9),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(12),
            gradient: LiquidColors.liquidAccentGradient,
          ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(widget.icon, size: 15, color: LiquidColors.abyss),
              const SizedBox(width: 6),
              Text(
                widget.label,
                style: const TextStyle(
                  fontSize: 12.5,
                  fontWeight: FontWeight.w700,
                  color: LiquidColors.abyss,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

/// Dashing Dark-Space Mobile Sidebar Drawer with live portrait identity card,
/// numbered section navigation, gradient Download Resume button, and social links.
class LiquidMobileDrawer extends StatelessWidget {
  final int activeIndex;
  final ValueChanged<int> onSelect;

  const LiquidMobileDrawer({
    super.key,
    required this.activeIndex,
    required this.onSelect,
  });

  @override
  Widget build(BuildContext context) {
    return Drawer(
      width: 300,
      backgroundColor: const Color(0xFA050B17),
      child: SafeArea(
        child: Padding(
          padding: const EdgeInsets.fromLTRB(18, 16, 18, 18),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Dashing Profile Header inside Sidebar
              Container(
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(16),
                  gradient: const LinearGradient(
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                    colors: [Color(0xE00C1830), Color(0xDC060D1D)],
                  ),
                  border: Border.all(
                    color: LiquidColors.cyan.withValues(alpha: 0.28),
                  ),
                ),
                child: Row(
                  children: [
                    SizedBox(
                      width: 48,
                      height: 48,
                      child: Stack(
                        clipBehavior: Clip.none,
                        children: [
                          Container(
                            width: 46,
                            height: 46,
                            padding: const EdgeInsets.all(1.5),
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(13),
                              gradient: LiquidColors.liquidAccentGradient,
                            ),
                            child: ClipRRect(
                              borderRadius: BorderRadius.circular(11.5),
                              clipBehavior: Clip.hardEdge,
                              child: Image.asset(
                                PortfolioData.heroPortrait,
                                semanticLabel: 'Hammad Ramzan portrait',
                                fit: BoxFit.cover,
                                alignment: const Alignment(0, -0.25),
                                cacheWidth: 140,
                                filterQuality: FilterQuality.low,
                              ),
                            ),
                          ),
                          Positioned(
                            right: 0,
                            bottom: 0,
                            child: Container(
                              width: 11,
                              height: 11,
                              decoration: BoxDecoration(
                                shape: BoxShape.circle,
                                color: LiquidColors.emerald,
                                border: Border.all(
                                  color: const Color(0xFF071022),
                                  width: 2,
                                ),
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(width: 12),
                    const Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            PortfolioData.name,
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: TextStyle(
                              fontSize: 15,
                              fontWeight: FontWeight.w700,
                              color: Colors.white,
                            ),
                          ),
                          SizedBox(height: 2),
                          Text(
                            'Flutter · Swift · Kotlin',
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: TextStyle(
                              fontSize: 11.5,
                              fontWeight: FontWeight.w600,
                              color: LiquidColors.cyan,
                            ),
                          ),
                        ],
                      ),
                    ),
                    AccessibleTap(
                      label: 'Close sidebar',
                      focusRadius: 10,
                      onTap: () => Navigator.of(context).pop(),
                      child: Container(
                        width: 32,
                        height: 32,
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(9),
                          color: Colors.white.withValues(alpha: 0.06),
                        ),
                        child: const Icon(
                          Icons.close_rounded,
                          color: Colors.white70,
                          size: 18,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 18),
              Padding(
                padding: const EdgeInsets.only(left: 4, bottom: 8),
                child: Text(
                  'NAVIGATION',
                  style: LiquidType.micro(color: LiquidColors.textMuted),
                ),
              ),
              Expanded(
                child: ListView.separated(
                  itemCount: kPortfolioNavItems.length,
                  separatorBuilder: (_, __) => const SizedBox(height: 5),
                  itemBuilder: (context, i) {
                    final item = kPortfolioNavItems[i];
                    final selected = i == activeIndex;
                    return AccessibleTap(
                      label: 'Navigate to ${item.label}',
                      selected: selected,
                      focusRadius: 13,
                      onTap: () {
                        Navigator.of(context).pop();
                        onSelect(i);
                      },
                      child: Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 12,
                          vertical: 11,
                        ),
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(13),
                          color: selected
                              ? LiquidColors.cyan.withValues(alpha: 0.14)
                              : Colors.transparent,
                          border: Border.all(
                            color: selected
                                ? LiquidColors.cyan.withValues(alpha: 0.40)
                                : Colors.transparent,
                          ),
                        ),
                        child: Row(
                          children: [
                            Container(
                              width: 3,
                              height: 18,
                              decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(99),
                                color: selected
                                    ? LiquidColors.cyan
                                    : Colors.transparent,
                              ),
                            ),
                            const SizedBox(width: 10),
                            Icon(
                              item.icon,
                              size: 19,
                              color: selected
                                  ? LiquidColors.cyan
                                  : LiquidColors.textMuted,
                            ),
                            const SizedBox(width: 12),
                            Expanded(
                              child: Text(
                                item.label,
                                style: TextStyle(
                                  fontSize: 14,
                                  fontWeight: selected
                                      ? FontWeight.w700
                                      : FontWeight.w500,
                                  color: selected
                                      ? LiquidColors.cyan
                                      : LiquidColors.textPrimary,
                                ),
                              ),
                            ),
                            Text(
                              '0${i + 1}',
                              style: TextStyle(
                                fontSize: 11,
                                fontWeight: FontWeight.w600,
                                color: selected
                                    ? LiquidColors.cyan
                                    : LiquidColors.textMuted
                                        .withValues(alpha: 0.65),
                              ),
                            ),
                          ],
                        ),
                      ),
                    );
                  },
                ),
              ),
              const SizedBox(height: 12),
              AccessibleTap(
                label: 'Download Resume',
                focusRadius: 14,
                onTap: () {
                  Navigator.of(context).pop();
                  downloadCV();
                },
                child: Container(
                  width: double.infinity,
                  height: 48,
                  alignment: Alignment.center,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(14),
                    gradient: LiquidColors.liquidAccentGradient,
                  ),
                  child: const Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Icon(
                        Icons.download_rounded,
                        size: 18,
                        color: LiquidColors.abyss,
                      ),
                      SizedBox(width: 8),
                      Text(
                        'Download Resume',
                        style: TextStyle(
                          fontSize: 14,
                          fontWeight: FontWeight.w700,
                          color: LiquidColors.abyss,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 12),
              Row(
                children: [
                  Expanded(
                    child: AccessibleTap(
                      label: 'Open GitHub',
                      focusRadius: 11,
                      onTap: () => launchUrl(
                        Uri.parse(PortfolioData.githubUrl),
                        mode: LaunchMode.externalApplication,
                      ),
                      child: Container(
                        height: 42,
                        alignment: Alignment.center,
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(11),
                          color: Colors.white.withValues(alpha: 0.05),
                          border: Border.all(color: LiquidColors.borderSubtle),
                        ),
                        child: BrandIcons.github(
                          size: 17,
                          color: LiquidColors.textSecondary,
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(width: 8),
                  Expanded(
                    child: AccessibleTap(
                      label: 'Open LinkedIn',
                      focusRadius: 11,
                      onTap: () => launchUrl(
                        Uri.parse(PortfolioData.linkedinUrl),
                        mode: LaunchMode.externalApplication,
                      ),
                      child: Container(
                        height: 42,
                        alignment: Alignment.center,
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(11),
                          color: Colors.white.withValues(alpha: 0.05),
                          border: Border.all(color: LiquidColors.borderSubtle),
                        ),
                        child: BrandIcons.linkedin(
                          size: 16,
                          color: LiquidColors.textSecondary,
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(width: 8),
                  Expanded(
                    child: AccessibleTap(
                      label: 'Chat on WhatsApp',
                      focusRadius: 11,
                      onTap: () => launchUrl(
                        Uri.parse(PortfolioData.whatsappUrl),
                        mode: LaunchMode.externalApplication,
                      ),
                      child: Container(
                        height: 42,
                        alignment: Alignment.center,
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(11),
                          color: LiquidColors.emerald.withValues(alpha: 0.14),
                          border: Border.all(
                            color: LiquidColors.emerald.withValues(alpha: 0.40),
                          ),
                        ),
                        child: const Icon(
                          Icons.chat_rounded,
                          size: 18,
                          color: LiquidColors.emerald,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
