import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import '../../../data/assets.dart';
import '../../../theme/text_styles.dart';

class FitnessProgressCard extends StatelessWidget {
  final String title;
  final String iconName;
  final String currentValue;
  final String goalValue;
  final double progressPercentage;

  const FitnessProgressCard({
    super.key,
    required this.title,
    required this.iconName,
    required this.currentValue,
    required this.goalValue,
    required this.progressPercentage,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      margin: EdgeInsets.symmetric(horizontal: 12.w),
      padding: EdgeInsets.all(20.w),
      decoration: BoxDecoration(
        color: Get.isDarkMode ? const Color(0xFF323232) : Colors.white,
        borderRadius: BorderRadius.circular(25.r),
        boxShadow: Get.isDarkMode
            ? []
            : [
                BoxShadow(
                  color: Colors.black.withValues(alpha: 0.08),
                  spreadRadius: 0,
                  blurRadius: 10.r,
                  offset: const Offset(0, 4),
                ),
                BoxShadow(
                  color: Colors.black.withValues(alpha: 0.04),
                  spreadRadius: 0,
                  blurRadius: 2,
                  offset: const Offset(0, 1),
                ),
              ],
      ),
      child: Row(
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    Text(title, style: AppTextStyles.stepLabel),
                    10.horizontalSpace,
                    Text(currentValue, style: AppTextStyles.numberValue),
                  ],
                ),

                20.verticalSpace,
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Stack(
                      children: [
                        Container(
                          width: 230.w,
                          height: 15.h,
                          decoration: BoxDecoration(
                            color: const Color(0xFF8A8A8A),
                            borderRadius: BorderRadius.circular(15.r),
                          ),
                        ),
                        Container(
                          width: (230.w * progressPercentage).clamp(0, 230.w),
                          height: 15.h,
                          decoration: BoxDecoration(
                            color: Get.isDarkMode ? Colors.white : Colors.black,
                            borderRadius: BorderRadius.circular(15.r),
                          ),
                        ),
                      ],
                    ),

                    10.verticalSpace,
                    SizedBox(
                      width: 230.w,
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text('0', style: AppTextStyles.goalText),
                          Text(
                            'Goal: $goalValue',
                            style: AppTextStyles.goalText,
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),

          15.horizontalSpace,
          Center(
            child: SvgPicture.asset(
              BAssets.getAssetPath('$iconName.svg', isDark: Get.isDarkMode),
              width: 50.w,
              height: 50.h,
              colorFilter: ColorFilter.mode(
                Get.isDarkMode ? Colors.white : Colors.black,
                BlendMode.srcIn,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
