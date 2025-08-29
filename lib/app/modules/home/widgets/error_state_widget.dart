import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

import '../controllers/home_controller.dart';
import '../../../theme/text_styles.dart';

class ErrorStateWidget extends StatelessWidget {
  final String error;
  final HomeController controller;

  const ErrorStateWidget({
    super.key,
    required this.error,
    required this.controller,
  });

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Padding(
        padding: EdgeInsets.all(20.w),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              error.contains('permission')
                  ? Icons.health_and_safety
                  : Icons.error_outline,
              size: 80.w,
              color: error.contains('permission')
                  ? (Get.isDarkMode ? Colors.white : Colors.black)
                  : Colors.red,
            ),
            20.verticalSpace,
            Text(
              error.contains('permission')
                  ? 'Health Permissions Required'
                  : 'Error',
              style: AppTextStyles.errorStateTitle,
              textAlign: TextAlign.center,
            ),
            15.verticalSpace,
            Text(
              error.contains('permission')
                  ? 'To display your steps and calories data, we need access to your health information.'
                  : error,
              style: AppTextStyles.errorStateDescription,
              textAlign: TextAlign.center,
            ),
            30.verticalSpace,
            ElevatedButton(
              onPressed: () => error.contains('permission')
                  ? controller.requestPermissions()
                  : controller.refreshData(),
              style: ElevatedButton.styleFrom(
                backgroundColor: Get.isDarkMode ? Colors.white : Colors.black,
                foregroundColor: Get.isDarkMode ? Colors.black : Colors.white,
                padding: EdgeInsets.symmetric(horizontal: 30.w, vertical: 15.h),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(25.r),
                ),
              ),
              child: Text(
                error.contains('permission')
                    ? 'Grant Permissions'
                    : 'Try Again',
                style: AppTextStyles.buttonText,
              ),
            ),
            if (error.contains('settings')) ...[
              15.verticalSpace,
              TextButton(
                onPressed: () => controller.openSettings(),
                child: Text('Open Settings', style: AppTextStyles.linkText),
              ),
            ],
          ],
        ),
      ),
    );
  }
}
