import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:percent_indicator/circular_percent_indicator.dart';
import 'package:questionnaire/app/ui/utils/colors.dart';
import 'package:questionnaire/app/ui/widgets/custom_button.dart';

import '../../../controllers/results_controller.dart';

class ResultsScreen extends GetView<ResultsController> {
  const ResultsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final double percentage = controller.result.totalQuestions > 0 ? controller.result.score / controller.result.totalQuestions : 0;
    return Scaffold(
      backgroundColor: AppColors.backgroundColor,
      appBar: AppBar(
        title: const Text('Results', style: TextStyle(fontWeight: FontWeight.bold)),
        backgroundColor: Colors.transparent,
        elevation: 0,
        automaticallyImplyLeading: false,
      ),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(24.0),
          child: Center(
            child: SingleChildScrollView(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Card(
                    elevation: 4,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                    color: AppColors.surfaceColor,
                    child: Padding(
                      padding: const EdgeInsets.all(24.0),
                      child: Column(
                        children: [
                          const Text(
                            'Congratulations!',
                            textAlign: TextAlign.center,
                            style: TextStyle(
                              fontSize: 28,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          const SizedBox(height: 24.0),
                          CircularPercentIndicator(
                            radius: 100.0,
                            lineWidth: 15.0,
                            animation: true,
                            percent: percentage,
                            center: Text(
                              '${(percentage * 100).toStringAsFixed(1)}%',
                              style: const TextStyle(fontSize: 40, fontWeight: FontWeight.bold),
                            ),
                            circularStrokeCap: CircularStrokeCap.round,
                            progressColor: Theme.of(context).primaryColor,
                            backgroundColor: AppColors.primaryColor.withOpacity(0.2),
                          ),
                          const SizedBox(height: 24.0),
                          Text(
                            'You answered ${controller.result.score} out of ${controller.result.totalQuestions} questions correctly!',
                            textAlign: TextAlign.center,
                            style: const TextStyle(
                              fontSize: 18,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                  const SizedBox(height: 48.0),
                  CustomButton(
                    text: 'Try Again',
                    onPressed: controller.tryAgain,
                  ),
                  const SizedBox(height: 16.0),
                  TextButton(
                    onPressed: controller.goHome,
                    child: Text(
                      'Go Home',
                      style: TextStyle(
                        color: Theme.of(context).primaryColor,
                        fontWeight: FontWeight.bold,
                        fontSize: 16,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
