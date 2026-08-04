import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:url_launcher/url_launcher.dart';
import '../controllers/home_controller.dart';
import '../theme/app_theme.dart';

class ContactSection extends GetView<HomeController> {
  const ContactSection({super.key});

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 32),
      child: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 800),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text(
                'Let\'s Connect',
                style: TextStyle(
                  fontSize: 32,
                  fontWeight: FontWeight.w900,
                  color: AppColors.textPrimary,
                ),
              ),
              const SizedBox(height: 16),
              const Text(
                'I am currently open for new opportunities. Whether you have a question or just want to say hi, I\'ll try my best to get back to you!',
                style: TextStyle(
                  fontSize: 16,
                  color: AppColors.textSecondary,
                  height: 1.6,
                ),
              ),
              const SizedBox(height: 48),

              // Contact Details Cards
              LayoutBuilder(
                builder: (context, constraints) {
                  final isDesktop = constraints.maxWidth >= 768;
                  if (isDesktop) {
                    return Row(
                      children: [
                        Expanded(
                          child: _buildContactCard(
                            Icons.email_outlined,
                            'Email',
                            controller.email,
                            isMobile: false,
                          ),
                        ),
                        const SizedBox(width: 24),
                        Expanded(
                          child: _buildContactCard(
                            Icons.phone_outlined,
                            'Phone',
                            controller.phone,
                            isMobile: false,
                          ),
                        ),
                      ],
                    );
                  }
                  return Column(
                    children: [
                      _buildContactCard(
                        Icons.email_outlined,
                        'Email',
                        controller.email,
                        isMobile: true,
                        isFullWidth: true,
                      ),
                      const SizedBox(height: 16),
                      _buildContactCard(
                        Icons.phone_outlined,
                        'Phone',
                        controller.phone,
                        isMobile: true,
                        isFullWidth: true,
                      ),
                    ],
                  );
                },
              ),
              const SizedBox(height: 24),
              LayoutBuilder(
                builder: (context, constraints) {
                  return _buildContactCard(
                    Icons.location_on_outlined,
                    'Location',
                    controller.location,
                    isFullWidth: true,
                    isMobile: constraints.maxWidth < 768,
                  );
                },
              ),
              const SizedBox(height: 48),

              // Social Links Section
              const Text(
                'Social Profiles',
                style: TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                  color: AppColors.textPrimary,
                ),
              ),
              const SizedBox(height: 24),
              Wrap(
                spacing: 16,
                runSpacing: 16,
                children: [
                  _buildSocialButton(
                    'GitHub',
                    'https://cdn-icons-png.flaticon.com/512/25/25231.png', 
                    'https://github.com/ashrafulalamasad',
                    const Color(0xFF181717),
                    Colors.white,
                    borderColor: const Color(0xFF30363D),
                  ),
                  _buildSocialButton(
                    'LinkedIn',
                    'https://cdn-icons-png.flaticon.com/512/61/61109.png', 
                    'https://www.linkedin.com/in/ashrafulalam005',
                    const Color(0xFF0A66C2),
                    Colors.white,
                  ),
                ],
              ),
              const SizedBox(height: 64),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildContactCard(IconData icon, String label, String value,
      {bool isFullWidth = false, bool isMobile = false}) {
    
    final iconContainer = Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: AppColors.accentLight,
        borderRadius: BorderRadius.circular(8),
      ),
      child: Icon(icon, color: AppColors.accent, size: 24),
    );

    final textColumn = Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: const TextStyle(
            fontSize: 14,
            fontWeight: FontWeight.bold,
            color: AppColors.textMuted,
            letterSpacing: 1,
          ),
        ),
        const SizedBox(height: 4),
        Text(
          value,
          style: const TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.bold,
            color: AppColors.textPrimary,
          ),
        ),
      ],
    );

    return Container(
      width: isFullWidth ? double.infinity : null,
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        color: AppColors.surface,
        border: Border.all(color: AppColors.borderDark),
        borderRadius: BorderRadius.circular(12),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.02),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: isMobile 
          ? Row(
              children: [
                iconContainer,
                const SizedBox(width: 16),
                Expanded(child: textColumn),
              ],
            )
          : Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                iconContainer,
                const SizedBox(height: 24),
                textColumn,
              ],
            ),
    );
  }

  Widget _buildSocialButton(String text, String imageUrl, String url, Color bgColor, Color textColor, {Color? borderColor}) {
    return InkWell(
      onTap: () async {
        try {
          await launchUrl(Uri.parse(url), webOnlyWindowName: '_blank');
        } catch (e) {
          debugPrint('Could not launch $url');
        }
      },
      borderRadius: BorderRadius.circular(24),
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
        decoration: BoxDecoration(
          color: bgColor,
          borderRadius: BorderRadius.circular(24),
          border: borderColor != null ? Border.all(color: borderColor, width: 1.5) : null,
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Image.network(
              imageUrl,
              width: 20,
              height: 20,
              color: textColor,
              fit: BoxFit.contain,
              errorBuilder: (context, error, stackTrace) {
                return Icon(Icons.link, size: 20, color: textColor);
              },
            ),
            const SizedBox(width: 8),
            Text(
              text,
              style: TextStyle(
                color: textColor,
                fontSize: 16,
                fontWeight: FontWeight.bold,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
