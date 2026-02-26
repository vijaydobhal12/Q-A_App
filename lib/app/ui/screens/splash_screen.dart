import 'package:animated_splash_screen/animated_splash_screen.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:questionnaire/app/ui/screens/login/login_screen.dart';
import 'package:questionnaire/app/ui/utils/colors.dart';
import '../../controllers/splash_controller.dart';

class SplashScreen extends GetView<SplashController> {
  const SplashScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return AnimatedSplashScreen(
      splash: Image.network(
        'https://picsum.photos/250?image=9', // Replace with your logo
        errorBuilder: (context, error, stackTrace) => const Icon(Icons.error, size: 100),
      ),
      nextScreen: const LoginScreen(),
      splashTransition: SplashTransition.fadeTransition,
      backgroundColor: AppColors.surfaceColor,
      splashIconSize: 250,
    );
  }
}
