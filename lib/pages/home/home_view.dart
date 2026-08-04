import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../controllers/home_controller.dart';
import '../../theme/app_theme.dart';
import '../../widgets/home_section.dart';
import '../../widgets/projects_section.dart';
import '../../widgets/skills_section.dart';
import '../../widgets/contact_section.dart';

class HomeView extends GetView<HomeController> {
  const HomeView({super.key});

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final isDesktop = constraints.maxWidth >= 640;

        return Scaffold(
          backgroundColor: AppColors.background,
          appBar: AppBar(
            backgroundColor: AppColors.background,
            elevation: 0,
            surfaceTintColor: Colors.transparent,
            title: Center(
              child: ConstrainedBox(
                constraints: const BoxConstraints(maxWidth: 1000), // Same max width as content
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      'ASHRAF',
                      style: GoogleFonts.spaceGrotesk(
                        fontSize: 32,
                        fontWeight: FontWeight.w900,
                        color: AppColors.textPrimary,
                        letterSpacing: 4.0,
                      ),
                    ),
                    if (isDesktop)
                      Row(
                        mainAxisSize: MainAxisSize.min,
                        children: _buildDesktopNavItems(),
                      ),
                  ],
                ),
              ),
            ),
            centerTitle: true,
            automaticallyImplyLeading: false,
            bottom: PreferredSize(
              preferredSize: const Size.fromHeight(1),
              child: Container(height: 1, color: AppColors.border),
            ),
          ),
          body: Obx(() {
            return IndexedStack(
              index: controller.currentPage.value,
              children: const [
                HomeSection(),
                ProjectsSection(),
                SkillsSection(),
                ContactSection(),
              ],
            );
          }),
          // Mobile only: bottom navigation
          bottomNavigationBar: isDesktop ? null : _buildBottomNav(),
        );
      },
    );
  }

  // Desktop top navigation items
  List<Widget> _buildDesktopNavItems() {
    return [
      ...List.generate(controller.navLabels.length, (index) {
        return Padding(
          padding: const EdgeInsets.symmetric(horizontal: 4),
          child: GestureDetector(
            onTap: () => controller.changePage(index),
            child: Obx(() {
              final isSelected = controller.currentPage.value == index;

              // ANIMATED: uses AnimatedContainer for desktop nav
              return AnimatedContainer(
                duration: const Duration(milliseconds: 300),
                curve: Curves.easeInOut,
                padding: const EdgeInsets.symmetric(
                  horizontal: 16.0,
                  vertical: 8,
                ),
                decoration: BoxDecoration(
                  color: isSelected ? AppColors.accent : Colors.transparent,
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Text(
                  controller.navLabels[index],
                  style: TextStyle(
                    fontSize: 13,
                    fontWeight:
                        isSelected ? FontWeight.w600 : FontWeight.w400,
                    color: isSelected
                        ? AppColors.background
                        : AppColors.textSecondary,
                  ),
                ),
              );
            }),
          ),
        );
      }),
      const SizedBox(width: 12),
    ];
  }

  // Mobile bottom navigation
  Widget _buildBottomNav() {
    return Obx(() {
      return BottomNavigationBar(
        currentIndex: controller.currentPage.value,
        onTap: (index) => controller.changePage(index),
        type: BottomNavigationBarType.fixed,
        backgroundColor: AppColors.background,
        selectedItemColor: AppColors.accent,
        unselectedItemColor: AppColors.textMuted,
        selectedFontSize: 12,
        unselectedFontSize: 12,
        elevation: 8,
        items: List.generate(controller.navLabels.length, (index) {
          return BottomNavigationBarItem(
            icon: Icon(controller.navIcons[index]),
            activeIcon: Icon(controller.navActiveIcons[index]),
            label: controller.navLabels[index],
          );
        }),
      );
    });
  }
}
