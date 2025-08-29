import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

import '../controllers/home_controller.dart';
import '../../../theme/text_styles.dart';

class EmptyStateWidget extends StatelessWidget {
  final HomeController controller;

  const EmptyStateWidget({super.key, required this.controller});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Padding(
        padding: EdgeInsets.all(20.w),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              Icons.no_accounts_outlined,
              size: 80.w,
              color: Get.isDarkMode ? Colors.white54 : Colors.black54,
            ),
            20.verticalSpace,
            Text(
              'No Health Data',
              style: AppTextStyles.emptyStateTitle,
              textAlign: TextAlign.center,
            ),
            SizedBox(height: 15.h),
            Text(
              'No steps or calories data found for today. Start moving to see your progress!',
              style: AppTextStyles.emptyStateDescription,
              textAlign: TextAlign.center,
            ),
            30.verticalSpace,
            ElevatedButton(
              onPressed: () => controller.refreshData(),
              style: ElevatedButton.styleFrom(
                backgroundColor: Get.isDarkMode ? Colors.white : Colors.black,
                foregroundColor: Get.isDarkMode ? Colors.black : Colors.white,
                padding: EdgeInsets.symmetric(horizontal: 30.w, vertical: 15.h),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(25.r),
                ),
              ),
              child: Text('Refresh Data', style: AppTextStyles.buttonText),
            ),
          ],
        ),
      ),
    );
  }
}
