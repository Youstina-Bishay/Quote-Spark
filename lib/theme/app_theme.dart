import 'package:flutter/material.dart';

/// كل ألوان وستايل التطبيق في مكان واحد عشان يبقى سهل التعديل
class AppColors {
  static const background = Color(0xFF120E1E);
  static const surface = Color(0xFF1E1832);
  static const surfaceLight = Color(0xFF2A2242);
  static const purple = Color(0xFF492FA0);
  static const pink = Color(0xFFBB4389);
  static const textPrimary = Color(0xFFF5F3FF);
  static const textSecondary = Color(0xFFA79FC0);

  static const primaryGradient = LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: [purple, pink],
  );

  static const categoryColors = [
    Color(0xFFDF2776), // Motivation
    Color(0xFFF99B38), // Success
    Color(0xFF3B9F29), // Life
    Color(0xFF906FD9), // Business
  ];
}

class AppTheme {
  static ThemeData get darkTheme {
    return ThemeData(
      useMaterial3: true,
      brightness: Brightness.dark,
      scaffoldBackgroundColor: AppColors.background,
      fontFamily: 'Roboto',
      colorScheme: const ColorScheme.dark(
        primary: AppColors.purple,
        secondary: AppColors.pink,
        surface: AppColors.surface,
      ),
    );
  }
}
