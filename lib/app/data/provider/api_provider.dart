import 'dart:convert';
import '../models/question_model.dart';
import '../models/questionnaire_model.dart';
import 'mock_data.dart';

List<Question> _parseQuestions(String jsonStr) {
  final List<dynamic> data = json.decode(jsonStr);
  return data.map((json) => Question.fromJson(json)).toList();
}

class ApiProvider {
  Future<List<Questionnaire>> getQuestionnaires() async {
    return MockData.getQuestionnaires();
  }

  Future<List<Question>> getQuestions(String questionnaireId) async {
    final allQuestions = _parseQuestions(MockData.questionsJson);
    return allQuestions
        .where((q) => q.questionnaireId == questionnaireId)
        .toList();
  }
}
