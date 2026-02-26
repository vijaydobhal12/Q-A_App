class Question {
  final String id;
  final String questionnaireId;
  final String questionText;
  final List<String> options;
  final String correctAnswer;
  String? selectedOption;

  Question({
    required this.id,
    required this.questionnaireId,
    required this.questionText,
    required this.options,
    required this.correctAnswer,
    this.selectedOption,
  });

  factory Question.fromJson(Map<String, dynamic> json) {
    return Question(
      id: json['id'] as String,
      questionnaireId: json['questionnaireId'] as String,
      questionText: json['question'] as String,
      options: List<String>.from(json['options'] as List<dynamic>),
      correctAnswer: json['correctAnswer'] as String,
    );
  }
}
