import 'package:equatable/equatable.dart';

class SkillCategory extends Equatable {
  final String name;
  final List<Skill> skills;

  const SkillCategory({
    required this.name,
    required this.skills,
  });

  @override
  List<Object?> get props => [name, skills];
}

class Skill extends Equatable {
  final String name;
  final String icon;
  final int proficiency; // 1-100
  final String color;
  final String? description;

  const Skill({
    required this.name,
    required this.icon,
    required this.proficiency,
    required this.color,
    this.description,
  });

  factory Skill.fromJson(Map<String, dynamic> json) {
    return Skill(
      name: json['name'] as String,
      icon: json['icon'] as String,
      proficiency: json['proficiency'] as int,
      color: json['color'] as String,
      description: json['description'] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'name': name,
      'icon': icon,
      'proficiency': proficiency,
      'color': color,
      'description': description,
    };
  }

  @override
  List<Object?> get props => [name, icon, proficiency, color, description];
}
