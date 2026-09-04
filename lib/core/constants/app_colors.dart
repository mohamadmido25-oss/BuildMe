import 'package:flutter/material.dart';

class AppColors {
  AppColors._();

  //========================
  // Brand
  //========================

  static const Color primary = Color(0xFF7B4DFF);
  static const Color secondary = Color(0xFFC45BFF);
  static const Color accent = Color(0xFF4D7CFF);

  //========================
  // Dark Theme
  //========================

  static const Color darkBackground = Color(0xFF09090F);
  static const Color darkSurface = Color(0xFF13131D);
  static const Color darkCard = Color(0xFF171721);

  static const Color darkText = Color(0xFFFFFFFF);
  static const Color darkSubtitle = Color(0xFFA6A6B5);

  //========================
  // Light Theme
  //========================

  static const Color lightBackground = Color(0xFFF7F8FC);
  static const Color lightSurface = Color(0xFFFFFFFF);
  static const Color lightCard = Color(0xFFFFFFFF);

  static const Color lightText = Color(0xFF191B22);
  static const Color lightSubtitle = Color(0xFF73798C);

  //========================
  // Status
  //========================

  static const Color success = Color(0xFF55D66B);
  static const Color warning = Color(0xFFFFB340);
  static const Color error = Color(0xFFFF5C73);
  static const Color info = Color(0xFF47A8FF);

  //========================
  // Extras
  //========================

  static const Color white = Colors.white;
  static const Color black = Colors.black;

  static const Color border = Color(0x22FFFFFF);

  static const Color divider = Color(0x14FFFFFF);

  static const Color shadow = Color(0x33000000);

  //========================
  // Gradients
  //========================

  static const LinearGradient primaryGradient = LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: [
      Color(0xFF7B4DFF),
      Color(0xFFC45BFF),
    ],
  );

  static const LinearGradient blueGradient = LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: [
      Color(0xFF4D7CFF),
      Color(0xFF6FA8FF),
    ],
  );

  //========================
  // Legacy aliases
  //========================

  static const Color background = darkBackground;
  static const Color surface = darkSurface;
  static const Color card = darkCard;

  static const Color grey = darkSubtitle;
}