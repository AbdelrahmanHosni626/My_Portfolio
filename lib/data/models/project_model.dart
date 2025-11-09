import 'package:equatable/equatable.dart';

class ProjectModel extends Equatable {
  final String id;
  final String name;
  final String tagline;
  final String shortDescription;
  final String fullDescription;
  final String icon;
  final List<String> images;
  final List<TechStack> techStack;
  final List<String> platforms;
  final String year;
  final String duration;
  final String category;
  final List<Challenge> challenges;
  final List<String> features;
  final ProjectMetrics metrics;
  final ProjectLinks links;
  final int priority;
  final bool featured;
  final String status;

  const ProjectModel({
    required this.id,
    required this.name,
    required this.tagline,
    required this.shortDescription,
    required this.fullDescription,
    required this.icon,
    required this.images,
    required this.techStack,
    required this.platforms,
    required this.year,
    required this.duration,
    required this.category,
    required this.challenges,
    required this.features,
    required this.metrics,
    required this.links,
    required this.priority,
    required this.featured,
    required this.status,
  });

  factory ProjectModel.fromJson(Map<String, dynamic> json) {
    return ProjectModel(
      id: json['id'] as String,
      name: json['name'] as String,
      tagline: json['tagline'] as String,
      shortDescription: json['shortDescription'] as String,
      fullDescription: json['fullDescription'] as String,
      icon: json['icon'] as String,
      images: List<String>.from(json['images'] as List),
      techStack: (json['techStack'] as List)
          .map((e) => TechStack.fromJson(e as Map<String, dynamic>))
          .toList(),
      platforms: List<String>.from(json['platforms'] as List),
      year: json['year'] as String,
      duration: json['duration'] as String,
      category: json['category'] as String,
      challenges: (json['challenges'] as List)
          .map((e) => Challenge.fromJson(e as Map<String, dynamic>))
          .toList(),
      features: List<String>.from(json['features'] as List),
      metrics: ProjectMetrics.fromJson(json['metrics'] as Map<String, dynamic>),
      links: ProjectLinks.fromJson(json['links'] as Map<String, dynamic>),
      priority: json['priority'] as int,
      featured: json['featured'] as bool,
      status: json['status'] as String,
    );
  }

  @override
  List<Object?> get props => [
    id,
    name,
    tagline,
    shortDescription,
    fullDescription,
    icon,
    images,
    techStack,
    platforms,
    year,
    duration,
    category,
    challenges,
    features,
    metrics,
    links,
    priority,
    featured,
    status,
  ];
}

class TechStack extends Equatable {
  final String name;
  final String icon;
  final String color;

  const TechStack({
    required this.name,
    required this.icon,
    required this.color,
  });

  factory TechStack.fromJson(Map<String, dynamic> json) {
    return TechStack(
      name: json['name'] as String,
      icon: json['icon'] as String,
      color: json['color'] as String,
    );
  }

  @override
  List<Object?> get props => [name, icon, color];
}

class Challenge extends Equatable {
  final String title;
  final String problem;
  final String solution;
  final String impact;

  const Challenge({
    required this.title,
    required this.problem,
    required this.solution,
    required this.impact,
  });

  factory Challenge.fromJson(Map<String, dynamic> json) {
    return Challenge(
      title: json['title'] as String,
      problem: json['problem'] as String,
      solution: json['solution'] as String,
      impact: json['impact'] as String,
    );
  }

  @override
  List<Object?> get props => [title, problem, solution, impact];
}

class ProjectMetrics extends Equatable {
  final String downloads;
  final String rating;
  final String reviews;
  final int platforms;

  const ProjectMetrics({
    required this.downloads,
    required this.rating,
    required this.reviews,
    required this.platforms,
  });

  factory ProjectMetrics.fromJson(Map<String, dynamic> json) {
    return ProjectMetrics(
      downloads: json['downloads'] as String,
      rating: json['rating'] as String,
      reviews: json['reviews'] as String,
      platforms: json['platforms'] as int,
    );
  }

  @override
  List<Object?> get props => [downloads, rating, reviews, platforms];
}

class ProjectLinks extends Equatable {
  final String? playStore;
  final String? appStore;
  final String? github;
  final String? website;

  const ProjectLinks({
    this.playStore,
    this.appStore,
    this.github,
    this.website,
  });

  factory ProjectLinks.fromJson(Map<String, dynamic> json) {
    return ProjectLinks(
      playStore: json['playStore'] as String?,
      appStore: json['appStore'] as String?,
      github: json['github'] as String?,
      website: json['website'] as String?,
    );
  }

  @override
  List<Object?> get props => [playStore, appStore, github, website];
}
