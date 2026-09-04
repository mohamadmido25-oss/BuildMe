import 'package:flutter/material.dart';

import '../constants/app_colors.dart';
import '../constants/app_radius.dart';
import '../constants/app_text_styles.dart';

class DarkTheme {
  DarkTheme._();

  static ThemeData get theme {
    return ThemeData(
      useMaterial3: true,

      brightness: Brightness.dark,

      scaffoldBackgroundColor: AppColors.darkBackground,

      primaryColor: AppColors.primary,

      fontFamily: 'Poppins',

      colorScheme: const ColorScheme.dark(
        primary: AppColors.primary,
        secondary: AppColors.secondary,
        surface: AppColors.darkSurface,
      ),

      appBarTheme: const AppBarTheme(
        elevation: 0,
        centerTitle: false,
        backgroundColor: Colors.transparent,
        foregroundColor: AppColors.darkText,
      ),

      cardColor: AppColors.darkCard,

      dividerColor: AppColors.divider,

      iconTheme: const IconThemeData(
        color: AppColors.darkText,
        size: 24,
      ),

      textTheme: TextTheme(
        displayLarge: AppTextStyles.onDark(AppTextStyles.displayLarge),
        displayMedium: AppTextStyles.onDark(AppTextStyles.displayMedium),

        headlineLarge: AppTextStyles.onDark(AppTextStyles.headlineLarge),
        headlineMedium: AppTextStyles.onDark(AppTextStyles.headlineMedium),
        headlineSmall: AppTextStyles.onDark(AppTextStyles.headlineSmall),

        titleLarge: AppTextStyles.onDark(AppTextStyles.titleLarge),
        titleMedium: AppTextStyles.onDark(AppTextStyles.titleMedium),
        titleSmall: AppTextStyles.onDark(AppTextStyles.titleSmall),

        bodyLarge: AppTextStyles.onDark(AppTextStyles.bodyLarge),
        bodyMedium: AppTextStyles.onDark(AppTextStyles.bodyMedium),
        bodySmall: AppTextStyles.subtitleDark(AppTextStyles.bodySmall),

        labelLarge: AppTextStyles.onDark(AppTextStyles.labelLarge),
        labelMedium: AppTextStyles.onDark(AppTextStyles.labelMedium),
        labelSmall: AppTextStyles.subtitleDark(AppTextStyles.labelSmall),
      ),

      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          backgroundColor: AppColors.primary,
          foregroundColor: Colors.white,
          minimumSize: const Size(double.infinity, 56),
          elevation: 0,
          shape: RoundedRectangleBorder(
            borderRadius: AppRadius.lg,
          ),
        ),
      ),

      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: AppColors.darkCard,

        border: OutlineInputBorder(
          borderRadius: AppRadius.lg,
          borderSide: const BorderSide(
            color: AppColors.border,
          ),
        ),

        enabledBorder: OutlineInputBorder(
          borderRadius: AppRadius.lg,
          borderSide: const BorderSide(
            color: AppColors.border,
          ),
        ),

        focusedBorder: OutlineInputBorder(
          borderRadius: AppRadius.lg,
          borderSide: const BorderSide(
            color: AppColors.primary,
            width: 1.5,
          ),
        ),
      ),
    );
  }
}