import 'package:flutter/material.dart';

class AppColors {
  static const Color primaryBlack = Color(0xFF000000);
  static const Color primaryWhite = Color(0xFFFFFFFF);
  static const Color darkBackground = Color(0xFF181818);
  static const Color lightBackground = Color(0xFFFFFFFF);
  static const Color darkCard = Color(0xFF323232);
  static const Color lightCard = Color(0xFFF0F0F0);
  static const Color darkProgress = Color(0xFF8A8A8A);
  static const Color lightProgress = Color(0xFFC4C4C4);

  static Color getTextColor(BuildContext context) {
    return Theme.of(context).brightness == Brightness.dark
        ? primaryWhite
        : primaryBlack;
  }

  static Color getCardColor(BuildContext context) {
    return Theme.of(context).brightness == Brightness.dark
        ? darkCard
        : lightCard;
  }

  static Color getProgressTrackColor(BuildContext context) {
    return Theme.of(context).brightness == Brightness.dark
        ? darkProgress
        : lightProgress;
  }
}
