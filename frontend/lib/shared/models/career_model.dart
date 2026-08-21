class CareerModel {
  final String id;
  final String name;
  final String category;
  final String icon;
  final String description;
  final String salaryDisplay;
  final String growthRate;
  final String demandLevel;
  final String workEnvironment;
  final int matchScore;
  final List<String> entryRoles;
  final List<String> midRoles;
  final List<String> seniorRoles;
  final List<String> educationRequirements;
  final List<CareerSkillRequirement> requiredSkills;
  final List<String> strengthFactors;
  final List<String> gapFactors;
  final String? aiExplanation;

  CareerModel({
    required this.id,
    required this.name,
    required this.category,
    this.icon = 'code',
    required this.description,
    this.salaryDisplay = '\$80k - \$150k / yr',
    this.growthRate = 'High Growth',
    this.demandLevel = 'High',
    this.workEnvironment = 'Hybrid / Tech Teams',
    this.matchScore = 75,
    this.entryRoles = const [],
    this.midRoles = const [],
    this.seniorRoles = const [],
    this.educationRequirements = const [],
    this.requiredSkills = const [],
    this.strengthFactors = const [],
    this.gapFactors = const [],
    this.aiExplanation,
  });

  factory CareerModel.fromJson(Map<String, dynamic> json) {
    // Handle both direct career and nested ranked career structure
    final careerData = json['career'] is Map<String, dynamic> ? json['career'] : json;
    final int score = json['score'] ?? (careerData['matchScore'] ?? 75);

    return CareerModel(
      id: careerData['_id'] ?? careerData['id'] ?? '',
      name: careerData['name'] ?? '',
      category: careerData['category'] ?? 'Technology',
      icon: careerData['icon'] ?? 'code',
      description: careerData['description'] ?? '',
      salaryDisplay: careerData['salaryRange'] is Map
          ? (careerData['salaryRange']['display'] ?? '\$80k - \$150k / yr')
          : (careerData['salaryDisplay'] ?? '\$80k - \$150k / yr'),
      growthRate: careerData['growthRate'] ?? 'High Growth',
      demandLevel: careerData['demandLevel'] ?? 'High',
      workEnvironment: careerData['workEnvironment'] ?? 'Hybrid / Tech Teams',
      matchScore: score,
      entryRoles: (careerData['roles']?['entryLevel'] as List<dynamic>?)?.map((e) => e.toString()).toList() ?? [],
      midRoles: (careerData['roles']?['midLevel'] as List<dynamic>?)?.map((e) => e.toString()).toList() ?? [],
      seniorRoles: (careerData['roles']?['seniorLevel'] as List<dynamic>?)?.map((e) => e.toString()).toList() ?? [],
      educationRequirements: (careerData['educationRequirements'] as List<dynamic>?)?.map((e) => e.toString()).toList() ?? [],
      requiredSkills: (careerData['requiredSkills'] as List<dynamic>?)
              ?.map((e) => CareerSkillRequirement.fromJson(Map<String, dynamic>.from(e)))
              .toList() ??
          [],
      strengthFactors: (json['strengthFactors'] as List<dynamic>?)?.map((e) => e.toString()).toList() ?? [],
      gapFactors: (json['gapFactors'] as List<dynamic>?)?.map((e) => e.toString()).toList() ?? [],
      aiExplanation: json['aiExplanation'],
    );
  }
}

class CareerSkillRequirement {
  final String name;
  final int requiredLevel;
  final double weight;
  final String category;

  CareerSkillRequirement({
    required this.name,
    required this.requiredLevel,
    this.weight = 1.0,
    this.category = 'Technical',
  });

  factory CareerSkillRequirement.fromJson(Map<String, dynamic> json) {
    return CareerSkillRequirement(
      name: json['name'] ?? '',
      requiredLevel: json['requiredLevel'] ?? 70,
      weight: (json['weight'] as num?)?.toDouble() ?? 1.0,
      category: json['category'] ?? 'Technical',
    );
  }
}
