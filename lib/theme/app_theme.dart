import 'package:flutter/material.dart';

class AppColors {
  static const background = Color(0xff090B1F);

  static const surface = Color(0xff171A2F);

  static const surfaceLight = Color(0xff23284A);

  static const primary = Color(0xff7C4DFF);

  static const secondary = Color(0xffFF5F96);

  static const accent = Color(0xff62E0FF);

  static const textPrimary = Color(0xffF8F8FF);

  static const textSecondary = Color(0xffB7B8D0);

  static const success = Color(0xff63D471);

  static const warning = Color(0xffFFB84D);

  static const primaryGradient = LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: [
      Color(0xff3d2b8e),
      Color(0xff5e2d94),
      Color(0xff9f3459),
    ],
  );
  static const categoryColors = [ Color(0xFFDF2776),// Motivation
 Color(0xFFF99B38),  Color(0xFF3B9F29),  Color(0xFF906FD9),  ];

}

class AppTheme {
  static ThemeData get darkTheme {
    return ThemeData(
      useMaterial3: true,
      brightness: Brightness.dark,
      scaffoldBackgroundColor: AppColors.background,
      fontFamily: 'Roboto',
      colorScheme: const ColorScheme.dark(
        primary: AppColors.primary,
        secondary: AppColors.secondary,
        surface: AppColors.surface,
      ),
    );
  }
}
