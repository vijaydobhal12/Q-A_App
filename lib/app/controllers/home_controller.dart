import 'package:get/get.dart';

import '../data/models/questionnaire_model.dart';
import '../data/provider/api_provider.dart';

class HomeController extends GetxController {
  final _apiProvider = ApiProvider();
  final questionnaires = <Questionnaire>[].obs;
  final isLoading = true.obs;

  @override
  void onInit() {
    super.onInit();
    fetchQuestionnaires();
  }

  void fetchQuestionnaires() async {
    try {
      isLoading.value = true;
      questionnaires.value = await _apiProvider.getQuestionnaires();
    } catch (e) {
      Get.snackbar('Error', 'Failed to load questionnaires');
    } finally {
      isLoading.value = false;
    }
  }
}
