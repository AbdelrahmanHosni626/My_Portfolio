import '../models/skill_model.dart';

class SkillsRepository {
  static final SkillsRepository _instance = SkillsRepository._internal();
  factory SkillsRepository() => _instance;
  SkillsRepository._internal();

  List<SkillCategory> getSkills() {
    return [
      SkillCategory(
        name: 'Mobile Development',
        skills: [
          const Skill(
            name: 'Flutter',
            icon: 'flutter',
            proficiency: 95,
            color: '#02569B',
            description: 'Expert in Flutter framework for cross-platform development',
          ),
          const Skill(
            name: 'Dart',
            icon: 'dart',
            proficiency: 95,
            color: '#0175C2',
            description: 'Advanced Dart programming skills',
          ),
          const Skill(
            name: 'Android',
            icon: 'android',
            proficiency: 85,
            color: '#3DDC84',
            description: 'Native Android development experience',
          ),
          const Skill(
            name: 'iOS',
            icon: 'apple',
            proficiency: 80,
            color: '#000000',
            description: 'iOS development and app deployment',
          ),
        ],
      ),
      SkillCategory(
        name: 'State Management',
        skills: [
          const Skill(
            name: 'Bloc & Cubit',
            icon: 'bloc',
            proficiency: 90,
            color: '#00D4FF',
            description: 'Advanced state management with BLoC pattern',
          ),
          const Skill(
            name: 'Provider',
            icon: 'provider',
            proficiency: 85,
            color: '#FF6C37',
            description: 'State management with Provider',
          ),
          const Skill(
            name: 'Riverpod',
            icon: 'riverpod',
            proficiency: 75,
            color: '#00ACC1',
            description: 'Modern state management solution',
          ),
        ],
      ),
      SkillCategory(
        name: 'Backend & APIs',
        skills: [
          const Skill(
            name: 'REST APIs',
            icon: 'api',
            proficiency: 90,
            color: '#FF6C37',
            description: 'RESTful API integration and development',
          ),
          const Skill(
            name: 'Firebase',
            icon: 'firebase',
            proficiency: 85,
            color: '#FFCA28',
            description: 'Firebase services (Auth, Firestore, FCM, etc.)',
          ),
          const Skill(
            name: 'WebSocket',
            icon: 'websocket',
            proficiency: 80,
            color: '#010101',
            description: 'Real-time communication with WebSocket',
          ),
          const Skill(
            name: 'GraphQL',
            icon: 'graphql',
            proficiency: 70,
            color: '#E10098',
            description: 'GraphQL API integration',
          ),
        ],
      ),
      SkillCategory(
        name: 'Database',
        skills: [
          const Skill(
            name: 'Hive',
            icon: 'database',
            proficiency: 85,
            color: '#FFA000',
            description: 'Local database with Hive',
          ),
          const Skill(
            name: 'SQLite',
            icon: 'sqlite',
            proficiency: 80,
            color: '#003B57',
            description: 'SQLite database management',
          ),
          const Skill(
            name: 'Firestore',
            icon: 'firestore',
            proficiency: 85,
            color: '#FFCA28',
            description: 'Cloud Firestore database',
          ),
        ],
      ),
      SkillCategory(
        name: 'UI/UX & Design',
        skills: [
          const Skill(
            name: 'Material Design',
            icon: 'material',
            proficiency: 90,
            color: '#757575',
            description: 'Material Design principles and components',
          ),
          const Skill(
            name: 'Custom Animations',
            icon: 'animation',
            proficiency: 85,
            color: '#FF4081',
            description: 'Creating smooth custom animations',
          ),
          const Skill(
            name: 'Responsive Design',
            icon: 'responsive',
            proficiency: 90,
            color: '#4CAF50',
            description: 'Building responsive layouts for all screen sizes',
          ),
          const Skill(
            name: 'Figma',
            icon: 'figma',
            proficiency: 75,
            color: '#F24E1E',
            description: 'UI/UX design with Figma',
          ),
        ],
      ),
      SkillCategory(
        name: 'Tools & Others',
        skills: [
          const Skill(
            name: 'Git & GitHub',
            icon: 'git',
            proficiency: 90,
            color: '#F05032',
            description: 'Version control and collaboration',
          ),
          const Skill(
            name: 'Google Maps',
            icon: 'maps',
            proficiency: 80,
            color: '#4285F4',
            description: 'Maps integration and location services',
          ),
          const Skill(
            name: 'Crashlytics',
            icon: 'crashlytics',
            proficiency: 80,
            color: '#F57C00',
            description: 'Crash reporting and analytics',
          ),
          const Skill(
            name: 'CI/CD',
            icon: 'cicd',
            proficiency: 75,
            color: '#2088FF',
            description: 'Continuous Integration and Deployment',
          ),
        ],
      ),
    ];
  }

  List<String> getAllSkillNames() {
    final skills = getSkills();
    final List<String> names = [];

    for (var category in skills) {
      for (var skill in category.skills) {
        names.add(skill.name);
      }
    }

    return names;
  }

  int getTotalSkillsCount() {
    return getSkills().fold(0, (sum, category) => sum + category.skills.length);
  }
}
