import 'package:get/get.dart';

import '../data/local/local_storage_service.dart';
import '../data/models/submission_model.dart';
import '../data/user_service.dart';
import '../routes/app_routes.dart';

class ProfileController extends GetxController {
  final _userService = UserService();
  final _localStorageService = LocalStorageService();

  final userPhone = ''.obs;
  final submissions = <Submission>[].obs;

  @override
  void onInit() {
    super.onInit();
    _loadProfileData();
  }

  void _loadProfileData() async {
    userPhone.value = await _userService.getUser() ?? '';
    submissions.value = await _localStorageService.getSubmissions();
  }

  void logout() async {
    await _userService.clearUser();
    Get.offAllNamed(AppRoutes.login);
  }
}
