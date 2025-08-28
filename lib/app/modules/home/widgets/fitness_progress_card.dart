import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:get/get.dart';

class FitnessProgressCard extends StatelessWidget {
  final String title;
  final String iconPath;
  final String currentValue;
  final String goalValue;
  final double progressPercentage;

  const FitnessProgressCard({
    super.key,
    required this.title,
    required this.iconPath,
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
        color: Get.isDarkMode
            ? const Color(0xFF323232)
            : const Color(0xFFF0F0F0),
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
                  children: [
                    Text(
                      title,
                      style: GoogleFonts.montserrat(
                        fontSize: 16.sp,
                        fontWeight: FontWeight.w400,
                        color: Get.isDarkMode ? Colors.white : Colors.black,
                      ),
                    ),
                    SizedBox(width: 8.w),
                    Text(
                      currentValue,
                      style: GoogleFonts.nunito(
                        fontSize: 16.sp,
                        fontWeight: FontWeight.w600,
                        color: Get.isDarkMode ? Colors.white : Colors.black,
                      ),
                    ),
                  ],
                ),

                SizedBox(height: 20.h),

                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Stack(
                      children: [
                        Container(
                          width: 230.w,
                          height: 15.h,
                          decoration: BoxDecoration(
                            color: Get.isDarkMode
                                ? const Color(0xFF8A8A8A)
                                : const Color(0xFFC4C4C4),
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

                    SizedBox(height: 10.h),

                    SizedBox(
                      width: 230.w,
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text(
                            '0',
                            style: GoogleFonts.nunito(
                              fontSize: 10.sp,
                              fontWeight: FontWeight.w500,
                              color: Get.isDarkMode
                                  ? Colors.white
                                  : Colors.black,
                            ),
                          ),
                          Text(
                            'Goal: $goalValue',
                            style: GoogleFonts.nunito(
                              fontSize: 10.sp,
                              fontWeight: FontWeight.w500,
                              color: Get.isDarkMode
                                  ? Colors.white
                                  : Colors.black,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),

          SizedBox(width: 15.w),

          Center(
            child: SvgPicture.asset(iconPath, width: 50.w, height: 50.h),
          ),
        ],
      ),
    );
  }
}
