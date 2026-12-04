import 'package:flutter/material.dart';

abstract final class AppColors {
  static const background = Color(0xFF07060F);
  static const surface = Color(0xFF12141F);
  static const surfaceElevated = Color(0xFF1A1D2B);
  static const text = Color(0xFFF5F6FA);
  static const muted = Color(0xFF9CA3AF);
  static const purple = Color(0xFF8B5CF6);
  static const purpleLight = Color(0xFFC46BFF);
}

abstract final class AppTheme {
  static ThemeData get dark => ThemeData(
        useMaterial3: true,
        brightness: Brightness.dark,
        scaffoldBackgroundColor: AppColors.background,
        colorScheme: const ColorScheme.dark(
          surface: AppColors.surface,
          primary: AppColors.purple,
          secondary: AppColors.purpleLight,
        ),
        fontFamily: 'Outfit',
      );
}
