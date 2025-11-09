import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../../../core/constants/app_colors.dart';
import '../../../../core/constants/app_strings.dart';
import '../../../../core/utils/responsive.dart';
import '../../../widgets/animated_text.dart';
import '../../../animations/fade_in_animation.dart';

class HeroSection extends StatelessWidget {
  final VoidCallback onViewProjects;
  final VoidCallback onContactMe;

  const HeroSection({
    super.key,
    required this.onViewProjects,
    required this.onContactMe,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      decoration: BoxDecoration(
        gradient: Theme.of(context).brightness == Brightness.dark
            ? AppColors.darkGradient
            : LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [
            AppColors.lightBackground,
            AppColors.primaryPurple.withValues(alpha: 0.05),
          ],
        ),
      ),
      child: Responsive(
        mobile: _buildMobileLayout(context),
        desktop: _buildDesktopLayout(context),
      ),
    );
  }

  Widget _buildDesktopLayout(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 80, vertical: 100),
      child: Row(
        children: [
          // Left side - Text content
          Expanded(
            flex: 3,
            child: _buildContent(context, crossAxisAlignment: CrossAxisAlignment.start),
          ),
          const SizedBox(width: 60),

          // Right side - Illustration
          Expanded(
            flex: 2,
            child: FadeInAnimation(
              delay: const Duration(milliseconds: 600),
              child: _buildIllustration(context),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildMobileLayout(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 60),
      child: Column(
        children: [
          _buildContent(context, crossAxisAlignment: CrossAxisAlignment.center),
          const SizedBox(height: 40),
          _buildIllustration(context),
        ],
      ),
    );
  }

  Widget _buildContent(BuildContext context, {required CrossAxisAlignment crossAxisAlignment}) {
    final isMobile = Responsive.isMobile(context);

    return Column(
      crossAxisAlignment: crossAxisAlignment,
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        // Greeting
        FadeInAnimation(
          delay: const Duration(milliseconds: 0),
          child: Text(
            AppStrings.greeting,
            style: GoogleFonts.poppins(
              fontSize: isMobile ? 18 : 24,
              fontWeight: FontWeight.w500,
              color: Theme.of(context).brightness == Brightness.dark
                  ? AppColors.darkTextSecondary
                  : AppColors.lightTextSecondary,
            ),
          ),
        ),
        const SizedBox(height: 12),

        // Name with gradient
        FadeInAnimation(
          delay: const Duration(milliseconds: 200),
          child: GradientText(
            text: AppStrings.name,
            gradient: AppColors.primaryGradient,
            style: GoogleFonts.poppins(
              fontSize: ResponsiveText.titleSize(context),
              fontWeight: FontWeight.bold,
            ),
          ),
        ),
        const SizedBox(height: 20),

        // Animated role text
        FadeInAnimation(
          delay: const Duration(milliseconds: 400),
          child: SizedBox(
            height: isMobile ? 40 : 50,
            child: AnimatedRoleText(
              roles: AppStrings.roles,
              textStyle: GoogleFonts.poppins(
                fontSize: ResponsiveText.subtitleSize(context),
                fontWeight: FontWeight.w600,
                color: AppColors.primaryPurple,
              ),
            ),
          ),
        ),
        const SizedBox(height: 30),

        // Description
        FadeInAnimation(
          delay: const Duration(milliseconds: 600),
          child: Text(
            AppStrings.heroDescription,
            style: GoogleFonts.poppins(
              fontSize: ResponsiveText.bodySize(context),
              color: Theme.of(context).brightness == Brightness.dark
                  ? AppColors.darkTextSecondary
                  : AppColors.lightTextSecondary,
              height: 1.6,
            ),
            textAlign: isMobile ? TextAlign.center : TextAlign.left,
          ),
        ),
        const SizedBox(height: 40),

        // Action buttons
        FadeInAnimation(
          delay: const Duration(milliseconds: 800),
          child: Wrap(
            spacing: 20,
            runSpacing: 20,
            alignment: isMobile ? WrapAlignment.center : WrapAlignment.start,
            children: [
              _buildPrimaryButton(
                context: context,
                text: AppStrings.viewProjects,
                onPressed: onViewProjects,
              ),
              _buildSecondaryButton(
                context: context,
                text: AppStrings.getInTouch,
                onPressed: onContactMe,
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildIllustration(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        gradient: AppColors.primaryGradient,
        boxShadow: [
          BoxShadow(
            color: AppColors.primaryPurple.withValues(alpha: 0.3),
            blurRadius: 40,
            spreadRadius: 10,
          ),
        ],
      ),
      child: Container(
        padding: const EdgeInsets.all(40),
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          color: Theme.of(context).scaffoldBackgroundColor,
        ),
        child: Icon(
          Icons.code,
          size: Responsive.isMobile(context) ? 80 : 120,
          color: AppColors.primaryPurple,
        ),
      ),
    );
  }

  Widget _buildPrimaryButton({
    required BuildContext context,
    required String text,
    required VoidCallback onPressed,
  }) {
    return Container(
      decoration: BoxDecoration(
        gradient: AppColors.primaryGradient,
        borderRadius: BorderRadius.circular(12),
        boxShadow: [
          BoxShadow(
            color: AppColors.primaryPurple.withValues(alpha: 0.3),
            blurRadius: 20,
            offset: const Offset(0, 10),
          ),
        ],
      ),
      child: ElevatedButton(
        onPressed: onPressed,
        style: ElevatedButton.styleFrom(
          backgroundColor: Colors.transparent,
          shadowColor: Colors.transparent,
          padding: const EdgeInsets.symmetric(horizontal: 32, vertical: 20),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
          ),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              text,
              style: GoogleFonts.poppins(
                fontSize: 16,
                fontWeight: FontWeight.w600,
                color: Colors.white,
              ),
            ),
            const SizedBox(width: 8),
            const Icon(Icons.arrow_forward_rounded, color: Colors.white),
          ],
        ),
      ),
    );
  }

  Widget _buildSecondaryButton({
    required BuildContext context,
    required String text,
    required VoidCallback onPressed,
  }) {
    return OutlinedButton(
      onPressed: onPressed,
      style: OutlinedButton.styleFrom(
        padding: const EdgeInsets.symmetric(horizontal: 32, vertical: 20),
        side: BorderSide(color: AppColors.primaryPurple, width: 2),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(12),
        ),
      ),
      child: Text(
        text,
        style: GoogleFonts.poppins(
          fontSize: 16,
          fontWeight: FontWeight.w600,
          color: AppColors.primaryPurple,
        ),
      ),
    );
  }
}
