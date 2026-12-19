import 'package:flutter/material.dart';

class AppColors {
  static const Color background = Color(0xFFF4F4F6);
  static const Color surface = Colors.white;
  static const Color dark = Color(0xFF1A1A1A);
  static const Color lime = Color(0xFFB3D13A);
  static const Color yellow = Color(0xFFFFFF00);
  static const Color silver = Color(0xFFE5E7E9);
  static const Color textGrey = Color(0xFF6E7175);
  static const Color borderLight = Color(0xFFE0E0E0);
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