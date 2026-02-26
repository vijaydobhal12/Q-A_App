class Questionnaire {
  final String id;
  final String title;
  final String description;

  Questionnaire({
    required this.id,
    required this.title,
    required this.description,
  });

  factory Questionnaire.fromJson(Map<String, dynamic> json) {
    return Questionnaire(
      id: json['id'] as String,
      title: json['title'] as String,
      description: json['description'] as String,
    );
  }
}
