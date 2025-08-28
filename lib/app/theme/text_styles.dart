import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:google_fonts/google_fonts.dart';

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

  static TextStyle get stepLabel => montserratRegular16;

  static TextStyle get calorieLabel => nunitoRegular16;

  static TextStyle get goalText => nunitoMedium10;

  static TextStyle get numberValue => nunitoSemiBold16;

  static TextStyle get hiText => nunitoBold32;
}
