class UserModel {
  final String id;
  final String name;
  final String email;
  final bool onboardingCompleted;
  final bool assessmentCompleted;
  final String? selectedCareerId;
  final Map<String, dynamic>? education;
  final List<String> interests;
  final List<String> goals;
  final List<UserSkill> skills;

  UserModel({
    required this.id,
    required this.name,
    required this.email,
    this.onboardingCompleted = false,
    this.assessmentCompleted = false,
    this.selectedCareerId,
    this.education,
    this.interests = const [],
    this.goals = const [],
    this.skills = const [],
  });

  factory UserModel.fromJson(Map<String, dynamic> json) {
    return UserModel(
      id: json['_id'] ?? json['id'] ?? '',
      name: json['name'] ?? '',
      email: json['email'] ?? '',
      onboardingCompleted: json['onboardingCompleted'] ?? false,
      assessmentCompleted: json['assessmentCompleted'] ?? false,
      selectedCareerId: json['selectedCareerId'] is Map
          ? json['selectedCareerId']['_id']
          : json['selectedCareerId']?.toString(),
      education: json['education'] != null ? Map<String, dynamic>.from(json['education']) : null,
      interests: (json['interests'] as List<dynamic>?)?.map((e) => e.toString()).toList() ?? [],
      goals: (json['goals'] as List<dynamic>?)?.map((e) => e.toString()).toList() ?? [],
      skills: (json['skills'] as List<dynamic>?)
              ?.map((e) => UserSkill.fromJson(Map<String, dynamic>.from(e)))
              .toList() ??
          [],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'email': email,
      'onboardingCompleted': onboardingCompleted,
      'assessmentCompleted': assessmentCompleted,
      'selectedCareerId': selectedCareerId,
      'education': education,
      'interests': interests,
      'goals': goals,
      'skills': skills.map((s) => s.toJson()).toList(),
    };
  }
}

class UserSkill {
  final String name;
  final int proficiency;
  final String category;

  UserSkill({
    required this.name,
    this.proficiency = 50,
    this.category = 'General',
  });

  factory UserSkill.fromJson(Map<String, dynamic> json) {
    return UserSkill(
      name: json['name'] ?? '',
      proficiency: json['proficiency'] ?? 50,
      category: json['category'] ?? 'General',
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'name': name,
      'proficiency': proficiency,
      'category': category,
    };
  }
}
