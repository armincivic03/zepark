import 'package:flutter/material.dart';

class AppColors {
  static const Color background = Color(0xFFF4F6F4); // Svijetla neutralna pozadina
  static const Color surface = Colors.white;         // Čista bijela za kartice
  static const Color dark = Color(0xFF14452F);       // Duboka zenička zelena (zamjenjuje crnu)
  static const Color lime = Color(0xFFF5C400);       // Zenička zlatno-žuta sa grba (zamjenjuje limetu)
  static const Color textGrey = Color(0xFF6E7772);
  static const Color borderLight = Color(0xFFE0E6E2);
}

ThemeData buildZeParkTheme() {
  return ThemeData(
    useMaterial3: true,
    scaffoldBackgroundColor: AppColors.background,
    colorScheme: ColorScheme.fromSeed(
      seedColor: AppColors.dark,
      primary: AppColors.dark,
      secondary: AppColors.lime,
      surface: AppColors.surface,
    ),
    appBarTheme: const AppBarTheme(
      backgroundColor: AppColors.background,
      elevation: 0,
      scrolledUnderElevation: 0,
      foregroundColor: AppColors.dark,
    ),
  );
}