import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../../data/models/project_model.dart';
import '../../../data/repositories/portfolio_repository.dart';
import '../../../core/constants/app_colors.dart';
import '../../../core/constants/app_strings.dart';
import '../../../core/utils/responsive.dart';
import '../../widgets/project_card.dart';

class ProjectsScreen extends StatefulWidget {
  final Function(String projectId) onProjectTap;

  const ProjectsScreen({
    super.key,
    required this.onProjectTap,
  });

  @override
  State<ProjectsScreen> createState() => _ProjectsScreenState();
}

class _ProjectsScreenState extends State<ProjectsScreen> {
  final _repository = PortfolioRepository();
  List<ProjectModel> _projects = [];
  List<ProjectModel> _filteredProjects = [];
  Set<String> _allTechnologies = {};
  String? _selectedTech;
  bool _isLoading = true;

  @override
  void initState() {
    super.initState();
    _loadProjects();
  }

  Future<void> _loadProjects() async {
    try {
      final projects = await _repository.getAllProjects();
      final technologies = await _repository.getAllTechnologies();

      setState(() {
        _projects = projects;
        _filteredProjects = projects;
        _allTechnologies = technologies;
        _isLoading = false;
      });
    } catch (e) {
      setState(() => _isLoading = false);
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Error loading projects: $e')),
        );
      }
    }
  }

  void _filterByTech(String? tech) {
    setState(() {
      _selectedTech = tech;
      if (tech == null) {
        _filteredProjects = _projects;
      } else {
        _filteredProjects = _projects.where((project) {
          return project.techStack.any(
                (t) => t.name.toLowerCase() == tech.toLowerCase(),
          );
        }).toList();
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    if (_isLoading) {
      return Center(
        child: CircularProgressIndicator(
          valueColor: AlwaysStoppedAnimation<Color>(AppColors.primaryPurple),
        ),
      );
    }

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
            _buildHeader(context),
            const SizedBox(height: 40),

            // Filter chips
            _buildFilterChips(),
            const SizedBox(height: 40),

            // Projects count
            Text(
              '${_filteredProjects.length} ${_filteredProjects.length == 1 ? 'Project' : 'Projects'}',
              style: GoogleFonts.poppins(
                fontSize: 18,
                fontWeight: FontWeight.w600,
                color: AppColors.primaryPurple,
              ),
            ),
            const SizedBox(height: 30),

            // Projects grid
            _buildProjectsGrid(),
          ],
        ),
      ),
    );
  }

  Widget _buildHeader(BuildContext context) {
    return TweenAnimationBuilder<double>(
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
            AppStrings.projectsTitle,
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
            AppStrings.projectsSubtitle,
            style: GoogleFonts.poppins(
              fontSize: ResponsiveText.bodySize(context),
              color: Theme.of(context).brightness == Brightness.dark
                  ? AppColors.darkTextSecondary
                  : AppColors.lightTextSecondary,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildFilterChips() {
    return Wrap(
      spacing: 12,
      runSpacing: 12,
      children: [
        _buildFilterChip(
          label: 'All',
          isSelected: _selectedTech == null,
          onTap: () => _filterByTech(null),
        ),
        ..._allTechnologies.map((tech) {
          return _buildFilterChip(
            label: tech,
            isSelected: _selectedTech == tech,
            onTap: () => _filterByTech(tech),
          );
        }),
      ],
    );
  }

  Widget _buildFilterChip({
    required String label,
    required bool isSelected,
    required VoidCallback onTap,
  }) {
    return GestureDetector(
      onTap: onTap,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 300),
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
        decoration: BoxDecoration(
          gradient: isSelected ? AppColors.primaryGradient : null,
          color: isSelected ? null : Colors.grey[200],
          borderRadius: BorderRadius.circular(25),
          border: Border.all(
            color: isSelected ? Colors.transparent : Colors.grey[300]!,
            width: 1,
          ),
        ),
        child: Text(
          label,
          style: GoogleFonts.poppins(
            fontSize: 14,
            fontWeight: FontWeight.w600,
            color: isSelected ? Colors.white : Colors.grey[700],
          ),
        ),
      ),
    );
  }

  Widget _buildProjectsGrid() {
    final columns = Responsive.isMobile(context)
        ? 1
        : Responsive.isTablet(context)
        ? 2
        : 3;

    return GridView.builder(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: columns,
        crossAxisSpacing: 30,
        mainAxisSpacing: 30,
        childAspectRatio: 0.6, // زودت المساحة عشان تحل مشكلة الـ overflow
      ),
      itemCount: _filteredProjects.length,
      itemBuilder: (context, index) {
        final project = _filteredProjects[index];

        // Simple animation without external library
        return TweenAnimationBuilder<double>(
          key: ValueKey(project.id),
          tween: Tween(begin: 0.0, end: 1.0),
          duration: Duration(milliseconds: 400 + (index * 100)),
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
          child: ProjectCard(
            project: project,
            onTap: () => widget.onProjectTap(project.id),
          ),
        );
      },
    );
  }
}
