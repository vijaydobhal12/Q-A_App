import 'package:hive_flutter/hive_flutter.dart';
import 'package:path_provider/path_provider.dart';

import '../models/submission_model.dart';

class LocalStorageService {
  static const String _submissionsBoxName = 'submissions';

  Future<void> init() async {
    final appDocumentDir = await getApplicationDocumentsDirectory();
    await Hive.initFlutter(appDocumentDir.path);
    Hive.registerAdapter(SubmissionAdapter());
    await Hive.openBox<Submission>(_submissionsBoxName);
  }

  Future<void> saveSubmission(Submission submission) async {
    final box = Hive.box<Submission>(_submissionsBoxName);
    await box.add(submission);
  }

  Future<List<Submission>> getSubmissions() async {
    final box = Hive.box<Submission>(_submissionsBoxName);
    return box.values.toList();
  }
}
