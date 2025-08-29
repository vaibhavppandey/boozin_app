import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:get/get.dart';

class AppTextStyles {
  static TextStyle get montserratRegular16 => GoogleFonts.montserrat(
    fontSize: 16.sp,
    fontWeight: FontWeight.w400,
    height: 1.22,
  );

  static TextStyle get nunitoRegular16 => GoogleFonts.nunito(
    fontSize: 16.sp,
    fontWeight: FontWeight.w400,
    height: 1.36,
  );

  static TextStyle get nunitoMedium10 => GoogleFonts.nunito(
    fontSize: 10.sp,
    fontWeight: FontWeight.w500,
    height: 1.26,
  );

  static TextStyle get nunitoSemiBold16 => GoogleFonts.nunito(
    fontSize: 16.sp,
    fontWeight: FontWeight.w600,
    height: 1.36,
  );

  static TextStyle get nunitoBold32 => GoogleFonts.nunito(
    fontSize: 32.sp,
    fontWeight: FontWeight.w700,
    height: 1.36,
  );

  static TextStyle get nunitoBold24 => GoogleFonts.nunito(
    fontSize: 24.sp,
    fontWeight: FontWeight.w700,
    height: 1.36,
  );

  static TextStyle get nunitoMedium14 => GoogleFonts.nunito(
    fontSize: 14.sp,
    fontWeight: FontWeight.w600,
    height: 1.36,
  );

  // Contextual styles with dynamic colors
  static TextStyle get stepLabel => montserratRegular16.copyWith(
    color: Get.isDarkMode ? Colors.white : Colors.black,
  );

  static TextStyle get calorieLabel => montserratRegular16.copyWith(
    color: Get.isDarkMode ? Colors.white : Colors.black,
  );

  static TextStyle get goalText => nunitoMedium10.copyWith(
    color: Get.isDarkMode ? Colors.white : Colors.black,
  );

  static TextStyle get numberValue => nunitoSemiBold16.copyWith(
    color: Get.isDarkMode ? Colors.white : Colors.black,
  );

  static TextStyle get hiText => nunitoBold32.copyWith(
    color: Get.isDarkMode ? Colors.white : Colors.black,
  );

  static TextStyle get emptyStateTitle => nunitoBold24.copyWith(
    color: Get.isDarkMode ? Colors.white : Colors.black,
  );

  static TextStyle get emptyStateDescription => nunitoRegular16.copyWith(
    color: Get.isDarkMode ? Colors.white70 : Colors.black54,
  );

  static TextStyle get errorStateTitle => nunitoBold24.copyWith(
    color: Get.isDarkMode ? Colors.white : Colors.black,
  );

  static TextStyle get errorStateDescription => nunitoRegular16.copyWith(
    color: Get.isDarkMode ? Colors.white70 : Colors.black54,
  );

  static TextStyle get buttonText => nunitoSemiBold16;

  static TextStyle get linkText => nunitoMedium14.copyWith(
    color: Get.isDarkMode ? Colors.white70 : Colors.black54,
    decoration: TextDecoration.underline,
  );
}
