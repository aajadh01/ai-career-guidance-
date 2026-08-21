class ChallengeModel {
  final String id;
  final String careerName;
  final String title;
  final String description;
  final String scenario;
  final String type;
  final String difficulty;
  final int estimatedMinutes;
  final String starterCode;
  final List<String> promptQuestions;

  ChallengeModel({
    required this.id,
    required this.careerName,
    required this.title,
    required this.description,
    required this.scenario,
    this.type = 'structured',
    this.difficulty = 'Intermediate',
    this.estimatedMinutes = 20,
    this.starterCode = '',
    this.promptQuestions = const [],
  });

  factory ChallengeModel.fromJson(Map<String, dynamic> json) {
    return ChallengeModel(
      id: json['_id'] ?? json['id'] ?? '',
      careerName: json['careerName'] ?? '',
      title: json['title'] ?? '',
      description: json['description'] ?? '',
      scenario: json['scenario'] ?? '',
      type: json['type'] ?? 'structured',
      difficulty: json['difficulty'] ?? 'Intermediate',
      estimatedMinutes: json['estimatedMinutes'] ?? 20,
      starterCode: json['starterCode'] ?? '',
      promptQuestions: (json['promptQuestions'] as List<dynamic>?)?.map((e) => e.toString()).toList() ?? [],
    );
  }
}

class ChallengeSubmissionResult {
  final String id;
  final int score;
  final int careerConfidence;
  final Map<String, int> scoresBreakdown;
  final List<String> strengths;
  final List<String> areasToImprove;
  final String aiFeedback;

  ChallengeSubmissionResult({
    required this.id,
    required this.score,
    required this.careerConfidence,
    required this.scoresBreakdown,
    this.strengths = const [],
    this.areasToImprove = const [],
    this.aiFeedback = '',
  });

  factory ChallengeSubmissionResult.fromJson(Map<String, dynamic> json) {
    final rawBreakdown = json['scoresBreakdown'] as Map<String, dynamic>? ?? {};
    final Map<String, int> breakdown = {};
    rawBreakdown.forEach((k, v) {
      breakdown[k] = (v as num).toInt();
    });

    return ChallengeSubmissionResult(
      id: json['_id'] ?? json['id'] ?? '',
      score: json['score'] ?? 75,
      careerConfidence: json['careerConfidence'] ?? 75,
      scoresBreakdown: breakdown,
      strengths: (json['strengths'] as List<dynamic>?)?.map((e) => e.toString()).toList() ?? [],
      areasToImprove: (json['areasToImprove'] as List<dynamic>?)?.map((e) => e.toString()).toList() ?? [],
      aiFeedback: json['aiFeedback'] ?? '',
    );
  }
}
