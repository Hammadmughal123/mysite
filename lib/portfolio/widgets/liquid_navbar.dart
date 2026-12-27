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
                                letterSpacing: 1.1,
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

                  // Resume CTA (full pill on desktop/tablet, sleek CV pill on mobile)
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
                              size: 15,
                            ),
                            SizedBox(width: 4),
                            Text(
                              'CV',
                              style: TextStyle(
                                fontSize: 12,
                                fontWeight: FontWeight.w800,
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
                      label: 'Open navigation menu',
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
      backgroundColor: const Color(0xF5070D1B),
      child: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Container(
                    width: 40,
                    height: 40,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(12),
                      gradient: LiquidColors.liquidAccentGradient,
                    ),
                    alignment: Alignment.center,
                    child: const Text(
                      'HR',
                      style: TextStyle(
                        color: LiquidColors.abyss,
                        fontWeight: FontWeight.w800,
                      ),
                    ),
                  ),
                  const SizedBox(width: 12),
                  const Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Hammad Ramzan',
                          style: TextStyle(
                            fontSize: 15,
                            fontWeight: FontWeight.w700,
                            color: Colors.white,
                          ),
                        ),
                        Text(
                          'Mobile Developer',
                          style: TextStyle(
                            fontSize: 12,
                            color: LiquidColors.cyan,
                          ),
                        ),
                      ],
                    ),
                  ),
                  IconButton(
                    onPressed: () => Navigator.of(context).pop(),
                    icon: const Icon(Icons.close_rounded, color: Colors.white70),
                  ),
                ],
              ),
              const SizedBox(height: 24),
              const Divider(color: Color(0x1F94A3B8)),
              const SizedBox(height: 12),
              Expanded(
                child: ListView.separated(
                  itemCount: kPortfolioNavItems.length,
                  separatorBuilder: (_, __) => const SizedBox(height: 6),
                  itemBuilder: (context, i) {
                    final item = kPortfolioNavItems[i];
                    final selected = i == activeIndex;
                    return ListTile(
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(14),
                      ),
                      tileColor: selected
                          ? LiquidColors.cyan.withValues(alpha: 0.14)
                          : Colors.transparent,
                      leading: Icon(
                        item.icon,
                        size: 20,
                        color: selected
                            ? LiquidColors.cyan
                            : LiquidColors.textMuted,
                      ),
                      title: Text(
                        item.label,
                        style: TextStyle(
                          fontSize: 14,
                          fontWeight:
                              selected ? FontWeight.w600 : FontWeight.w500,
                          color: selected
                              ? LiquidColors.cyan
                              : LiquidColors.textPrimary,
                        ),
                      ),
                      onTap: () {
                        Navigator.of(context).pop();
                        onSelect(i);
                      },
                    );
                  },
                ),
              ),
              const SizedBox(height: 12),
              SizedBox(
                width: double.infinity,
                child: ElevatedButton.icon(
                  onPressed: () {
                    Navigator.of(context).pop();
                    downloadCV();
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: LiquidColors.cyan,
                    foregroundColor: LiquidColors.abyss,
                    padding: const EdgeInsets.symmetric(vertical: 14),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(14),
                    ),
                  ),
                  icon: const Icon(Icons.download_rounded, size: 18),
                  label: const Text(
                    'Download CV',
                    style: TextStyle(fontWeight: FontWeight.w700),
                  ),
                ),
              ),
              const SizedBox(height: 14),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  AccessibleTap(
                    label: 'Open GitHub',
                    focusRadius: 10,
                    onTap: () => launchUrl(
                      Uri.parse(PortfolioData.githubUrl),
                      mode: LaunchMode.externalApplication,
                    ),
                    child: Container(
                      width: 42,
                      height: 42,
                      alignment: Alignment.center,
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(10),
                        color: Colors.white.withValues(alpha: 0.05),
                        border: Border.all(color: LiquidColors.borderSubtle),
                      ),
                      child: BrandIcons.github(
                        size: 17,
                        color: LiquidColors.textSecondary,
                      ),
                    ),
                  ),
                  const SizedBox(width: 10),
                  AccessibleTap(
                    label: 'Open LinkedIn',
                    focusRadius: 10,
                    onTap: () => launchUrl(
                      Uri.parse(PortfolioData.linkedinUrl),
                      mode: LaunchMode.externalApplication,
                    ),
                    child: Container(
                      width: 42,
                      height: 42,
                      alignment: Alignment.center,
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(10),
                        color: Colors.white.withValues(alpha: 0.05),
                        border: Border.all(color: LiquidColors.borderSubtle),
                      ),
                      child: BrandIcons.linkedin(
                        size: 16,
                        color: LiquidColors.textSecondary,
                      ),
                    ),
                  ),
                  const SizedBox(width: 10),
                  AccessibleTap(
                    label: 'Chat on WhatsApp',
                    focusRadius: 10,
                    onTap: () => launchUrl(
                      Uri.parse(PortfolioData.whatsappUrl),
                      mode: LaunchMode.externalApplication,
                    ),
                    child: Container(
                      width: 42,
                      height: 42,
                      alignment: Alignment.center,
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(10),
                        color: LiquidColors.emerald.withValues(alpha: 0.14),
                        border: Border.all(
                          color: LiquidColors.emerald.withValues(alpha: 0.40),
                        ),
                      ),
                      child: const Icon(
                        Icons.chat_rounded,
                        size: 17,
                        color: LiquidColors.emerald,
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

/// Dashing iOS / Linear-grade Floating Mobile Bottom Dock (<= 760px).
/// Zero BackdropFilter blur, zero AnimationController tickers -> locked 60fps
/// on every mobile browser while delivering instant thumb-zone navigation +
/// 1-tap WhatsApp chat.
class LiquidMobileBottomDock extends StatelessWidget {
  final int activeIndex;
  final ValueChanged<int> onSelect;

  const LiquidMobileBottomDock({
    super.key,
    required this.activeIndex,
    required this.onSelect,
  });

  @override
  Widget build(BuildContext context) {
    final bool isHome = activeIndex <= 1;
    final bool isServices = activeIndex >= 2 && activeIndex <= 4;
    final bool isWorks = activeIndex == 5;
    final bool isContact = activeIndex == 6;

    return RepaintBoundary(
      child: SafeArea(
        top: false,
        child: Padding(
          padding: const EdgeInsets.fromLTRB(14, 0, 14, 10),
          child: Center(
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 420),
              child: Container(
                padding: const EdgeInsets.all(1.1),
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(22),
                  gradient: LinearGradient(
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                    colors: [
                      LiquidColors.cyan.withValues(alpha: 0.42),
                      Colors.white.withValues(alpha: 0.16),
                      LiquidColors.indigo.withValues(alpha: 0.28),
                    ],
                  ),
                ),
                child: Container(
                  height: 60,
                  padding: const EdgeInsets.symmetric(horizontal: 6),
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(21),
                    color: const Color(0xF5070E1E),
                  ),
                  child: Row(
                    children: [
                      Expanded(
                        child: _DockNavItem(
                          icon: Icons.home_rounded,
                          label: 'Home',
                          selected: isHome,
                          onTap: () => onSelect(0),
                        ),
                      ),
                      Expanded(
                        child: _DockNavItem(
                          icon: Icons.grid_view_rounded,
                          label: 'Services',
                          selected: isServices,
                          onTap: () => onSelect(2),
                        ),
                      ),
                      Expanded(
                        child: _DockNavItem(
                          icon: Icons.layers_rounded,
                          label: 'Works',
                          selected: isWorks,
                          onTap: () => onSelect(5),
                        ),
                      ),
                      Expanded(
                        child: _DockNavItem(
                          icon: Icons.send_rounded,
                          label: 'Contact',
                          selected: isContact,
                          onTap: () => onSelect(6),
                        ),
                      ),
                      Container(
                        width: 1,
                        height: 26,
                        margin: const EdgeInsets.symmetric(horizontal: 5),
                        color: Colors.white.withValues(alpha: 0.10),
                      ),
                      AccessibleTap(
                        label: 'Chat with Hammad on WhatsApp',
                        focusRadius: 15,
                        onTap: () => launchUrl(
                          Uri.parse(PortfolioData.whatsappUrl),
                          mode: LaunchMode.externalApplication,
                        ),
                        child: Container(
                          width: 44,
                          height: 44,
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(15),
                            gradient: const LinearGradient(
                              begin: Alignment.topLeft,
                              end: Alignment.bottomRight,
                              colors: [Color(0xFF34D399), Color(0xFF14B8A6)],
                            ),
                          ),
                          child: const Icon(
                            Icons.chat_rounded,
                            color: LiquidColors.abyss,
                            size: 20,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class _DockNavItem extends StatelessWidget {
  final IconData icon;
  final String label;
  final bool selected;
  final VoidCallback onTap;

  const _DockNavItem({
    required this.icon,
    required this.label,
    required this.selected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return AccessibleTap(
      label: 'Jump to $label',
      selected: selected,
      focusRadius: 14,
      onTap: onTap,
      child: Container(
        height: 46,
        margin: const EdgeInsets.symmetric(horizontal: 2),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(14),
          color: selected
              ? LiquidColors.cyan.withValues(alpha: 0.16)
              : Colors.transparent,
          border: Border.all(
            color: selected
                ? LiquidColors.cyan.withValues(alpha: 0.42)
                : Colors.transparent,
          ),
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              icon,
              size: 18,
              color: selected ? LiquidColors.cyan : LiquidColors.textMuted,
            ),
            const SizedBox(height: 2),
            Text(
              label,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: TextStyle(
                fontSize: 11,
                fontWeight: selected ? FontWeight.w700 : FontWeight.w500,
                color: selected ? LiquidColors.cyan : LiquidColors.textMuted,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
