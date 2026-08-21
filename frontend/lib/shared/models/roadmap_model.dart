class RoadmapModel {
  final String id;
  final String targetRole;
  final int overallProgress;
  final String aiRoadmapAdvice;
  final List<RoadmapPhaseModel> phases;

  RoadmapModel({
    required this.id,
    required this.targetRole,
    this.overallProgress = 0,
    this.aiRoadmapAdvice = '',
    this.phases = const [],
  });

  String get careerName => targetRole;
  double get progressPercentage => overallProgress.toDouble();

  factory RoadmapModel.fromJson(Map<String, dynamic> json) {
    return RoadmapModel(
      id: json['_id'] ?? json['id'] ?? '',
      targetRole: json['targetRole'] ?? 'Software Engineer',
      overallProgress: json['overallProgress'] ?? 0,
      aiRoadmapAdvice: json['aiRoadmapAdvice'] ?? '',
      phases: (json['phases'] as List<dynamic>?)
              ?.map((e) => RoadmapPhaseModel.fromJson(Map<String, dynamic>.from(e)))
              .toList() ??
          [],
    );
  }
}

class RoadmapPhaseModel {
  final int phaseNumber;
  final String title;
  final String duration;
  final String description;
  final bool completed;
  final List<String> skills;
  final List<RoadmapTaskModel> tasks;

  RoadmapPhaseModel({
    required this.phaseNumber,
    required this.title,
    required this.duration,
    this.description = '',
    this.completed = false,
    this.skills = const [],
    this.tasks = const [],
  });

  factory RoadmapPhaseModel.fromJson(Map<String, dynamic> json) {
    return RoadmapPhaseModel(
      phaseNumber: json['phaseNumber'] ?? 1,
      title: json['title'] ?? '',
      duration: json['duration'] ?? '0-3 Months',
      description: json['description'] ?? '',
      completed: json['completed'] ?? false,
      skills: (json['skills'] as List<dynamic>?)?.map((e) => e.toString()).toList() ?? [],
      tasks: (json['tasks'] as List<dynamic>?)
              ?.map((e) => RoadmapTaskModel.fromJson(Map<String, dynamic>.from(e)))
              .toList() ??
          [],
    );
  }
}

class RoadmapTaskModel {
  final String id;
  final String title;
  final String type; // learning, practice, quiz, project, milestone
  final String description;
  final int estimatedHours;
  final bool completed;

  RoadmapTaskModel({
    required this.id,
    required this.title,
    this.type = 'learning',
    this.description = '',
    this.estimatedHours = 10,
    this.completed = false,
  });

  bool get isCompleted => completed;

  factory RoadmapTaskModel.fromJson(Map<String, dynamic> json) {
    return RoadmapTaskModel(
      id: json['_id'] ?? json['id'] ?? '',
      title: json['title'] ?? '',
      type: json['type'] ?? 'learning',
      description: json['description'] ?? '',
      estimatedHours: json['estimatedHours'] ?? 10,
      completed: json['completed'] ?? false,
    );
  }
}
