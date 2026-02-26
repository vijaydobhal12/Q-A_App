import 'package:flutter/scheduler.dart';
import 'package:geolocator/geolocator.dart';
import 'package:get/get.dart';

import '../data/local/local_storage_service.dart';
import '../data/models/question_model.dart';
import '../data/models/submission_model.dart';
import '../data/models/submission_result.dart';
import '../data/provider/api_provider.dart';
import '../routes/app_routes.dart';

class QuestionnaireController extends GetxController {
  final questions = <Question>[].obs;
  final isLoading = true.obs;
  final apiProvider = ApiProvider();
  final localStorageService = LocalStorageService();
  late final String questionnaireId;

  @override
  void onInit() {
    super.onInit();
    if (Get.arguments is String) {
      questionnaireId = Get.arguments;
      fetchQuestions();
    } else {
      SchedulerBinding.instance.addPostFrameCallback((_) {
        Get.snackbar('Error', 'Invalid questionnaire ID.');
      });
      isLoading.value = false;
    }
  }

  void fetchQuestions() async {
    try {
      isLoading.value = true;
      final fetchedQuestions = await apiProvider.getQuestions(questionnaireId);
      if (fetchedQuestions.isNotEmpty) {
        questions.value = fetchedQuestions;
      } else {
        SchedulerBinding.instance.addPostFrameCallback((_) {
          Get.snackbar('Error', 'No questions found for this questionnaire.');
        });
      }
    } catch (e) {
      SchedulerBinding.instance.addPostFrameCallback((_) {
        Get.snackbar('Error', 'Failed to load questions: \${e.toString()}');
      });
    } finally {
      isLoading.value = false;
    }
  }

  void selectAnswer(int questionIndex, String option) {
    questions[questionIndex].selectedOption = option;
    questions.refresh();
  }

  void submit() async {
    if (questions.every((q) => q.selectedOption != null)) {
      int score = 0;
      for (var q in questions) {
        if (q.selectedOption == q.correctAnswer) {
          score++;
        }
      }

      final result = SubmissionResult(
        score: score,
        totalQuestions: questions.length,
      );

      try {
        final position = await _determinePosition();
        final submission = Submission(
          questionnaireId: questionnaireId,
          submissionDate: DateTime.now(),
          answers: {
            for (var q in questions) q.questionText: q.selectedOption!
          },
          latitude: position.latitude,
          longitude: position.longitude,
        );
        await localStorageService.saveSubmission(submission);
        SchedulerBinding.instance.addPostFrameCallback((_) {
          Get.offNamed(
            AppRoutes.results,
            arguments: {
              'result': result,
              'questionnaireId': questionnaireId,
            },
          );
        });
      } catch (e) {
        SchedulerBinding.instance.addPostFrameCallback((_) {
          Get.snackbar('Error', e.toString());
        });
      }
    } else {
      SchedulerBinding.instance.addPostFrameCallback((_) {
        Get.snackbar('Error', 'Please answer all questions before submitting.');
      });
    }
  }

  Future<Position> _determinePosition() async {
    bool serviceEnabled;
    LocationPermission permission;

    serviceEnabled = await Geolocator.isLocationServiceEnabled();
    if (!serviceEnabled) {
      return Future.error('Location services are disabled.');
    }

    permission = await Geolocator.checkPermission();
    if (permission == LocationPermission.denied) {
      permission = await Geolocator.requestPermission();
      if (permission == LocationPermission.denied) {
        return Future.error('Location permissions are denied');
      }
    }

    if (permission == LocationPermission.deniedForever) {
      return Future.error(
          'Location permissions are permanently denied, we cannot request permissions.');
    }

    return await Geolocator.getCurrentPosition();
  }
}
