import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';

import '../../../data/assets.dart';
import '../../../theme/colors.dart';
import '../controllers/splash_controller.dart';
import '../widgets/boozin_logo.dart';
import '../constants/splash_constants.dart';

class SplashView extends GetView<SplashController> {
  const SplashView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Get.isDarkMode
          ? AppColors.primaryBlack
          : AppColors.primaryWhite,
      body: Center(
        child: Obx(() {
          return Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Stack(
                alignment: Alignment.center,
                children: [
                  BoozinLogo(isDark: Get.isDarkMode, includeI: false)
                      .animate(target: controller.showBoozinText.value ? 1 : 0)
                      .fadeIn(
                        duration: Duration(
                          milliseconds: SplashConstants.animationDurationMs,
                        ),
                        curve: Curves.easeInOut,
                      ),

                  Center(
                    child:
                        SvgPicture.asset(
                              BAssets.getLogoAsset('i', isDark: Get.isDarkMode),
                              width: SplashConstants
                                  .letterDimensions['i']!
                                  .width
                                  .w,
                              height: SplashConstants
                                  .letterDimensions['i']!
                                  .height
                                  .h,
                            )
                            .animate(
                              target: controller.showBoozinText.value ? 1 : 0,
                            )
                            .moveX(
                              begin: 0,
                              end: _calculateOffset(),
                              duration: Duration(
                                milliseconds:
                                    SplashConstants.animationDurationMs,
                              ),
                              curve: Curves.easeInOut,
                            ),
                  ),
                ],
              ),

              Obx(() {
                if (controller.showFitnessText.value) {
                  return Text(
                    'Fitness',
                    style: GoogleFonts.nunito(
                      fontSize: 20.sp,
                      fontWeight: FontWeight.w600,
                      color: Get.isDarkMode
                          ? AppColors.primaryWhite
                          : AppColors.primaryBlack,
                    ),
                  ).animate().fadeIn(
                    duration: Duration(
                      milliseconds: SplashConstants.animationDurationMs,
                    ),
                    curve: Curves.easeInOut,
                  );
                }
                return const SizedBox.shrink();
              }),
            ],
          );
        }),
      ),
    );
  }

  double _calculateOffset() {
    final beforeI =
        SplashConstants.letterDimensions['b']!.width.w +
        SplashConstants.letterSpacing.w +
        SplashConstants.letterDimensions['oo']!.width.w +
        SplashConstants.letterSpacing.w +
        SplashConstants.letterDimensions['z']!.width.w +
        SplashConstants.letterSpacing.w;

    final afterI =
        SplashConstants.letterSpacing.w +
        SplashConstants.letterDimensions['n']!.width.w;

    final total =
        beforeI + SplashConstants.letterDimensions['i']!.width.w + afterI;

    return beforeI -
        (total / 2) +
        (SplashConstants.letterDimensions['i']!.width.w / 2);
  }
}
