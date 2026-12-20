import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:url_launcher/url_launcher.dart';
import '../data/portfolio_data.dart';
import '../theme/liquid_theme.dart';
import '../widgets/brand_icons.dart';
import '../widgets/section_header.dart';
import '../widgets/smooth_scroll_reveal.dart';
import '../widgets/tilt_3d_card.dart';

class ContactSection extends StatefulWidget {
  final VoidCallback onBackToTop;

  const ContactSection({super.key, required this.onBackToTop});

  @override
  State<ContactSection> createState() => _ContactSectionState();
}

class _ContactSectionState extends State<ContactSection> {
  final TextEditingController _nameCtrl = TextEditingController();
  final TextEditingController _detailsCtrl = TextEditingController();
  String _selectedScope = 'Flutter Mobile App (Android + iOS)';
  bool _copied = false;

  static const List<String> _scopes = [
    'Flutter Mobile App (Android + iOS)',
    'Firebase & Backend Integration',
    'App Redesign & 60fps Optimization',
    'Web Dashboard / Portfolio',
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
    final name = _nameCtrl.text.trim().isEmpty ? 'a client' : _nameCtrl.text.trim();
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
    final isDesktop = LiquidBreakpoints.isDesktop(context);
    final hPad = LiquidBreakpoints.horizontalPadding(context);

    return Column(
      children: [
        Padding(
          padding: EdgeInsets.fromLTRB(hPad, 72, hPad, 64),
          child: Center(
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 1180),
              child: Column(
                children: [
                  const SmoothScrollReveal(
                    direction: RevealDirection.bottom,
                    distance: 28,
                    duration: Duration(milliseconds: 650),
                    child: SectionHeader(
                      tag: '06 / Initiate Collaboration',
                      titlePrefix: "Let's Build Something",
                      titleHighlight: 'Extraordinary',
                      subtitle:
                          "Need a fast, scalable Flutter app or full-stack mobile launch? Reach out directly and let's turn your vision into a 60fps product.",
                      centered: true,
                    ),
                  ),
                  const SizedBox(height: 44),
                  if (isDesktop)
                    Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Expanded(
                          flex: 5,
                          child: SmoothScrollReveal(
                            direction: RevealDirection.left,
                            distance: 46,
                            duration: const Duration(milliseconds: 740),
                            child: _buildChannelsColumn(),
                          ),
                        ),
                        const SizedBox(width: 28),
                        Expanded(
                          flex: 7,
                          child: SmoothScrollReveal(
                            direction: RevealDirection.right,
                            distance: 46,
                            delay: const Duration(milliseconds: 110),
                            duration: const Duration(milliseconds: 740),
                            child: _buildBriefCard(),
                          ),
                        ),
                      ],
                    )
                  else
                    Column(
                      children: [
                        SmoothScrollReveal(
                          direction: RevealDirection.left,
                          distance: 36,
                          child: _buildChannelsColumn(),
                        ),
                        const SizedBox(height: 24),
                        SmoothScrollReveal(
                          direction: RevealDirection.right,
                          distance: 36,
                          delay: const Duration(milliseconds: 100),
                          child: _buildBriefCard(),
                        ),
                      ],
                    ),
                ],
              ),
            ),
          ),
        ),

        // Sleek Footer
        Container(
          width: double.infinity,
          decoration: const BoxDecoration(
            border: Border(top: BorderSide(color: Color(0x1A94A3B8))),
          ),
          padding: EdgeInsets.fromLTRB(
            hPad,
            24,
            hPad,
            isDesktop ? 24 : 88,
          ),
          child: Center(
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 1180),
              child: Wrap(
                alignment: WrapAlignment.spaceBetween,
                crossAxisAlignment: WrapCrossAlignment.center,
                spacing: 16,
                runSpacing: 12,
                children: [
                  Text(
                    '© ${DateTime.now().year} ${PortfolioData.name} · Built with Flutter & GPU Shaders',
                    style: const TextStyle(
                      fontSize: 12.5,
                      color: LiquidColors.textMuted,
                    ),
                  ),
                  InkWell(
                    onTap: widget.onBackToTop,
                    borderRadius: BorderRadius.circular(999),
                    child: Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 14,
                        vertical: 7,
                      ),
                      decoration: LiquidColors.glassCard(radius: 999),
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

  Widget _buildChannelsColumn() {
    return Column(
      children: [
        Tilt3DCard(
          padding: const EdgeInsets.all(22),
          borderRadius: 24,
          maxTiltRadians: 0.06,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text(
                'DIRECT EMAIL',
                style: TextStyle(
                  fontSize: 10.5,
                  fontWeight: FontWeight.w600,
                  letterSpacing: 1.6,
                  color: LiquidColors.cyan,
                ),
              ),
              const SizedBox(height: 8),
              const SelectableText(
                PortfolioData.email,
                style: TextStyle(
                  fontSize: 17,
                  fontWeight: FontWeight.w700,
                  color: Colors.white,
                ),
              ),
              const SizedBox(height: 16),
              Wrap(
                spacing: 10,
                runSpacing: 10,
                children: [
                  InkWell(
                    onTap: _copyEmail,
                    borderRadius: BorderRadius.circular(11),
                    child: Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 14,
                        vertical: 9,
                      ),
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(11),
                        color: LiquidColors.cyan.withValues(alpha: 0.14),
                        border: Border.all(
                          color: LiquidColors.cyan.withValues(alpha: 0.4),
                        ),
                      ),
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Icon(
                            _copied ? Icons.check_rounded : Icons.copy_rounded,
                            size: 15,
                            color: LiquidColors.cyan,
                          ),
                          const SizedBox(width: 6),
                          Text(
                            _copied ? 'Copied!' : 'Copy Email',
                            style: const TextStyle(
                              fontSize: 12,
                              fontWeight: FontWeight.w600,
                              color: Color(0xFFA5F3FC),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                  InkWell(
                    onTap: () => _openUrl(PortfolioData.emailUrl),
                    borderRadius: BorderRadius.circular(11),
                    child: Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 14,
                        vertical: 9,
                      ),
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(11),
                        color: Colors.white.withValues(alpha: 0.06),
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
        const SizedBox(height: 16),
        Row(
          children: [
            Expanded(
              child: Tilt3DCard(
                padding: const EdgeInsets.all(18),
                borderRadius: 20,
                onTap: () => _openUrl(PortfolioData.whatsappUrl),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Container(
                      width: 40,
                      height: 40,
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(12),
                        color: LiquidColors.emerald.withValues(alpha: 0.16),
                      ),
                      child: const Icon(
                        Icons.chat_rounded,
                        color: LiquidColors.emerald,
                        size: 20,
                      ),
                    ),
                    const SizedBox(height: 14),
                    const Text(
                      'WhatsApp',
                      style: TextStyle(
                        fontSize: 14.5,
                        fontWeight: FontWeight.w700,
                        color: Colors.white,
                      ),
                    ),
                    const SizedBox(height: 2),
                    const Text(
                      'Instant Chat',
                      style: TextStyle(
                        fontSize: 11.5,
                        color: LiquidColors.textMuted,
                      ),
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(width: 16),
            Expanded(
              child: Tilt3DCard(
                padding: const EdgeInsets.all(18),
                borderRadius: 20,
                onTap: () => _openUrl(PortfolioData.phoneUrl),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Container(
                      width: 40,
                      height: 40,
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(12),
                        color: LiquidColors.cyan.withValues(alpha: 0.16),
                      ),
                      child: const Icon(
                        Icons.call_rounded,
                        color: LiquidColors.cyan,
                        size: 20,
                      ),
                    ),
                    const SizedBox(height: 14),
                    const Text(
                      'Direct Call',
                      style: TextStyle(
                        fontSize: 14.5,
                        fontWeight: FontWeight.w700,
                        color: Colors.white,
                      ),
                    ),
                    const SizedBox(height: 2),
                    const Text(
                      PortfolioData.phoneDisplay,
                      style: TextStyle(
                        fontSize: 11.5,
                        color: LiquidColors.textMuted,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
        const SizedBox(height: 16),
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 14),
          decoration: LiquidColors.glassCard(radius: 20),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Text(
                'SOCIAL PROFILES',
                style: TextStyle(
                  fontSize: 11,
                  fontWeight: FontWeight.w600,
                  letterSpacing: 1.4,
                  color: LiquidColors.textMuted,
                ),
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

  Widget _buildBriefCard() {
    return Container(
      padding: const EdgeInsets.all(28),
      decoration: LiquidColors.glassCard(radius: 26, highlighted: true),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'Quick Project Brief',
            style: TextStyle(
              fontSize: 22,
              fontWeight: FontWeight.w700,
              color: Colors.white,
            ),
          ),
          const SizedBox(height: 4),
          const Text(
            'Send a structured brief straight to my WhatsApp — zero friction, fast response.',
            style: TextStyle(
              fontSize: 13.5,
              color: LiquidColors.textMuted,
            ),
          ),
          const SizedBox(height: 22),
          const Text(
            'YOUR NAME',
            style: TextStyle(
              fontSize: 11,
              fontWeight: FontWeight.w600,
              letterSpacing: 1.2,
              color: LiquidColors.textMuted,
            ),
          ),
          const SizedBox(height: 8),
          TextField(
            controller: _nameCtrl,
            style: const TextStyle(color: Colors.white, fontSize: 14),
            decoration: _inputDecoration('e.g. Ali Khan'),
          ),
          const SizedBox(height: 16),
          const Text(
            'PROJECT SCOPE',
            style: TextStyle(
              fontSize: 11,
              fontWeight: FontWeight.w600,
              letterSpacing: 1.2,
              color: LiquidColors.textMuted,
            ),
          ),
          const SizedBox(height: 8),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 14),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(14),
              color: const Color(0xB3030712),
              border: Border.all(color: Colors.white.withValues(alpha: 0.14)),
            ),
            child: DropdownButtonHideUnderline(
              child: DropdownButton<String>(
                value: _selectedScope,
                isExpanded: true,
                dropdownColor: const Color(0xFF0F172A),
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
          const Text(
            'PROJECT DETAILS',
            style: TextStyle(
              fontSize: 11,
              fontWeight: FontWeight.w600,
              letterSpacing: 1.2,
              color: LiquidColors.textMuted,
            ),
          ),
          const SizedBox(height: 8),
          TextField(
            controller: _detailsCtrl,
            maxLines: 4,
            style: const TextStyle(color: Colors.white, fontSize: 14),
            decoration: _inputDecoration(
              'Share your app idea, timeline, or key features...',
            ),
          ),
          const SizedBox(height: 22),
          SizedBox(
            width: double.infinity,
            child: InkWell(
              onTap: _sendBriefToWhatsApp,
              borderRadius: BorderRadius.circular(16),
              child: Container(
                padding: const EdgeInsets.symmetric(vertical: 15),
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(16),
                  gradient: LiquidColors.liquidAccentGradient,
                  boxShadow: [
                    BoxShadow(
                      color: LiquidColors.cyan.withValues(alpha: 0.35),
                      blurRadius: 22,
                      offset: const Offset(0, 8),
                    ),
                  ],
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
    );
  }

  InputDecoration _inputDecoration(String hint) {
    return InputDecoration(
      hintText: hint,
      hintStyle: const TextStyle(color: Color(0xFF64748B), fontSize: 13.5),
      filled: true,
      fillColor: const Color(0xB3030712),
      contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(14),
        borderSide: BorderSide(color: Colors.white.withValues(alpha: 0.14)),
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(14),
        borderSide: const BorderSide(color: LiquidColors.cyan, width: 1.4),
      ),
    );
  }
}

class _SocialMiniBtn extends StatelessWidget {
  final String label;
  final Widget icon;
  final VoidCallback onTap;

  const _SocialMiniBtn({
    required this.label,
    required this.icon,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Tooltip(
      message: label,
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(11),
        child: Container(
          width: 38,
          height: 38,
          alignment: Alignment.center,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(11),
            color: Colors.white.withValues(alpha: 0.06),
            border: Border.all(color: Colors.white.withValues(alpha: 0.12)),
          ),
          child: icon,
        ),
      ),
    );
  }
}
