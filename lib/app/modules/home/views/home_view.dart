import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:get/get.dart';

import '../../../data/assets.dart';
import '../controllers/home_controller.dart';
import '../widgets/fitness_progress_card.dart';

class HomeView extends GetView<HomeController> {
  const HomeView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Get.isDarkMode ? const Color(0xFF181818) : Colors.white,
      appBar: AppBar(
        backgroundColor: Get.isDarkMode
            ? const Color(0xFF181818)
            : Colors.white,
        elevation: 0,
        automaticallyImplyLeading: false,
        titleSpacing: 16.w,
        title: Align(
          alignment: Alignment.centerLeft,
          child: Text(
            'Hi!',
            style: GoogleFonts.nunito(
              fontSize: 32.sp,
              fontWeight: FontWeight.w700,
              color: Get.isDarkMode ? Colors.white : Colors.black,
            ),
          ),
        ),
      ),
      body: SingleChildScrollView(
        child: Column(
          children: [
            SizedBox(height: 40.h),

            FitnessProgressCard(
              title: 'Steps:',
              iconPath: BAssets.getFootstepsIcon(isDark: Get.isDarkMode),
              currentValue: '13,112',
              goalValue: '15,000',
              progressPercentage: 0.85,
            ),

            SizedBox(height: 32.h),

            FitnessProgressCard(
              title: 'Calories Burned:',
              iconPath: BAssets.getKcalIcon(isDark: Get.isDarkMode),
              currentValue: '500',
              goalValue: '1000',
              progressPercentage: 0.5,
            ),

            SizedBox(height: 40.h),
          ],
        ),
      ),
    );
  }
}
