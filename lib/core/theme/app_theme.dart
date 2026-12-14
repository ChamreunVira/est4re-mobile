import 'package:estore_mobile/core/theme/app_colors.dart';
import 'package:estore_mobile/core/theme/app_spacing.dart';
import 'package:estore_mobile/core/theme/app_typography.dart';
import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';

class AppTheme {
  AppTheme._();

  static ThemeData get light {
    return ThemeData(
      useMaterial3: true,
      fontFamily: AppTypography.fontFamily,

        scaffoldBackgroundColor: AppColors.background,

      colorScheme: ColorScheme.fromSeed(
        seedColor: AppColors.primary,
        primary: AppColors.primary,
        secondary: AppColors.accent,
        surface: AppColors.surface,
        error: AppColors.error,
      ),

        textTheme: AppTypography.textTheme,

      appBarTheme: const AppBarTheme(
        backgroundColor: AppColors.background,
        foregroundColor: AppColors.textPrimary,
        elevation: 0,
        centerTitle: false,
      ),


      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          backgroundColor: AppColors.primary,
          foregroundColor: Colors.white,
          disabledBackgroundColor: AppColors.primary.withValues(alpha: 0.4),
          disabledForegroundColor: Colors.white70,
          minimumSize: const Size(double.infinity, 50),
          shape: const RoundedRectangleBorder(
            borderRadius: AppSpacing.radiusMd,
          ),
          textStyle: AppTypography.textTheme.labelSmall?.copyWith(
            fontWeight: FontWeight.w600
          ),
        ),
      ),


      outlinedButtonTheme: OutlinedButtonThemeData(
        style: OutlinedButton.styleFrom(
          backgroundColor: AppColors.surface,
          foregroundColor: AppColors.textPrimary,
          elevation: 0,
          minimumSize: const Size(double.infinity, 50),
          side: const BorderSide(
            color: AppColors.border,
            width: 1.2
          ),
          textStyle: AppTypography.textTheme.titleSmall?.copyWith(
            fontWeight: FontWeight.w600
          ),
          shape: const RoundedRectangleBorder(
            borderRadius: AppSpacing.radiusMd
          )
        )
      ),


      textButtonTheme: TextButtonThemeData(
        style: TextButton.styleFrom(
          foregroundColor: AppColors.primary,
          textStyle: AppTypography.textTheme.titleSmall?.copyWith(
            fontWeight: FontWeight.w600
          )
        )
      ),


      filledButtonTheme: FilledButtonThemeData(
        style: TextButton.styleFrom(
          foregroundColor: Colors.white,
          textStyle: AppTypography.textTheme.titleSmall?.copyWith(
            fontWeight: FontWeight.w600
          ),
          shape: const RoundedRectangleBorder(
            borderRadius: AppSpacing.radiusMd
          )
        ),
      ),


      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: AppColors.surface,
        contentPadding: const EdgeInsets.symmetric(
          horizontal: 16,
          vertical: 14
        ),
        hintStyle: AppTypography.textTheme.bodyMedium?.copyWith(
          color: AppColors.textSecondary,
          fontWeight: FontWeight.w400
        ),
        errorStyle: AppTypography.textTheme.bodySmall?.copyWith(
          color: AppColors.error
        ),
        border: OutlineInputBorder(
          borderRadius: AppSpacing.radiusMd,
          borderSide: BorderSide(
            color: AppColors.textSecondary.withValues(alpha: 0.3),
            width: 1.2
          )
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: AppSpacing.radiusMd,
          borderSide: const BorderSide(
            color: AppColors.primary,
            width: 1.5
          )
        ),
        errorBorder: OutlineInputBorder(
          borderRadius: AppSpacing.radiusMd,
          borderSide: const BorderSide(
            color: AppColors.error,
            width: 1.2
          ),
        ),
        focusedErrorBorder: OutlineInputBorder(
          borderRadius: AppSpacing.radiusMd,
          borderSide: const BorderSide(
            color: AppColors.error,
            width: 1.5
          )
        ),
      )
    );
  }
}
