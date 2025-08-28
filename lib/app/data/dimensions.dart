import 'package:flutter_screenutil/flutter_screenutil.dart';

class BDimensions {
  // Design size constants (raw values for ScreenUtilInit)
  static const double designWidth = 375.0;
  static const double designHeight = 812.0;

  // Responsive getters (use after ScreenUtil is initialized)
  static double get width => designWidth.w;
  static double get height => designHeight.h;

  static double get cardRadius => 24.r;
  static double get padding => 16.r;
}
