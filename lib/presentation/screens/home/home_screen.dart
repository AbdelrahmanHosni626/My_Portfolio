import 'package:flutter/material.dart';
import 'package:my_portofolio/presentation/screens/home/widgets/hero_section.dart';

class HomeScreen extends StatelessWidget {
  final VoidCallback onViewProjects;
  final VoidCallback onContactMe;

  const HomeScreen({
    super.key,
    required this.onViewProjects,
    required this.onContactMe,
  });

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      child: Column(
        children: [
          HeroSection(
            onViewProjects: onViewProjects,
            onContactMe: onContactMe,
          ),
          // Add more sections here (featured projects, testimonials, etc.)
        ],
      ),
    );
  }
}
