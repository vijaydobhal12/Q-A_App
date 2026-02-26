import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:questionnaire/app/ui/utils/colors.dart';
import 'package:questionnaire/app/ui/widgets/custom_button.dart';

import '../../../controllers/profile_controller.dart';

class ProfileScreen extends GetView<ProfileController> {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.backgroundColor,
      appBar: AppBar(
        title: const Text('Profile', style: TextStyle(fontWeight: FontWeight.bold)),
        backgroundColor: Colors.transparent,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () => Get.back(),
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Obx(() => Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Card(
              elevation: 4,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12),
              ),
              color: AppColors.surfaceColor,
              child: Padding(
                padding: const EdgeInsets.all(16.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text(
                      'User Details',
                      style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
                    ),
                    const SizedBox(height: 16.0),
                    Row(
                      children: [
                        Icon(Icons.phone_outlined, color: AppColors.secondaryTextColor),
                        const SizedBox(width: 8.0),
                        Text('Phone: ${controller.userPhone.value}', style: const TextStyle(fontSize: 16)),
                      ],
                    ),
                    const SizedBox(height: 8.0),
                    Row(
                      children: [
                        Icon(Icons.list_alt_outlined, color: AppColors.secondaryTextColor),
                        const SizedBox(width: 8.0),
                        Text('Total Questionnaires Filled: ${controller.submissions.length}', style: const TextStyle(fontSize: 16)),
                      ],
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 32.0),
            const Text(
              'Submission History',
              style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 16.0),
            Expanded(
              child: ListView.builder(
                itemCount: controller.submissions.length,
                itemBuilder: (context, index) {
                  final submission = controller.submissions[index];
                  return Card(
                    elevation: 2,
                    margin: const EdgeInsets.only(bottom: 8.0),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(8),
                    ),
                    color: AppColors.surfaceColor,
                    child: ListTile(
                      title: Text('Questionnaire ${submission.questionnaireId}'),
                      subtitle: Text('Submitted on: ${submission.submissionDate.toString()}'),
                    ),
                  );
                },
              ),
            ),
            const SizedBox(height: 16.0),
            CustomButton(
              text: 'Logout',
              onPressed: () => _showLogoutDialog(context),
            ),
          ],
        )),
      ),
    );
  }

  void _showLogoutDialog(BuildContext context) {
    Get.dialog(
      AlertDialog(
        title: const Text('Logout'),
        content: const Text('Are you sure you want to logout?'),
        actions: [
          TextButton(
            onPressed: () => Get.back(),
            child: const Text('Cancel'),
          ),
          ElevatedButton(
            onPressed: () {
              Get.back(); // Close the dialog
              controller.logout();
            },
            child: const Text('Logout'),
          ),
        ],
      ),
    );
  }
}
