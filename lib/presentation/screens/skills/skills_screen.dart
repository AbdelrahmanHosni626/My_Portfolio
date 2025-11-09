import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:my_portofolio/core/constants/app_colors.dart';
import 'package:my_portofolio/core/constants/app_strings.dart';
import 'package:my_portofolio/core/utils/responsive.dart';
import 'package:my_portofolio/data/repositories/skills_repository.dart';

class SkillsScreen extends StatefulWidget {
  const SkillsScreen({super.key});

  @override
  State<SkillsScreen> createState() => _SkillsScreenState();
}

class _SkillsScreenState extends State<SkillsScreen> {
  final _repository = SkillsRepository();

  @override
  Widget build(BuildContext context) {
    final skillCategories = _repository.getSkills();

    return SingleChildScrollView(
      child: Padding(
        padding: EdgeInsets.symmetric(
          horizontal: Responsive.isMobile(context) ? 20 : 80,
          vertical: 60,
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Header with simple animation
            TweenAnimationBuilder<double>(
              tween: Tween(begin: 0.0, end: 1.0),
              duration: const Duration(milliseconds: 600),
              builder: (context, value, child) {
                return Opacity(
                  opacity: value,
                  child: Transform.translate(
                    offset: Offset(0, 20 * (1 - value)),
                    child: child,
                  ),
                );
              },
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    AppStrings.skillsTitle,
                    style: GoogleFonts.poppins(
                      fontSize: ResponsiveText.titleSize(context),
                      fontWeight: FontWeight.bold,
                      color: Theme.of(context).brightness == Brightness.dark
                          ? AppColors.darkText
                          : AppColors.lightText,
                    ),
                  ),
                  const SizedBox(height: 12),
                  Text(
                    AppStrings.skillsSubtitle,
                    style: GoogleFonts.poppins(
                      fontSize: ResponsiveText.bodySize(context),
                      color: Theme.of(context).brightness == Brightness.dark
                          ? AppColors.darkTextSecondary
                          : AppColors.lightTextSecondary,
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 60),

            // Skill categories
            ...skillCategories.asMap().entries.map((entry) {
              final index = entry.key;
              final category = entry.value;

              return TweenAnimationBuilder<double>(
                key: ValueKey(category.name),
                tween: Tween(begin: 0.0, end: 1.0),
                duration: Duration(milliseconds: 600 + (index * 200)),
                builder: (context, value, child) {
                  return Opacity(
                    opacity: value,
                    child: Transform.translate(
                      offset: Offset(0, 30 * (1 - value)),
                      child: child,
                    ),
                  );
                },
                child: Padding(
                  padding: const EdgeInsets.only(bottom: 60),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        category.name,
                        style: GoogleFonts.poppins(
                          fontSize: 28,
                          fontWeight: FontWeight.bold,
                          color: AppColors.primaryPurple,
                        ),
                      ),
                      const SizedBox(height: 30),

                      // Skills Grid
                      GridView.builder(
                        shrinkWrap: true,
                        physics: const NeverScrollableScrollPhysics(),
                        gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                          crossAxisCount: Responsive.isMobile(context) ? 1 : 2,
                          crossAxisSpacing: 20,
                          mainAxisSpacing: 20,
                          childAspectRatio: 3,
                        ),
                        itemCount: category.skills.length,
                        itemBuilder: (context, skillIndex) {
                          final skill = category.skills[skillIndex];

                          // Staggered animation for each skill
                          return TweenAnimationBuilder<double>(
                            key: ValueKey(skill.name),
                            tween: Tween(begin: 0.0, end: 1.0),
                            duration: Duration(
                              milliseconds: 800 + (index * 200) + (skillIndex * 100),
                            ),
                            curve: Curves.easeOut,
                            builder: (context, value, child) {
                              return Opacity(
                                opacity: value,
                                child: Transform.scale(
                                  scale: 0.8 + (0.2 * value),
                                  child: child,
                                ),
                              );
                            },
                            child: _buildSkillBar(skill),
                          );
                        },
                      ),
                    ],
                  ),
                ),
              );
            }),
          ],
        ),
      ),
    );
  }

  Widget _buildSkillBar(skill) {
    final color = _getColorFromHex(skill.color);

    return Card(
      elevation: 2,
      child: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Row(
              children: [
                Icon(
                  _getIconFromName(skill.icon),
                  color: color,
                  size: 24,
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Text(
                    skill.name,
                    style: GoogleFonts.poppins(
                      fontSize: 16,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
                Text(
                  '${skill.proficiency}%',
                  style: GoogleFonts.poppins(
                    fontSize: 14,
                    fontWeight: FontWeight.bold,
                    color: color,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 12),

            // Progress bar with animation
            ClipRRect(
              borderRadius: BorderRadius.circular(10),
              child: TweenAnimationBuilder<double>(
                duration: const Duration(milliseconds: 1500),
                curve: Curves.easeInOut,
                tween: Tween<double>(
                  begin: 0,
                  end: skill.proficiency / 100,
                ),
                builder: (context, value, _) {
                  return LinearProgressIndicator(
                    value: value,
                    minHeight: 8,
                    backgroundColor: color.withValues(alpha: 0.2),
                    valueColor: AlwaysStoppedAnimation<Color>(color),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }

  Color _getColorFromHex(String hexColor) {
    hexColor = hexColor.replaceAll('#', '');
    return Color(int.parse('FF$hexColor', radix: 16));
  }

  IconData _getIconFromName(String iconName) {
    final Map<String, IconData> icons = {
      'flutter': Icons.flutter_dash,
      'dart': Icons.code,
      'android': Icons.android,
      'apple': Icons.apple,
      'firebase': Icons.local_fire_department,
      'api': Icons.api,
      'database': Icons.storage,
      'git': Icons.code_outlined,
      'maps': Icons.map,
      'figma': Icons.design_services,
      'bloc': Icons.widgets,
      'provider': Icons.settings,
      'riverpod': Icons.cached,
      'websocket': Icons.sync_alt,
      'graphql': Icons.graphic_eq,
      'sqlite': Icons.table_chart,
      'firestore': Icons.cloud,
      'material': Icons.palette,
      'animation': Icons.animation,
      'responsive': Icons.devices,
      'crashlytics': Icons.bug_report,
      'cicd': Icons.rocket_launch,
    };
    return icons[iconName] ?? Icons.code;
  }
}
