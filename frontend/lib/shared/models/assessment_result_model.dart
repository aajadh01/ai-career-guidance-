class AssessmentResultModel {
  final String id;
  final int version;
  final Map<String, double> careerDNA;
  final Map<String, int> categoryScores;
  final List<String> strengths;
  final List<String> weaknesses;
  final String aiSummary;
  final DateTime? completedAt;

  AssessmentResultModel({
    required this.id,
    this.version = 1,
    required this.careerDNA,
    required this.categoryScores,
    this.strengths = const [],
    this.weaknesses = const [],
    this.aiSummary = '',
    this.completedAt,
  });

  factory AssessmentResultModel.fromJson(Map<String, dynamic> json) {
    final rawDNA = json['careerDNA'] as Map<String, dynamic>? ?? {};
    final Map<String, double> parsedDNA = {};
    rawDNA.forEach((k, v) {
      parsedDNA[k] = (v as num).toDouble();
    });

    final rawScores = json['scores'] as Map<String, dynamic>? ?? {};
    final Map<String, int> parsedScores = {};
    rawScores.forEach((k, v) {
      parsedScores[k] = (v as num).toInt();
    });

    return AssessmentResultModel(
      id: json['_id'] ?? json['id'] ?? '',
      version: json['version'] ?? 1,
      careerDNA: parsedDNA,
      categoryScores: parsedScores,
      strengths: (json['strengths'] as List<dynamic>?)?.map((e) => e.toString()).toList() ?? [],
      weaknesses: (json['weaknesses'] as List<dynamic>?)?.map((e) => e.toString()).toList() ?? [],
      aiSummary: json['aiSummary'] ?? '',
      completedAt: json['completedAt'] != null ? DateTime.tryParse(json['completedAt']) : null,
    );
  }
}
