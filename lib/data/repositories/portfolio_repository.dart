import 'dart:convert';
import 'package:flutter/services.dart';
import '../models/project_model.dart';

class PortfolioRepository {
  // Singleton pattern
  static final PortfolioRepository _instance = PortfolioRepository._internal();
  factory PortfolioRepository() => _instance;
  PortfolioRepository._internal();

  List<ProjectModel>? _cachedProjects;

  /// Load all projects from JSON file
  Future<List<ProjectModel>> getAllProjects() async {
    if (_cachedProjects != null) {
      return _cachedProjects!;
    }

    try {
      final String jsonString = await rootBundle.loadString('assets/data/projects.json');
      final Map<String, dynamic> jsonData = json.decode(jsonString);
      final List<dynamic> projectsJson = jsonData['projects'] as List;

      _cachedProjects = projectsJson
          .map((json) => ProjectModel.fromJson(json as Map<String, dynamic>))
          .toList();

      // Sort by priority (ascending - lower number = higher priority)
      _cachedProjects!.sort((a, b) => a.priority.compareTo(b.priority));

      return _cachedProjects!;
    } catch (e) {
      throw Exception('Failed to load projects: $e');
    }
  }

  /// Get featured projects only
  Future<List<ProjectModel>> getFeaturedProjects() async {
    final allProjects = await getAllProjects();
    return allProjects.where((project) => project.featured).toList();
  }

  /// Get project by ID
  Future<ProjectModel?> getProjectById(String id) async {
    final allProjects = await getAllProjects();
    try {
      return allProjects.firstWhere((project) => project.id == id);
    } catch (e) {
      return null;
    }
  }

  /// Get projects by technology
  Future<List<ProjectModel>> getProjectsByTech(String techName) async {
    final allProjects = await getAllProjects();
    return allProjects.where((project) {
      return project.techStack.any(
            (tech) => tech.name.toLowerCase().contains(techName.toLowerCase()),
      );
    }).toList();
  }

  /// Get projects by year
  Future<List<ProjectModel>> getProjectsByYear(String year) async {
    final allProjects = await getAllProjects();
    return allProjects.where((project) => project.year == year).toList();
  }

  /// Get projects by platform
  Future<List<ProjectModel>> getProjectsByPlatform(String platform) async {
    final allProjects = await getAllProjects();
    return allProjects.where((project) {
      return project.platforms.any(
            (p) => p.toLowerCase() == platform.toLowerCase(),
      );
    }).toList();
  }

  /// Get all unique technologies used across projects
  Future<Set<String>> getAllTechnologies() async {
    final allProjects = await getAllProjects();
    final Set<String> technologies = {};

    for (var project in allProjects) {
      for (var tech in project.techStack) {
        technologies.add(tech.name);
      }
    }

    return technologies;
  }

  /// Clear cache (useful for refresh)
  void clearCache() {
    _cachedProjects = null;
  }

  /// Get project statistics
  Future<Map<String, dynamic>> getStatistics() async {
    final allProjects = await getAllProjects();
    final technologies = await getAllTechnologies();

    int totalDownloads = 0;
    double totalRating = 0.0;
    int ratedProjects = 0;

    for (var project in allProjects) {
      // Parse downloads (remove + and convert to int)
      final downloads = project.metrics.downloads.replaceAll('+', '');
      totalDownloads += int.tryParse(downloads) ?? 0;

      // Parse rating
      final rating = double.tryParse(project.metrics.rating);
      if (rating != null) {
        totalRating += rating;
        ratedProjects++;
      }
    }

    return {
      'totalProjects': allProjects.length,
      'featuredProjects': allProjects.where((p) => p.featured).length,
      'technologies': technologies.length,
      'totalDownloads': totalDownloads,
      'averageRating': ratedProjects > 0 ? totalRating / ratedProjects : 0.0,
    };
  }
}
