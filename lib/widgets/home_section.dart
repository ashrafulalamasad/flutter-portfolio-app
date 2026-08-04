import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:url_launcher/url_launcher.dart';
import '../controllers/home_controller.dart';
import '../theme/app_theme.dart';

class HomeSection extends GetView<HomeController> {
  const HomeSection({super.key});

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 32),
      child: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 1000),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // HERO SECTION
              LayoutBuilder(
                builder: (context, constraints) {
                  final isDesktop = constraints.maxWidth >= 768;
                  if (isDesktop) {
                    return Row(
                      crossAxisAlignment: CrossAxisAlignment.center,
                      children: [
                        Expanded(
                          flex: 3, 
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              _buildHeroIntro(),
                              const SizedBox(height: 24),
                              _buildHeroAbout(),
                            ],
                          ),
                        ),
                        const SizedBox(width: 48),
                        Expanded(flex: 2, child: _buildHeroImage()),
                      ],
                    );
                  }
                  return Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      _buildHeroIntro(),
                      const SizedBox(height: 32),
                      _buildHeroImage(),
                      const SizedBox(height: 32),
                      _buildHeroAbout(),
                    ],
                  );
                },
              ),
              const SizedBox(height: 48),

              // JOURNEY
              _buildJourneyInTech(),
              const SizedBox(height: 48),

              // ENGINEERING PRINCIPLES & CURRENT FOCUS
              LayoutBuilder(
                builder: (context, constraints) {
                  final isDesktop = constraints.maxWidth >= 768;
                  if (isDesktop) {
                    return Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Expanded(child: _buildEngineeringPrinciples()),
                        const SizedBox(width: 48),
                        Expanded(child: _buildCurrentFocus()),
                      ],
                    );
                  }
                  return Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      _buildEngineeringPrinciples(),
                      const SizedBox(height: 32),
                      _buildCurrentFocus(),
                    ],
                  );
                },
              ),
              const SizedBox(height: 48),

              // MY WORK PHILOSOPHY
              _buildWorkPhilosophy(),
              const SizedBox(height: 48),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildHeroIntro() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          'Hi, I am',
          style: TextStyle(
            fontSize: 24,
            fontWeight: FontWeight.w600,
            color: AppColors.textSecondary,
          ),
        ),
        const SizedBox(height: 8),
        Text(
          controller.name,
          style: const TextStyle(
            fontSize: 48,
            fontWeight: FontWeight.w900,
            color: AppColors.textPrimary,
            letterSpacing: -1.5,
            height: 1.1,
          ),
        ),
        const SizedBox(height: 16),
        const Text(
          'A passionate Full Stack Developer',
          style: TextStyle(
            fontSize: 24,
            fontWeight: FontWeight.w800,
            color: AppColors.textSecondary,
            letterSpacing: -0.5,
            height: 1.3,
          ),
        ),
        const SizedBox(height: 24),
        Wrap(
          spacing: 8,
          runSpacing: 8,
          children: controller.tags.map((tag) {
            return Container(
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
              decoration: BoxDecoration(
                border: Border.all(color: AppColors.borderDark),
                borderRadius: BorderRadius.circular(4),
              ),
              child: Text(
                tag,
                style: const TextStyle(
                  fontSize: 12,
                  fontWeight: FontWeight.bold,
                  color: AppColors.textPrimary,
                ),
              ),
            );
          }).toList(),
        ),
      ],
    );
  }

  Widget _buildHeroAbout() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          controller.aboutShort,
          style: const TextStyle(
            fontSize: 16,
            color: AppColors.textSecondary,
            height: 1.6,
          ),
        ),
        const SizedBox(height: 32),
        ElevatedButton.icon(
          onPressed: () => controller.changePage(3), // Go to Contact
          icon: const Icon(Icons.mail, color: AppColors.background),
          label: const Text('Connect',
              style: TextStyle(color: AppColors.background)),
          style: ElevatedButton.styleFrom(
            backgroundColor: AppColors.accent,
            padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 16),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(4),
            ),
          ),
        ),
      ],
    );
  }

  /// ANIMATION COMPONENT 3 (repurposed for hero image)
  /// Image hover/tap expands border size and shadow
  Widget _buildHeroImage() {
    return Column(
      children: [
        Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 350, maxHeight: 350),
            child: GestureDetector(
              onTap: () => controller.isAvatarTapped.toggle(),
              child: Obx(() {
                final isTapped = controller.isAvatarTapped.value;
                return AspectRatio(
                  aspectRatio: 1.0,
                  child: AnimatedContainer(
                    duration: const Duration(milliseconds: 300),
                    curve: Curves.easeOut,
                    padding: EdgeInsets.all(isTapped ? 16.0 : 8.0),
                    decoration: BoxDecoration(
                      color: isTapped ? AppColors.accentLight : AppColors.surface,
                      borderRadius: BorderRadius.circular(16),
                      border: Border.all(
                        color: isTapped ? AppColors.accent : AppColors.borderDark,
                        width: 2,
                      ),
                      boxShadow: [
                        if (isTapped)
                          BoxShadow(
                            color: AppColors.accent.withValues(alpha: 0.2),
                            blurRadius: 20,
                            spreadRadius: 5,
                          )
                      ],
                    ),
                    child: ClipRRect(
                      borderRadius: BorderRadius.circular(8),
                      child: Image.asset(
                        'assets/profile.png',
                        fit: BoxFit.cover,
                        errorBuilder: (context, error, stackTrace) {
                          return Container(
                            color: AppColors.border,
                            child: const Center(
                              child: Text(
                                'profile.png\n(Add to assets/)',
                                textAlign: TextAlign.center,
                                style: TextStyle(
                                  color: AppColors.textMuted,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            ),
                          );
                        },
                      ),
                    ),
                  ),
                );
              }),
            ),
          ),
        ),
        const SizedBox(height: 24),
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            _buildSocialButton(
              'GitHub',
              'https://cdn-icons-png.flaticon.com/512/25/25231.png', 
              'https://github.com/ashrafulalamasad',
              const Color(0xFF181717), // GitHub black
              Colors.white,
              borderColor: const Color(0xFF30363D),
            ),
            const SizedBox(width: 16),
            _buildSocialButton(
              'LinkedIn',
              'https://cdn-icons-png.flaticon.com/512/61/61109.png', 
              'https://www.linkedin.com/in/ashrafulalam005',
              const Color(0xFF0A66C2), // LinkedIn blue
              Colors.white,
            ),
          ],
        ),
      ],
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
              color: textColor, // tints the icon white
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

  Widget _buildJourneyInTech() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _buildSectionTitle('My Journey in Tech'),
        const SizedBox(height: 16),
        Text(
          controller.journeyText,
          style: const TextStyle(
            fontSize: 16,
            color: AppColors.textSecondary,
            height: 1.6,
          ),
        ),
      ],
    );
  }

  Widget _buildEngineeringPrinciples() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _buildSectionTitle('Engineering Principles'),
        const SizedBox(height: 16),
        Column(
          children: controller.principles.map((p) {
            IconData getIcon(String name) {
              switch (name) {
                case 'architecture':
                  return Icons.architecture;
                case 'trending_up':
                  return Icons.trending_up;
                case 'verified':
                  return Icons.verified;
                case 'speed':
                  return Icons.speed;
                default:
                  return Icons.check_circle;
              }
            }

            return Padding(
              padding: const EdgeInsets.only(bottom: 12),
              child: Row(
                children: [
                  Icon(getIcon(p['icon']!), color: AppColors.accent, size: 20),
                  const SizedBox(width: 12),
                  Text(
                    p['title']!,
                    style: const TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.w500,
                      color: AppColors.textPrimary,
                    ),
                  ),
                ],
              ),
            );
          }).toList(),
        ),
      ],
    );
  }

  Widget _buildCurrentFocus() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _buildSectionTitle('Current Focus'),
        const SizedBox(height: 16),
        Column(
          children: controller.currentFocus.map((f) {
            IconData getIcon(String name) {
              switch (name) {
                case 'hub':
                  return Icons.hub;
                case 'account_tree':
                  return Icons.account_tree;
                case 'cloud':
                  return Icons.cloud;
                case 'dns':
                  return Icons.dns;
                default:
                  return Icons.star;
              }
            }

            return Padding(
              padding: const EdgeInsets.only(bottom: 12),
              child: Row(
                children: [
                  Icon(getIcon(f['icon']!), color: AppColors.secondary, size: 20),
                  const SizedBox(width: 12),
                  Text(
                    f['title']!,
                    style: const TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.w500,
                      color: AppColors.textPrimary,
                    ),
                  ),
                ],
              ),
            );
          }).toList(),
        ),
      ],
    );
  }

  Widget _buildWorkPhilosophy() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _buildSectionTitle('My Work Philosophy'),
        const SizedBox(height: 8),
        const Text(
          'The core principles that drive my development process',
          style: TextStyle(
            fontSize: 16,
            color: AppColors.textSecondary,
          ),
        ),
        const SizedBox(height: 24),
        LayoutBuilder(
          builder: (context, constraints) {
            final isDesktop = constraints.maxWidth >= 768;
            return GridView.builder(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: isDesktop ? 4 : 2,
                crossAxisSpacing: 16,
                mainAxisSpacing: 16,
                childAspectRatio: isDesktop ? 1.0 : 1.2,
              ),
              itemCount: controller.philosophy.length,
              itemBuilder: (context, index) {
                final item = controller.philosophy[index];
                return Container(
                  padding: const EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    color: AppColors.surface,
                    border: Border.all(color: AppColors.borderDark),
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Icon(item['icon'], color: AppColors.accent, size: 32),
                      const SizedBox(height: 16),
                      Text(
                        item['title'],
                        style: const TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                          color: AppColors.textPrimary,
                        ),
                      ),
                      const SizedBox(height: 8),
                      Text(
                        item['desc'],
                        style: const TextStyle(
                          fontSize: 12,
                          color: AppColors.textSecondary,
                          height: 1.4,
                        ),
                      ),
                    ],
                  ),
                );
              },
            );
          },
        ),
      ],
    );
  }

  Widget _buildSectionTitle(String title) {
    return Text(
      title,
      style: const TextStyle(
        fontSize: 24,
        fontWeight: FontWeight.w900,
        color: AppColors.textPrimary,
      ),
    );
  }
}
