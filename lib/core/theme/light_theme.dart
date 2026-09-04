import 'package:flutter/material.dart';

import '../constants/app_colors.dart';
import '../constants/app_radius.dart';
import '../constants/app_text_styles.dart';

class LightTheme {
  LightTheme._();

  static ThemeData get theme {
    return ThemeData(
      useMaterial3: true,

      brightness: Brightness.light,

      scaffoldBackgroundColor: AppColors.lightBackground,

      primaryColor: AppColors.primary,

      fontFamily: 'Poppins',

      colorScheme: const ColorScheme.light(
        primary: AppColors.primary,
        secondary: AppColors.secondary,
        surface: AppColors.lightSurface,
      ),

      appBarTheme: const AppBarTheme(
        elevation: 0,
        centerTitle: false,
        backgroundColor: Colors.transparent,
        foregroundColor: AppColors.lightText,
      ),

      cardColor: AppColors.lightCard,

      dividerColor: Colors.black12,

      iconTheme: const IconThemeData(
        color: AppColors.lightText,
        size: 24,
      ),

      textTheme: TextTheme(
        displayLarge: AppTextStyles.onLight(AppTextStyles.displayLarge),
        displayMedium: AppTextStyles.onLight(AppTextStyles.displayMedium),

        headlineLarge: AppTextStyles.onLight(AppTextStyles.headlineLarge),
        headlineMedium: AppTextStyles.onLight(AppTextStyles.headlineMedium),
        headlineSmall: AppTextStyles.onLight(AppTextStyles.headlineSmall),

        titleLarge: AppTextStyles.onLight(AppTextStyles.titleLarge),
        titleMedium: AppTextStyles.onLight(AppTextStyles.titleMedium),
        titleSmall: AppTextStyles.onLight(AppTextStyles.titleSmall),

        bodyLarge: AppTextStyles.onLight(AppTextStyles.bodyLarge),
        bodyMedium: AppTextStyles.onLight(AppTextStyles.bodyMedium),
        bodySmall: AppTextStyles.subtitleLight(AppTextStyles.bodySmall),

        labelLarge: AppTextStyles.onLight(AppTextStyles.labelLarge),
        labelMedium: AppTextStyles.onLight(AppTextStyles.labelMedium),
        labelSmall: AppTextStyles.subtitleLight(AppTextStyles.labelSmall),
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
        fillColor: AppColors.lightCard,

        border: OutlineInputBorder(
          borderRadius: AppRadius.lg,
          borderSide: const BorderSide(
            color: Colors.black12,
          ),
        ),

        enabledBorder: OutlineInputBorder(
          borderRadius: AppRadius.lg,
          borderSide: const BorderSide(
            color: Colors.black12,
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