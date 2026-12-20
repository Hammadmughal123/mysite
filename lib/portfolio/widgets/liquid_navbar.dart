import 'package:flutter/material.dart';
import 'package:mysite/app/utils/cv/download_cv.dart';
import '../theme/liquid_theme.dart';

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
            constraints: const BoxConstraints(maxWidth: 1180),
            child: AnimatedContainer(
              duration: const Duration(milliseconds: 220),
              padding: EdgeInsets.symmetric(
                horizontal: isMobile ? 14 : 22,
                vertical: 10,
              ),
              decoration: LiquidColors.glassCard(
                radius: 20,
                highlighted: scrolled,
              ),
              child: Row(
                children: [
                  // Brand Logo
                  InkWell(
                    onTap: () => onSelect(0),
                    borderRadius: BorderRadius.circular(12),
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Container(
                          width: 36,
                          height: 36,
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(11),
                            gradient: LiquidColors.liquidAccentGradient,
                            boxShadow: [
                              BoxShadow(
                                color: LiquidColors.cyan.withValues(alpha: 0.35),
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
                              'FLUTTER ARCHITECT',
                              style: TextStyle(
                                fontSize: 9.5,
                                fontWeight: FontWeight.w600,
                                letterSpacing: 1.4,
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

                  // Resume CTA
                  if (!isMobile)
                    _GradientPillCTA(
                      label: 'Resume',
                      icon: Icons.download_rounded,
                      onTap: () => downloadCV(),
                    ),

                  if (!isDesktop) ...[
                    if (!isMobile) const SizedBox(width: 10),
                    InkWell(
                      onTap: onOpenDrawer,
                      borderRadius: BorderRadius.circular(12),
                      child: Container(
                        width: 40,
                        height: 40,
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(12),
                          color: Colors.white.withValues(alpha: 0.06),
                          border: Border.all(
                            color: Colors.white.withValues(alpha: 0.12),
                          ),
                        ),
                        child: const Icon(
                          Icons.menu_rounded,
                          color: Colors.white,
                          size: 20,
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
    return MouseRegion(
      cursor: SystemMouseCursors.click,
      onEnter: (_) => setState(() => _hover = true),
      onExit: (_) => setState(() => _hover = false),
      child: GestureDetector(
        onTap: widget.onTap,
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 180),
          padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(12),
            color: active
                ? LiquidColors.cyan.withValues(alpha: 0.14)
                : (_hover
                    ? Colors.white.withValues(alpha: 0.06)
                    : Colors.transparent),
            border: Border.all(
              color: active
                  ? LiquidColors.cyan.withValues(alpha: 0.35)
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
    return MouseRegion(
      cursor: SystemMouseCursors.click,
      onEnter: (_) => setState(() => _hover = true),
      onExit: (_) => setState(() => _hover = false),
      child: GestureDetector(
        onTap: widget.onTap,
        child: AnimatedScale(
          duration: const Duration(milliseconds: 160),
          scale: _hover ? 1.04 : 1.0,
          child: Container(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 9),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(12),
              gradient: LiquidColors.liquidAccentGradient,
              boxShadow: [
                BoxShadow(
                  color: LiquidColors.cyan.withValues(alpha: _hover ? 0.45 : 0.25),
                  blurRadius: _hover ? 20 : 12,
                  offset: const Offset(0, 4),
                ),
              ],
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
                          'Flutter Developer',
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
            ],
          ),
        ),
      ),
    );
  }
}
