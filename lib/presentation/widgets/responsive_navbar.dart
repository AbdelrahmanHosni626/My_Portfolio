import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../core/constants/app_colors.dart';
import '../../core/constants/app_strings.dart';
import '../../core/utils/responsive.dart';

class ResponsiveNavbar extends StatefulWidget {
  final Function(int) onItemSelected;
  final int currentIndex;

  const ResponsiveNavbar({
    super.key,
    required this.onItemSelected,
    required this.currentIndex,
  });

  @override
  State<ResponsiveNavbar> createState() => _ResponsiveNavbarState();
}

class _ResponsiveNavbarState extends State<ResponsiveNavbar> {
  bool _isDarkMode = false;

  final List<NavItem> _navItems = [
    NavItem(title: AppStrings.home, icon: Icons.home_rounded),
    NavItem(title: AppStrings.about, icon: Icons.person_rounded),
    NavItem(title: AppStrings.projects, icon: Icons.work_rounded),
    NavItem(title: AppStrings.skills, icon: Icons.code_rounded),
    NavItem(title: AppStrings.contact, icon: Icons.email_rounded),
  ];

  @override
  Widget build(BuildContext context) {
    return Responsive(
      mobile: _buildMobileNavbar(),
      desktop: _buildDesktopNavbar(),
    );
  }

  Widget _buildDesktopNavbar() {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 80, vertical: 20),
      decoration: BoxDecoration(
        color: Theme.of(context).scaffoldBackgroundColor.withValues(alpha: 0.9),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.05),
            blurRadius: 10,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Row(
        children: [
          // Logo
          ShaderMask(
            shaderCallback: (bounds) => AppColors.primaryGradient.createShader(
              Rect.fromLTWH(0, 0, bounds.width, bounds.height),
            ),
            child: Text(
              '<Dev/>',
              style: GoogleFonts.poppins(
                fontSize: 28,
                fontWeight: FontWeight.bold,
                color: Colors.white,
              ),
            ),
          ),
          const Spacer(),

          // Nav items
          ..._navItems.asMap().entries.map((entry) {
            final index = entry.key;
            final item = entry.value;
            final isSelected = widget.currentIndex == index;

            return Padding(
              padding: const EdgeInsets.symmetric(horizontal: 12),
              child: _buildNavButton(
                title: item.title,
                isSelected: isSelected,
                onTap: () => widget.onItemSelected(index),
              ),
            );
          }),

          const SizedBox(width: 20),

          // Theme toggle
          IconButton(
            onPressed: () {
              setState(() => _isDarkMode = !_isDarkMode);
              // TODO: Implement theme switching
            },
            icon: Icon(
              _isDarkMode ? Icons.light_mode : Icons.dark_mode,
              color: AppColors.primaryPurple,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildMobileNavbar() {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
      decoration: BoxDecoration(
        color: Theme.of(context).scaffoldBackgroundColor.withValues(alpha: 0.9),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.05),
            blurRadius: 10,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Row(
        children: [
          // Logo
          ShaderMask(
            shaderCallback: (bounds) => AppColors.primaryGradient.createShader(
              Rect.fromLTWH(0, 0, bounds.width, bounds.height),
            ),
            child: Text(
              '<Dev/>',
              style: GoogleFonts.poppins(
                fontSize: 24,
                fontWeight: FontWeight.bold,
                color: Colors.white,
              ),
            ),
          ),
          const Spacer(),

          // Menu button
          IconButton(
            onPressed: () => _showMobileMenu(context),
            icon: const Icon(Icons.menu_rounded),
            color: AppColors.primaryPurple,
          ),
        ],
      ),
    );
  }

  Widget _buildNavButton({
    required String title,
    required bool isSelected,
    required VoidCallback onTap,
  }) {
    return MouseRegion(
      cursor: SystemMouseCursors.click,
      child: GestureDetector(
        onTap: onTap,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              title,
              style: GoogleFonts.poppins(
                fontSize: 16,
                fontWeight: isSelected ? FontWeight.w600 : FontWeight.w500,
                color: isSelected
                    ? AppColors.primaryPurple
                    : (Theme.of(context).brightness == Brightness.dark
                    ? AppColors.darkTextSecondary
                    : AppColors.lightTextSecondary),
              ),
            ),
            const SizedBox(height: 4),
            AnimatedContainer(
              duration: const Duration(milliseconds: 300),
              width: isSelected ? 30 : 0,
              height: 3,
              decoration: BoxDecoration(
                gradient: AppColors.primaryGradient,
                borderRadius: BorderRadius.circular(2),
              ),
            ),
          ],
        ),
      ),
    );
  }

  void _showMobileMenu(BuildContext context) {
    showModalBottomSheet(
      context: context,
      backgroundColor: Colors.transparent,
      builder: (context) => Container(
        decoration: BoxDecoration(
          color: Theme.of(context).scaffoldBackgroundColor,
          borderRadius: const BorderRadius.vertical(
            top: Radius.circular(20),
          ),
        ),
        padding: const EdgeInsets.symmetric(vertical: 20),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              width: 40,
              height: 4,
              decoration: BoxDecoration(
                color: Colors.grey[300],
                borderRadius: BorderRadius.circular(2),
              ),
            ),
            const SizedBox(height: 20),
            ..._navItems.asMap().entries.map((entry) {
              final index = entry.key;
              final item = entry.value;
              final isSelected = widget.currentIndex == index;

              return ListTile(
                leading: Icon(
                  item.icon,
                  color: isSelected
                      ? AppColors.primaryPurple
                      : Colors.grey,
                ),
                title: Text(
                  item.title,
                  style: GoogleFonts.poppins(
                    fontWeight: isSelected ? FontWeight.w600 : FontWeight.w500,
                    color: isSelected
                        ? AppColors.primaryPurple
                        : null,
                  ),
                ),
                onTap: () {
                  Navigator.pop(context);
                  widget.onItemSelected(index);
                },
              );
            }),
          ],
        ),
      ),
    );
  }
}

class NavItem {
  final String title;
  final IconData icon;

  NavItem({required this.title, required this.icon});
}
