import 'package:flutter/material.dart';
import 'core/theme/app_theme.dart';
import 'presentation/screens/home/home_screen.dart';
import 'presentation/screens/about/about_screen.dart';
import 'presentation/screens/projects/projects_screen.dart';
import 'presentation/screens/projects/project_details_screen.dart';
import 'presentation/screens/skills/skills_screen.dart';
import 'presentation/screens/contact/contact_screen.dart';
import 'presentation/widgets/responsive_navbar.dart';

void main() {
  runApp(const MyPortfolioApp());
}

class MyPortfolioApp extends StatefulWidget {
  const MyPortfolioApp({super.key});

  @override
  State<MyPortfolioApp> createState() => _MyPortfolioAppState();
}

class _MyPortfolioAppState extends State<MyPortfolioApp> {
  bool _isDarkMode = false;

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter Portfolio',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.lightTheme(),
      darkTheme: AppTheme.darkTheme(),
      themeMode: _isDarkMode ? ThemeMode.dark : ThemeMode.light,
      home: MainScreen(
        isDarkMode: _isDarkMode,
        onThemeToggle: () {
          setState(() => _isDarkMode = !_isDarkMode);
        },
      ),
    );
  }
}

class MainScreen extends StatefulWidget {
  final bool isDarkMode;
  final VoidCallback onThemeToggle;

  const MainScreen({
    super.key,
    required this.isDarkMode,
    required this.onThemeToggle,
  });

  @override
  State<MainScreen> createState() => _MainScreenState();
}

class _MainScreenState extends State<MainScreen> {
  int _currentIndex = 0;

  void _navigateToIndex(int index) {
    setState(() => _currentIndex = index);
  }

  void _navigateToProjects() {
    setState(() => _currentIndex = 2); // Projects tab index
  }

  void _navigateToContact() {
    setState(() => _currentIndex = 4); // Contact tab index
  }

  void _navigateToProjectDetails(String projectId) {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => ProjectDetailsScreen(projectId: projectId),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final screens = [
      HomeScreen(
        onViewProjects: _navigateToProjects,
        onContactMe: _navigateToContact,
      ),
      const AboutScreen(),
      ProjectsScreen(onProjectTap: _navigateToProjectDetails),
      const SkillsScreen(),
      const ContactScreen(),
    ];

    return Scaffold(
      body: Column(
        children: [
          ResponsiveNavbar(
            currentIndex: _currentIndex,
            onItemSelected: _navigateToIndex,
          ),
          Expanded(
            child: screens[_currentIndex],
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: widget.onThemeToggle,
        child: Icon(
          widget.isDarkMode ? Icons.light_mode : Icons.dark_mode,
        ),
      ),
    );
  }
}
