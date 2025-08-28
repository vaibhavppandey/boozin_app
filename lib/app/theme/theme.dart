import 'package:boozin_fitness_app/app/theme/text_styles.dart';
import 'package:flutter/material.dart';
import 'colors.dart';

class AppTheme {
  static ThemeData get lightTheme {
    return ThemeData(
      brightness: Brightness.light,
      scaffoldBackgroundColor: AppColors.lightBackground,
      primaryColor: AppColors.primaryBlack,
      colorScheme: const ColorScheme.light(
        primary: AppColors.primaryBlack,
        onPrimary: AppColors.primaryWhite,
        secondary: AppColors.primaryBlack,
        onSecondary: AppColors.primaryWhite,
        surface: AppColors.lightCard,
        onSurface: AppColors.primaryBlack,
        background: AppColors.lightBackground,
        onBackground: AppColors.primaryBlack,
        error: Colors.red,
        onError: AppColors.primaryWhite,
      ),
      cardColor: AppColors.lightCard,
      textTheme: TextTheme(
        displayLarge: AppTextStyles.hiText.copyWith(
          color: AppColors.primaryBlack,
        ),
        headlineMedium: AppTextStyles.numberValue.copyWith(
          color: AppColors.primaryBlack,
        ),
        bodyLarge: AppTextStyles.calorieLabel.copyWith(
          color: AppColors.primaryBlack,
        ),
        bodyMedium: AppTextStyles.stepLabel.copyWith(
          color: AppColors.primaryBlack,
        ),
        bodySmall: AppTextStyles.goalText.copyWith(
          color: AppColors.primaryBlack,
        ),
      ),
      appBarTheme: AppBarTheme(
        backgroundColor: AppColors.lightBackground,
        foregroundColor: AppColors.primaryBlack,
        elevation: 0,
        titleTextStyle: AppTextStyles.numberValue.copyWith(
          color: AppColors.primaryBlack,
        ),
      ),
    );
  }

  static ThemeData get darkTheme {
    return ThemeData(
      brightness: Brightness.dark,
      scaffoldBackgroundColor: AppColors.darkBackground,
      primaryColor: AppColors.primaryWhite,
      colorScheme: const ColorScheme.dark(
        primary: AppColors.primaryWhite,
        onPrimary: AppColors.primaryBlack,
        secondary: AppColors.primaryWhite,
        onSecondary: AppColors.primaryBlack,
        surface: AppColors.darkCard,
        onSurface: AppColors.primaryWhite,
        background: AppColors.darkBackground,
        onBackground: AppColors.primaryWhite,
        error: Colors.red,
        onError: AppColors.primaryWhite,
      ),
      cardColor: AppColors.darkCard,
      textTheme: TextTheme(
        displayLarge: AppTextStyles.hiText.copyWith(
          color: AppColors.primaryWhite,
        ),
        headlineMedium: AppTextStyles.numberValue.copyWith(
          color: AppColors.primaryWhite,
        ),
        bodyLarge: AppTextStyles.calorieLabel.copyWith(
          color: AppColors.primaryWhite,
        ),
        bodyMedium: AppTextStyles.stepLabel.copyWith(
          color: AppColors.primaryWhite,
        ),
        bodySmall: AppTextStyles.goalText.copyWith(
          color: AppColors.primaryWhite,
        ),
      ),
      appBarTheme: AppBarTheme(
        backgroundColor: AppColors.darkBackground,
        foregroundColor: AppColors.primaryWhite,
        elevation: 0,
        titleTextStyle: AppTextStyles.numberValue.copyWith(
          color: AppColors.primaryWhite,
        ),
      ),
    );
  }
}
