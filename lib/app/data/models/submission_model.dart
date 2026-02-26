import 'package:hive/hive.dart';
part 'submission_model.g.dart';

@HiveType(typeId: 0)
class Submission extends HiveObject {
  @HiveField(0)
  final String questionnaireId;

  @HiveField(1)
  final DateTime submissionDate;

  @HiveField(2)
  final Map<String, String> answers;

  @HiveField(3)
  final double latitude;

  @HiveField(4)
  final double longitude;

  Submission({
    required this.questionnaireId,
    required this.submissionDate,
    required this.answers,
    required this.latitude,
    required this.longitude,
  });
}
