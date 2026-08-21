class QuestionModel {
  final String id;
  final String text;
  final String category;
  final String subCategory;
  final String type;
  final int order;
  final List<QuestionOptionModel> options;

  QuestionModel({
    required this.id,
    required this.text,
    required this.category,
    required this.subCategory,
    this.type = 'single_choice',
    this.order = 1,
    required this.options,
  });

  factory QuestionModel.fromJson(Map<String, dynamic> json) {
    return QuestionModel(
      id: json['_id'] ?? json['id'] ?? '',
      text: json['text'] ?? '',
      category: json['category'] ?? 'aptitude',
      subCategory: json['subCategory'] ?? 'general',
      type: json['type'] ?? 'single_choice',
      order: json['order'] ?? 1,
      options: (json['options'] as List<dynamic>?)
              ?.map((e) => QuestionOptionModel.fromJson(Map<String, dynamic>.from(e)))
              .toList() ??
          [],
    );
  }
}

class QuestionOptionModel {
  final String text;
  final int scoreValue;
  final String? interestTag;
  final Map<String, dynamic>? dimensionWeights;

  QuestionOptionModel({
    required this.text,
    this.scoreValue = 3,
    this.interestTag,
    this.dimensionWeights,
  });

  factory QuestionOptionModel.fromJson(Map<String, dynamic> json) {
    return QuestionOptionModel(
      text: json['text'] ?? '',
      scoreValue: json['scoreValue'] ?? 3,
      interestTag: json['interestTag'],
      dimensionWeights: json['dimensionWeights'] != null
          ? Map<String, dynamic>.from(json['dimensionWeights'])
          : null,
    );
  }
}
