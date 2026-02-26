import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../data/user_service.dart';
import '../routes/app_routes.dart';

class LoginController extends GetxController {
  final GlobalKey<FormState> formKey = GlobalKey<FormState>();

  final TextEditingController phoneController = TextEditingController();
  final TextEditingController passwordController = TextEditingController();
  final _userService = UserService();

  void login() async {
    if (formKey.currentState!.validate()) {
      await _userService.saveUser(phoneController.text);
      Get.offAllNamed(AppRoutes.home);
    }
  }

  @override
  void onClose() {
    phoneController.dispose();
    passwordController.dispose();
    super.onClose();
  }
}
