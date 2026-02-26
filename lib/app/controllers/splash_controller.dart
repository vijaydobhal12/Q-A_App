import 'package:get/get.dart';

import '../data/user_service.dart';
import '../routes/app_routes.dart';

class SplashController extends GetxController {
  final _userService = UserService();

  @override
  void onInit() {
    super.onInit();
    _checkUser();
  }

  void _checkUser() async {
    await Future.delayed(const Duration(seconds: 2));
    final user = await _userService.getUser();
    if (user != null) {
      Get.offAllNamed(AppRoutes.home);
    } else {
      Get.offAllNamed(AppRoutes.login);
    }
  }
}
