class Skill {
  final String name;
  final String level;
  final String image;
  final String description;
  final String duration;
  final int difficulty;
  final List<String> benefits;
  final List<String> requirements;

  Skill({
    required this.name,
    required this.level,
    required this.image,
    this.description = '',
    this.duration = '',
    this.difficulty = 1,
    this.benefits = const [],
    this.requirements = const [],
  });

  factory Skill.fromJson(Map<String, dynamic> json) {
    return Skill(
      name: json['name'] as String,
      level: json['level'] as String,
      image: json['image'] as String,
      description: json['description'] as String? ?? '',
      duration: json['duration'] as String? ?? '',
      difficulty: json['difficulty'] as int? ?? 1,
      benefits: json['benefits'] != null 
          ? List<String>.from(json['benefits'] as List)
          : [],
      requirements: json['requirements'] != null
          ? List<String>.from(json['requirements'] as List)
          : [],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'name': name,
      'level': level,
      'image': image,
      'description': description,
      'duration': duration,
      'difficulty': difficulty,
      'benefits': benefits,
      'requirements': requirements,
    };
  }
}
