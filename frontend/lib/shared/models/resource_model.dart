class ResourceModel {
  final String id;
  final String title;
  final String description;
  final String type; // Courses, Videos, Books, Articles, Practice, Projects
  final String careerCategory;
  final List<String> skills;
  final String difficulty;
  final String provider;
  final String url;
  final String estimatedDuration;
  final double rating;
  final bool isFree;

  ResourceModel({
    required this.id,
    required this.title,
    required this.description,
    this.type = 'Courses',
    this.careerCategory = 'All',
    this.skills = const [],
    this.difficulty = 'Beginner',
    this.provider = 'Online Platform',
    this.url = '',
    this.estimatedDuration = '4 Weeks',
    this.rating = 4.8,
    this.isFree = true,
  });

  factory ResourceModel.fromJson(Map<String, dynamic> json) {
    return ResourceModel(
      id: json['_id'] ?? json['id'] ?? '',
      title: json['title'] ?? '',
      description: json['description'] ?? '',
      type: json['type'] ?? 'Courses',
      careerCategory: json['careerCategory'] ?? 'All',
      skills: (json['skills'] as List<dynamic>?)?.map((e) => e.toString()).toList() ?? [],
      difficulty: json['difficulty'] ?? 'Beginner',
      provider: json['provider'] ?? 'Online Platform',
      url: json['url'] ?? '',
      estimatedDuration: json['estimatedDuration'] ?? '4 Weeks',
      rating: (json['rating'] as num?)?.toDouble() ?? 4.8,
      isFree: json['isFree'] ?? true,
    );
  }
}
