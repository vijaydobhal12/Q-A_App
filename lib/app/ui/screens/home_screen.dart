import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:questionnaire/app/ui/utils/colors.dart';

import '../../controllers/home_controller.dart';
import '../../routes/app_routes.dart';

class HomeScreen extends GetView<HomeController> {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.backgroundColor,
      appBar: AppBar(
        title: const Text('Questionnaires', style: TextStyle(fontWeight: FontWeight.bold)),
        backgroundColor: Colors.transparent,
        elevation: 0,
        actions: [
          IconButton(
            onPressed: () {
              Get.toNamed(AppRoutes.profile);
            },
            icon: const Icon(Icons.person_outline),
          ),
        ],
      ),
      body: Obx(() {
        if (controller.isLoading.value) {
          return const Center(child: CircularProgressIndicator());
        }
        if (controller.questionnaires.isEmpty) {
          return const Center(child: Text('No questionnaires found.'));
        }
        return ListView.builder(
          padding: const EdgeInsets.all(16.0),
          itemCount: controller.questionnaires.length,
          itemBuilder: (context, index) {
            final questionnaire = controller.questionnaires[index];
            return Card(
              elevation: 4,
              margin: const EdgeInsets.only(bottom: 16.0),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12),
              ),
              color: AppColors.surfaceColor,
              child: ListTile(
                contentPadding: const EdgeInsets.all(16.0),
                title: Text(questionnaire.title, style: const TextStyle(fontWeight: FontWeight.bold)),
                subtitle: Padding(
                  padding: const EdgeInsets.only(top: 8.0),
                  child: Text(questionnaire.description),
                ),
                trailing: const Icon(Icons.arrow_forward_ios),
                onTap: () {
                  Get.toNamed(AppRoutes.questionnaire, arguments: questionnaire.id);
                },
              ),
            );
          },
        );
      }),
    );
  }
}
