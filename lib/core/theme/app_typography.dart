import 'package:estore_mobile/core/theme/app_colors.dart';
import 'package:flutter/material.dart';

class AppTypography {
  AppTypography._();

  static const String fontFamily = "PlusJakartaSans";

  static const TextTheme textTheme = TextTheme(
    headlineLarge: TextStyle(
      fontFamily: fontFamily,
      fontSize: 32,
      fontWeight: FontWeight.w700,
      color: AppColors.primary,
      height: 1.4,
    ),

    headlineMedium: TextStyle(
      fontFamily: fontFamily,
      fontSize: 24,
      fontWeight: FontWeight.w700,
      color: AppColors.textPrimary,
      height: 1.3,
    ),

    titleMedium: TextStyle(
      fontFamily: fontFamily,
      fontSize: 16,
      fontWeight: FontWeight.w600,
      height: 1.4,
    ),

    bodyMedium: TextStyle(
      fontFamily: fontFamily,
      fontSize: 14,
      fontWeight: FontWeight.w400,
      color: AppColors.textPrimary,
      height: 1.5,
    ),

    bodySmall: TextStyle(
      fontFamily: fontFamily,
      fontSize: 1,
      fontWeight: FontWeight.w400,
      color: AppColors.textSecondary,
    ),

    labelLarge: TextStyle(
      fontFamily: fontFamily,
      fontSize: 14,
      fontWeight: FontWeight.w600,
      letterSpacing: 0.2,
    ),
  );
}
