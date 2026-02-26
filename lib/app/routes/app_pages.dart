import 'package:get/get.dart';
import '../bindings/bindings.dart';
import '../bindings/questionnaire_binding.dart';
import '../ui/screens/home_screen.dart';
import '../ui/screens/login/login_screen.dart';
import '../ui/screens/profile/profile_screen.dart';
import '../ui/screens/questionnaire/questionnaire_screen.dart';
import '../ui/screens/register/register_screen.dart';
import '../ui/screens/results/results_screen.dart';
import '../ui/screens/splash_screen.dart';
import 'app_routes.dart';

class AppPages {
  static final routes = [
    GetPage(
      name: AppRoutes.splash,
      page: () => const SplashScreen(),
      binding: AppBindings(),
    ),
    GetPage(
      name: AppRoutes.login,
      page: () => const LoginScreen(),
      binding: AppBindings(),
    ),
    GetPage(
      name: AppRoutes.register,
      page: () => const RegisterScreen(),
      binding: AppBindings(),
    ),
    GetPage(
      name: AppRoutes.home,
      page: () => const HomeScreen(),
      binding: AppBindings(),
    ),
    GetPage(
      name: AppRoutes.questionnaire,
      page: () => const QuestionnaireScreen(),
      binding: QuestionnaireBinding(),
    ),
    GetPage(
      name: AppRoutes.profile,
      page: () => const ProfileScreen(),
      binding: AppBindings(),
    ),
    GetPage(
      name: AppRoutes.results,
      page: () => const ResultsScreen(),
      binding: AppBindings(),
    ),
  ];
}
