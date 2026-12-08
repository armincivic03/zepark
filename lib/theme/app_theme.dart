import 'package:flutter/material.dart';

class AppColors {
  static const Color background = Color(0xFFF4F4F6);
  static const Color surface = Colors.white;
  static const Color dark = Color(0xFF1C1C1E);
  static const Color lime = Color(0xFFD6F85A);
  static const Color textGrey = Color(0xFF8E8E93);
  static const Color borderLight = Color(0xFFE5E5EA);
}

ThemeData buildZeParkTheme() {
  return ThemeData(
    useMaterial3: true,
    scaffoldBackgroundColor: AppColors.background,
    colorScheme: ColorScheme.fromSeed(
      seedColor: AppColors.dark,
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