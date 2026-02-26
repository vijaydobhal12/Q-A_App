import 'package:get/get.dart';

import '../data/models/submission_result.dart';
import '../routes/app_routes.dart';

class ResultsController extends GetxController {
  late final SubmissionResult result;
  late final String questionnaireId;

  @override
  void onInit() {
    super.onInit();
    final arguments = Get.arguments as Map<String, dynamic>;
    result = arguments['result'] as SubmissionResult;
    questionnaireId = arguments['questionnaireId'] as String;
  }

  void tryAgain() {
    Get.offNamed(AppRoutes.questionnaire, arguments: questionnaireId);
  }

  void goHome() {
    Get.offAllNamed(AppRoutes.home);
  }
}
