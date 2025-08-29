import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:flutter_animate/flutter_animate.dart';

import '../controllers/home_controller.dart';
import '../widgets/fitness_progress_card.dart';
import '../widgets/empty_state_widget.dart';
import '../widgets/error_state_widget.dart';
import '../../../theme/text_styles.dart';

class HomeView extends GetView<HomeController> {
  const HomeView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Get.isDarkMode
          ? const Color(0xFF181818) // Exact Figma dark background
          : const Color(0xFFFFFFFF), // Pure white for light mode
      appBar: AppBar(
        backgroundColor: Get.isDarkMode
            ? const Color(0xFF181818) // Exact Figma dark background
            : const Color(0xFFFFFFFF), // Pure white for light mode
        elevation: 0,
        automaticallyImplyLeading: false,
        titleSpacing: 16.w,
        title: Align(
          alignment: Alignment.centerLeft,
          child: Text('Hi!', style: AppTextStyles.hiText),
        ),
      ),
      body: controller.obx(
        (fitnessProgress) => RefreshIndicator(
          onRefresh: () => controller.refreshData(),
          child: SingleChildScrollView(
            physics: const AlwaysScrollableScrollPhysics(),
            child: Center(
              child: Column(
                children: [
                  40.verticalSpace,
                  FitnessProgressCard(
                    title: 'Steps:',
                    iconName: 'footsteps',
                    currentValue: controller.formattedSteps,
                    goalValue: '${fitnessProgress!.goals.dailySteps}',
                    progressPercentage: controller.stepsProgress,
                  ),
                  32.verticalSpace,
                  FitnessProgressCard(
                    title: 'Calories Burned:',
                    iconName: 'kcal',
                    currentValue: controller.formattedCalories,
                    goalValue: '${fitnessProgress.goals.dailyCalories.toInt()}',
                    progressPercentage: controller.caloriesProgress,
                  ),
                  40.verticalSpace,
                ],
              ),
            ),
          ),
        ).animate().fadeIn(duration: 500.ms, delay: 125.ms),
        onLoading: Center(
          child: CircularProgressIndicator().animate(
            onComplete: (controller) =>
                Future.delayed(const Duration(milliseconds: 100)),
          ),
        ),
        onEmpty: EmptyStateWidget(controller: controller),
        onError: (error) =>
            ErrorStateWidget(error: error.toString(), controller: controller),
      ),
    );
  }
}
