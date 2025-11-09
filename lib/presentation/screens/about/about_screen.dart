import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../../core/constants/app_colors.dart';
import '../../../core/constants/app_strings.dart';
import '../../../core/utils/responsive.dart';
import '../../animations/fade_in_animation.dart';

class AboutScreen extends StatelessWidget {
  const AboutScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      child: Padding(
        padding: EdgeInsets.symmetric(
          horizontal: Responsive.isMobile(context) ? 20 : 80,
          vertical: 60,
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Header
            FadeInAnimation(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    AppStrings.aboutTitle,
                    style: GoogleFonts.poppins(
                      fontSize: ResponsiveText.titleSize(context),
                      fontWeight: FontWeight.bold,
                      color: Theme.of(context).brightness == Brightness.dark
                          ? AppColors.darkText
                          : AppColors.lightText,
                    ),
                  ),
                  const SizedBox(height: 20),
                  Text(
                    AppStrings.aboutDescription,
                    style: GoogleFonts.poppins(
                      fontSize: ResponsiveText.bodySize(context),
                      height: 1.8,
                      color: Theme.of(context).brightness == Brightness.dark
                          ? AppColors.darkTextSecondary
                          : AppColors.lightTextSecondary,
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 60),

            // Statistics
            FadeInAnimation(
              delay: const Duration(milliseconds: 200),
              child: _buildStatistics(context),
            ),
            const SizedBox(height: 60),

            // Timeline
            FadeInAnimation(
              delay: const Duration(milliseconds: 400),
              child: _buildTimeline(context),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildStatistics(BuildContext context) {
    return Responsive(
      mobile: Column(
        children: [
          _buildStatCard(
            context: context,
            value: AppStrings.yearsExperience,
            label: AppStrings.experienceLabel,
            icon: Icons.work_history,
          ),
          const SizedBox(height: 20),
          _buildStatCard(
            context: context,
            value: AppStrings.projectsCompleted,
            label: AppStrings.projectsLabel,
            icon: Icons.check_circle,
          ),
          const SizedBox(height: 20),
          _buildStatCard(
            context: context,
            value: AppStrings.happyClients,
            label: AppStrings.clientsLabel,
            icon: Icons.people,
          ),
        ],
      ),
      desktop: Row(
        children: [
          Expanded(
            child: _buildStatCard(
              context: context,
              value: AppStrings.yearsExperience,
              label: AppStrings.experienceLabel,
              icon: Icons.work_history,
            ),
          ),
          const SizedBox(width: 30),
          Expanded(
            child: _buildStatCard(
              context: context,
              value: AppStrings.projectsCompleted,
              label: AppStrings.projectsLabel,
              icon: Icons.check_circle,
            ),
          ),
          const SizedBox(width: 30),
          Expanded(
            child: _buildStatCard(
              context: context,
              value: AppStrings.happyClients,
              label: AppStrings.clientsLabel,
              icon: Icons.people,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildStatCard({
    required BuildContext context,
    required String value,
    required String label,
    required IconData icon,
  }) {
    return Card(
      elevation: 4,
      child: Padding(
        padding: const EdgeInsets.all(32),
        child: Column(
          children: [
            Container(
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                gradient: AppColors.primaryGradient,
                shape: BoxShape.circle,
              ),
              child: Icon(icon, color: Colors.white, size: 40),
            ),
            const SizedBox(height: 20),
            Text(
              value,
              style: GoogleFonts.poppins(
                fontSize: 48,
                fontWeight: FontWeight.bold,
                color: AppColors.primaryPurple,
              ),
            ),
            const SizedBox(height: 8),
            Text(
              label,
              style: GoogleFonts.poppins(
                fontSize: 16,
                color: Theme.of(context).brightness == Brightness.dark
                    ? AppColors.darkTextSecondary
                    : AppColors.lightTextSecondary,
              ),
              textAlign: TextAlign.center,
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildTimeline(BuildContext context) {
    final experiences = [
      {
        'year': '2025',
        'title': 'Senior Flutter Developer',
        'description': 'Leading mobile app development projects with focus on scalability and performance.',
      },
      {
        'year': '2024',
        'title': 'Flutter Developer',
        'description': 'Developed multiple production-ready apps including Dazzify marketplace platform.',
      },
      {
        'year': '2023',
        'title': 'Mobile App Developer',
        'description': 'Started journey with Flutter, building cross-platform mobile applications.',
      },
    ];

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Experience Timeline',
          style: GoogleFonts.poppins(
            fontSize: 32,
            fontWeight: FontWeight.bold,
          ),
        ),
        const SizedBox(height: 40),
        ...experiences.map((exp) {
          return Padding(
            padding: const EdgeInsets.only(bottom: 40),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Year badge
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 20,
                    vertical: 10,
                  ),
                  decoration: BoxDecoration(
                    gradient: AppColors.primaryGradient,
                    borderRadius: BorderRadius.circular(25),
                  ),
                  child: Text(
                    exp['year']!,
                    style: GoogleFonts.poppins(
                      color: Colors.white,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
                const SizedBox(width: 20),

                // Content
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        exp['title']!,
                        style: GoogleFonts.poppins(
                          fontSize: 20,
                          fontWeight: FontWeight.bold,
                          color: AppColors.primaryPurple,
                        ),
                      ),
                      const SizedBox(height: 8),
                      Text(
                        exp['description']!,
                        style: GoogleFonts.poppins(
                          fontSize: 15,
                          height: 1.6,
                          color: Theme.of(context).brightness == Brightness.dark
                              ? AppColors.darkTextSecondary
                              : AppColors.lightTextSecondary,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          );
        }),
      ],
    );
  }
}
