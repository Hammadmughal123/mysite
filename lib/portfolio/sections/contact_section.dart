import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:url_launcher/url_launcher.dart';
import '../data/portfolio_data.dart';
import '../theme/liquid_theme.dart';
import '../widgets/brand_icons.dart';
import '../widgets/section_header.dart';
import '../widgets/smooth_scroll_reveal.dart';

/// Unified Dark-Space Bento Contact Section (`06 / Initiate Collaboration`).
/// Matches the exact 1180px grid, shared Editorial SectionHeader, 20px 1px
/// luminous gradient Bento cards, and WCAG AA typography scale across the site.
class ContactSection extends StatefulWidget {
  final VoidCallback onBackToTop;

  const ContactSection({super.key, required this.onBackToTop});

  @override
  State<ContactSection> createState() => _ContactSectionState();
}

class _ContactSectionState extends State<ContactSection> {
  final TextEditingController _nameCtrl = TextEditingController();
  final TextEditingController _detailsCtrl = TextEditingController();
  String _selectedScope = 'Flutter / Cross-Platform App (Android + iOS)';
  bool _copied = false;

  static const List<String> _scopes = [
    'Flutter / Cross-Platform App (Android + iOS)',
    'Native iOS App (Swift / SwiftUI)',
    'Native Android App (Kotlin / Java)',
    'AdMob, Meta Ads & In-App Purchases',
    'Firebase & Cloud Backend Integration',
  ];

  @override
  void dispose() {
    _nameCtrl.dispose();
    _detailsCtrl.dispose();
    super.dispose();
  }

  Future<void> _openUrl(String url) async {
    await launchUrl(Uri.parse(url), mode: LaunchMode.externalApplication);
  }

  Future<void> _copyEmail() async {
    await Clipboard.setData(const ClipboardData(text: PortfolioData.email));
    if (!mounted) return;
    setState(() => _copied = true);
    Future<void>.delayed(const Duration(seconds: 2), () {
      if (mounted) setState(() => _copied = false);
    });
  }

  Future<void> _sendBriefToWhatsApp() async {
    final name =
        _nameCtrl.text.trim().isEmpty ? 'a client' : _nameCtrl.text.trim();
    final details = _detailsCtrl.text.trim();
    final text =
        "Hi Hammad! I'm $name. I'd like to discuss a $_selectedScope project."
        '${details.isNotEmpty ? '\n\nDetails: $details' : ''}';
    final uri = Uri.parse(
      'https://wa.me/${PortfolioData.whatsappNumber}?text=${Uri.encodeComponent(text)}',
    );
    await launchUrl(uri, mode: LaunchMode.externalApplication);
  }

  @override
  Widget build(BuildContext context) {
    final screenW = MediaQuery.sizeOf(context).width;
    final isDesktop = screenW >= 960;
    final isMobile = LiquidBreakpoints.isMobile(context);
    final hPad = LiquidBreakpoints.horizontalPadding(context);

    return Column(
      children: [
        Padding(
          padding: EdgeInsets.fromLTRB(
            hPad,
            isDesktop
                ? LiquidSpacing.sectionVerticalDesktop
                : LiquidSpacing.sectionVerticalMobile,
            hPad,
            64,
          ),
          child: Center(
            child: ConstrainedBox(
              constraints: const BoxConstraints(
                maxWidth: LiquidSpacing.maxContentWidth,
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  SmoothScrollReveal(
                    direction: RevealDirection.bottom,
                    duration: const Duration(milliseconds: 460),
                    child: SectionHeader(
                      tag: '06  /  Initiate Collaboration',
                      titlePrefix: "Let's Build Something",
                      titleHighlight: 'Extraordinary',
                      subtitle:
                          'Need a high-performance Flutter, Native iOS (Swift), or Native Android (Kotlin/Java) app? Reach out directly for fast collaboration.',
                      trailing: isDesktop
                          ? Container(
                              padding: const EdgeInsets.symmetric(
                                horizontal: 14,
                                vertical: 10,
                              ),
                              decoration: BoxDecoration(
                                borderRadius:
                                    BorderRadius.circular(LiquidRadius.inner),
                                color: LiquidColors.cardTop,
                                border: Border.all(
                                  color: LiquidColors.borderSubtle,
                                ),
                              ),
                              child: Row(
                                mainAxisSize: MainAxisSize.min,
                                children: [
                                  Container(
                                    width: 7,
                                    height: 7,
                                    decoration: const BoxDecoration(
                                      shape: BoxShape.circle,
                                      color: LiquidColors.emerald,
                                    ),
                                  ),
                                  const SizedBox(width: 9),
                                  Text(
                                    'FAST RESPONSE · <24H',
                                    style: LiquidType.micro(
                                      color: LiquidColors.textPrimary,
                                    ),
                                  ),
                                ],
                              ),
                            )
                          : null,
                    ),
                  ),
                  SizedBox(
                    height: isDesktop
                        ? LiquidSpacing.headerGapDesktop
                        : LiquidSpacing.headerGapMobile,
                  ),
                  if (isDesktop)
                    Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Expanded(
                          flex: 5,
                          child: SmoothScrollReveal(
                            direction: RevealDirection.left,
                            duration: const Duration(milliseconds: 500),
                            child: _buildChannelsColumn(isMobile: false),
                          ),
                        ),
                        const SizedBox(width: 24),
                        Expanded(
                          flex: 7,
                          child: SmoothScrollReveal(
                            direction: RevealDirection.right,
                            delay: const Duration(milliseconds: 80),
                            duration: const Duration(milliseconds: 500),
                            child: _buildBriefCard(isMobile: false),
                          ),
                        ),
                      ],
                    )
                  else
                    Column(
                      children: [
                        _buildChannelsColumn(isMobile: isMobile),
                        const SizedBox(height: 20),
                        _buildBriefCard(isMobile: isMobile),
                      ],
                    ),
                ],
              ),
            ),
          ),
        ),

        // Clean Unified Footer
        Container(
          width: double.infinity,
          decoration: const BoxDecoration(
            border: Border(top: BorderSide(color: Color(0x1E94A3B8))),
          ),
          padding: EdgeInsets.fromLTRB(
            hPad,
            24,
            hPad,
            isDesktop ? 24 : 112,
          ),
          child: Center(
            child: ConstrainedBox(
              constraints: const BoxConstraints(
                maxWidth: LiquidSpacing.maxContentWidth,
              ),
              child: Wrap(
                alignment: WrapAlignment.spaceBetween,
                crossAxisAlignment: WrapCrossAlignment.center,
                spacing: 16,
                runSpacing: 12,
                children: [
                  Text(
                    '© ${DateTime.now().year} ${PortfolioData.name} · Mobile Systems Engineer (Flutter · Swift · Kotlin · Java)',
                    style: const TextStyle(
                      fontSize: 12.5,
                      color: LiquidColors.textMuted,
                    ),
                  ),
                  AccessibleTap(
                    label: 'Scroll back to top',
                    focusRadius: LiquidRadius.pill,
                    onTap: widget.onBackToTop,
                    child: Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 14,
                          vertical: 8,
                        ),
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(LiquidRadius.pill),
                          color: LiquidColors.cardTop,
                          border: Border.all(color: LiquidColors.borderSubtle),
                        ),
                        child: const Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Icon(
                              Icons.arrow_upward_rounded,
                              size: 14,
                              color: LiquidColors.cyan,
                            ),
                            SizedBox(width: 6),
                            Text(
                              'Back to Top',
                              style: TextStyle(
                                fontSize: 12,
                                fontWeight: FontWeight.w600,
                                color: LiquidColors.textPrimary,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                ],
              ),
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildChannelsColumn({required bool isMobile}) {
    return Column(
      children: [
        // Direct Email Bento Card
        Container(
          padding: const EdgeInsets.all(1.1),
          decoration: LiquidColors.bentoRim(accent: LiquidColors.cyan),
          child: Container(
            width: double.infinity,
            padding: const EdgeInsets.all(22),
            decoration: LiquidColors.bentoSurface(),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'DIRECT EMAIL',
                  style: LiquidType.micro(color: LiquidColors.cyan),
                ),
                const SizedBox(height: 8),
                const SelectableText(
                  PortfolioData.email,
                  style: TextStyle(
                    fontSize: 16.5,
                    fontWeight: FontWeight.w700,
                    color: LiquidColors.textPrimary,
                  ),
                ),
                const SizedBox(height: 16),
                if (isMobile)
                  Row(
                    children: [
                      Expanded(
                        child: AccessibleTap(
                          label: _copied ? 'Email copied' : 'Copy email address',
                          focusRadius: 10,
                          onTap: _copyEmail,
                          child: Container(
                            height: 44,
                            alignment: Alignment.center,
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(10),
                              color: LiquidColors.cyan.withValues(alpha: 0.14),
                              border: Border.all(
                                color: LiquidColors.cyan.withValues(alpha: 0.42),
                              ),
                            ),
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                Icon(
                                  _copied
                                      ? Icons.check_rounded
                                      : Icons.copy_rounded,
                                  size: 15,
                                  color: LiquidColors.cyan,
                                ),
                                const SizedBox(width: 6),
                                Text(
                                  _copied ? 'Copied!' : 'Copy Email',
                                  style: const TextStyle(
                                    fontSize: 12.5,
                                    fontWeight: FontWeight.w600,
                                    color: Color(0xFFCFFAFE),
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                      ),
                      const SizedBox(width: 10),
                      Expanded(
                        child: AccessibleTap(
                          label: 'Open email client',
                          focusRadius: 10,
                          onTap: () => _openUrl(PortfolioData.emailUrl),
                          child: Container(
                            height: 44,
                            alignment: Alignment.center,
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(10),
                              color: Colors.white.withValues(alpha: 0.05),
                              border: Border.all(
                                color: Colors.white.withValues(alpha: 0.16),
                              ),
                            ),
                            child: const Row(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                Icon(
                                  Icons.mail_outline_rounded,
                                  size: 15,
                                  color: LiquidColors.cyan,
                                ),
                                SizedBox(width: 6),
                                Text(
                                  'Open Mail',
                                  style: TextStyle(
                                    fontSize: 12.5,
                                    fontWeight: FontWeight.w600,
                                    color: Colors.white,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                      ),
                    ],
                  )
                else
                  Wrap(
                    spacing: 10,
                    runSpacing: 10,
                    children: [
                      AccessibleTap(
                        label: _copied ? 'Email copied' : 'Copy email address',
                        focusRadius: 10,
                        onTap: _copyEmail,
                        child: Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 14,
                            vertical: 9,
                          ),
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(10),
                            color: LiquidColors.cyan.withValues(alpha: 0.14),
                            border: Border.all(
                              color: LiquidColors.cyan.withValues(alpha: 0.42),
                            ),
                          ),
                          child: Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              Icon(
                                _copied
                                    ? Icons.check_rounded
                                    : Icons.copy_rounded,
                                size: 15,
                                color: LiquidColors.cyan,
                              ),
                              const SizedBox(width: 6),
                              Text(
                                _copied ? 'Copied!' : 'Copy Email',
                                style: const TextStyle(
                                  fontSize: 12,
                                  fontWeight: FontWeight.w600,
                                  color: Color(0xFFCFFAFE),
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                      AccessibleTap(
                        label: 'Open email client',
                        focusRadius: 10,
                        onTap: () => _openUrl(PortfolioData.emailUrl),
                        child: Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 14,
                            vertical: 9,
                          ),
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(10),
                            color: Colors.white.withValues(alpha: 0.05),
                            border: Border.all(
                              color: Colors.white.withValues(alpha: 0.14),
                            ),
                          ),
                          child: const Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              Icon(
                                Icons.mail_outline_rounded,
                                size: 15,
                                color: LiquidColors.cyan,
                              ),
                              SizedBox(width: 6),
                              Text(
                                'Open Mail',
                                style: TextStyle(
                                  fontSize: 12,
                                  fontWeight: FontWeight.w600,
                                  color: Colors.white,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ],
                  ),
              ],
            ),
          ),
        ),
        const SizedBox(height: 16),

        // WhatsApp & Direct Call Split Bento Row
        Row(
          children: [
            Expanded(
              child: _ContactQuickCard(
                icon: Icons.chat_rounded,
                accent: LiquidColors.emerald,
                title: 'WhatsApp',
                subtitle: 'Instant Chat',
                isMobile: isMobile,
                onTap: () => _openUrl(PortfolioData.whatsappUrl),
              ),
            ),
            const SizedBox(width: 16),
            Expanded(
              child: _ContactQuickCard(
                icon: Icons.call_rounded,
                accent: LiquidColors.cyan,
                title: 'Direct Call',
                subtitle: PortfolioData.phoneDisplay,
                isMobile: isMobile,
                onTap: () => _openUrl(PortfolioData.phoneUrl),
              ),
            ),
          ],
        ),
        const SizedBox(height: 16),

        // Social Profiles Bar
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 14),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(LiquidRadius.card),
            color: LiquidColors.cardTop,
            border: Border.all(color: LiquidColors.borderSubtle),
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                'SOCIAL PROFILES',
                style: LiquidType.micro(),
              ),
              Row(
                children: [
                  _SocialMiniBtn(
                    label: 'GitHub',
                    icon: BrandIcons.github(
                      size: 17,
                      color: LiquidColors.textSecondary,
                    ),
                    onTap: () => _openUrl(PortfolioData.githubUrl),
                  ),
                  const SizedBox(width: 8),
                  _SocialMiniBtn(
                    label: 'LinkedIn',
                    icon: BrandIcons.linkedin(
                      size: 16,
                      color: LiquidColors.textSecondary,
                    ),
                    onTap: () => _openUrl(PortfolioData.linkedinUrl),
                  ),
                  const SizedBox(width: 8),
                  _SocialMiniBtn(
                    label: 'Instagram',
                    icon: BrandIcons.instagram(
                      size: 16,
                      color: LiquidColors.textSecondary,
                    ),
                    onTap: () => _openUrl(PortfolioData.instagramUrl),
                  ),
                ],
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildBriefCard({required bool isMobile}) {
    return Container(
      padding: const EdgeInsets.all(1.1),
      decoration: LiquidColors.bentoRim(
        accent: LiquidColors.cyan,
        secondary: LiquidColors.indigo,
        hovered: true,
      ),
      child: Container(
        padding: EdgeInsets.all(isMobile ? 22 : 28),
        decoration: LiquidColors.bentoSurface(),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Quick Project Brief',
              style: LiquidType.cardTitleLg(isWide: false),
            ),
            const SizedBox(height: 6),
            const Text(
              'Send a structured brief straight to my WhatsApp — zero friction, fast response.',
              style: LiquidType.bodyMuted,
            ),
            const SizedBox(height: 22),
            Text('YOUR NAME', style: LiquidType.micro()),
            const SizedBox(height: 8),
            TextField(
              controller: _nameCtrl,
              style: const TextStyle(color: Colors.white, fontSize: 14),
              decoration: _inputDecoration('e.g. Ali Khan'),
            ),
            const SizedBox(height: 16),
            Text('PROJECT SCOPE', style: LiquidType.micro()),
            const SizedBox(height: 8),
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 14),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(LiquidRadius.inner),
                color: const Color(0xC8030712),
                border: Border.all(color: LiquidColors.borderSubtle),
              ),
              child: DropdownButtonHideUnderline(
                child: DropdownButton<String>(
                  value: _selectedScope,
                  isExpanded: true,
                  dropdownColor: const Color(0xFF0C172C),
                  style: const TextStyle(
                    fontFamily: 'Poppins',
                    color: Colors.white,
                    fontSize: 14,
                  ),
                  items: _scopes
                      .map((s) => DropdownMenuItem(value: s, child: Text(s)))
                      .toList(),
                  onChanged: (val) {
                    if (val != null) setState(() => _selectedScope = val);
                  },
                ),
              ),
            ),
            const SizedBox(height: 16),
            Text('PROJECT DETAILS', style: LiquidType.micro()),
            const SizedBox(height: 8),
            TextField(
              controller: _detailsCtrl,
              maxLines: 4,
              style: const TextStyle(color: Colors.white, fontSize: 14),
              decoration: _inputDecoration(
                'Share your app idea, target platforms, or timeline...',
              ),
            ),
            const SizedBox(height: 22),
            SizedBox(
              width: double.infinity,
              child: AccessibleTap(
                label: 'Send project brief via WhatsApp',
                focusRadius: LiquidRadius.inner,
                onTap: _sendBriefToWhatsApp,
                child: Container(
                  padding: const EdgeInsets.symmetric(vertical: 15),
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(LiquidRadius.inner),
                    gradient: LiquidColors.liquidAccentGradient,
                  ),
                  child: const Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Icon(
                        Icons.send_rounded,
                        size: 17,
                        color: LiquidColors.abyss,
                      ),
                      SizedBox(width: 8),
                      Text(
                        'Send Brief via WhatsApp',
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
            ),
          ],
        ),
      ),
    );
  }

  InputDecoration _inputDecoration(String hint) {
    return InputDecoration(
      hintText: hint,
      hintStyle: const TextStyle(
        color: LiquidColors.textMuted,
        fontSize: 13.5,
      ),
      filled: true,
      fillColor: const Color(0xC8030712),
      contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(LiquidRadius.inner),
        borderSide: const BorderSide(color: LiquidColors.borderSubtle),
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(LiquidRadius.inner),
        borderSide: const BorderSide(color: LiquidColors.cyan, width: 1.4),
      ),
    );
  }
}

class _ContactQuickCard extends StatefulWidget {
  final IconData icon;
  final Color accent;
  final String title;
  final String subtitle;
  final bool isMobile;
  final VoidCallback onTap;

  const _ContactQuickCard({
    required this.icon,
    required this.accent,
    required this.title,
    required this.subtitle,
    required this.isMobile,
    required this.onTap,
  });

  @override
  State<_ContactQuickCard> createState() => _ContactQuickCardState();
}

class _ContactQuickCardState extends State<_ContactQuickCard> {
  bool _hovered = false;

  @override
  Widget build(BuildContext context) {
    final active = !widget.isMobile && _hovered;
    final accent = widget.accent;

    final card = Transform.translate(
      offset: Offset(0, active ? -3.0 : 0.0),
      child: Container(
        padding: const EdgeInsets.all(1.1),
        decoration: LiquidColors.bentoRim(
          accent: accent,
          hovered: active,
        ),
        child: Container(
          padding: const EdgeInsets.all(18),
          decoration: LiquidColors.bentoSurface(hovered: active),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                width: 40,
                height: 40,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(11),
                  color: accent.withValues(alpha: active ? 0.24 : 0.14),
                  border: Border.all(
                    color: accent.withValues(alpha: active ? 0.55 : 0.28),
                  ),
                ),
                child: Icon(
                  widget.icon,
                  color: active ? Colors.white : accent,
                  size: 19,
                ),
              ),
              const SizedBox(height: 14),
              Text(
                widget.title,
                style: const TextStyle(
                  fontSize: 15,
                  fontWeight: FontWeight.w700,
                  color: LiquidColors.textPrimary,
                ),
              ),
              const SizedBox(height: 2),
              Text(
                widget.subtitle,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: const TextStyle(
                  fontSize: 12,
                  color: LiquidColors.textMuted,
                ),
              ),
            ],
          ),
        ),
      ),
    );

    if (widget.isMobile) {
      return GestureDetector(onTap: widget.onTap, child: card);
    }

    return RepaintBoundary(
      child: AccessibleTap(
        label: '${widget.title}: ${widget.subtitle}',
        focusRadius: LiquidRadius.card,
        onHover: (v) => setState(() => _hovered = v),
        onTap: widget.onTap,
        child: card,
      ),
    );
  }
}

class _SocialMiniBtn extends StatefulWidget {
  final String label;
  final Widget icon;
  final VoidCallback onTap;

  const _SocialMiniBtn({
    required this.label,
    required this.icon,
    required this.onTap,
  });

  @override
  State<_SocialMiniBtn> createState() => _SocialMiniBtnState();
}

class _SocialMiniBtnState extends State<_SocialMiniBtn> {
  bool _hovered = false;

  @override
  Widget build(BuildContext context) {
    return Tooltip(
      message: widget.label,
      child: AccessibleTap(
        label: 'Open ${widget.label}',
        focusRadius: 10,
        onHover: (v) => setState(() => _hovered = v),
        onTap: widget.onTap,
        child: Container(
          width: 38,
          height: 38,
          alignment: Alignment.center,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(10),
            color: _hovered
                ? LiquidColors.cyan.withValues(alpha: 0.14)
                : Colors.white.withValues(alpha: 0.05),
            border: Border.all(
              color: _hovered
                  ? LiquidColors.cyan.withValues(alpha: 0.50)
                  : LiquidColors.borderSubtle,
            ),
          ),
          child: widget.icon,
        ),
      ),
    );
  }
}
