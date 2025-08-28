import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../constants/splash_constants.dart';

class SplashAnimationHelper {
  // Calculate how far the 'i' needs to move from center to its spot in "boozin"
  static double getIMovementOffset() {
    // Add up the widths: b + oo + z + their spacing
    final widthBeforeI =
        SplashConstants.letterDimensions['b']!['width']!.w +
        SplashConstants.letterSpacing.w +
        SplashConstants.letterDimensions['oo']!['width']!.w +
        SplashConstants.letterSpacing.w +
        SplashConstants.letterDimensions['z']!['width']!.w +
        SplashConstants.letterSpacing.w;

    // Width after 'i': just the 'n' and its spacing
    final widthAfterI =
        SplashConstants.letterSpacing.w +
        SplashConstants.letterDimensions['n']!['width']!.w;

    final totalWidth =
        widthBeforeI +
        SplashConstants.letterDimensions['i']!['width']!.w +
        widthAfterI;

    // Move from center to the right position
    return widthBeforeI -
        (totalWidth / 2) +
        (SplashConstants.letterDimensions['i']!['width']!.w / 2);
  }

  // Get the 'i' size
  static Map<String, double> getIDimensions() {
    return {
      'width': SplashConstants.letterDimensions['i']!['width']!.w,
      'height': SplashConstants.letterDimensions['i']!['height']!.h,
    };
  }
}
