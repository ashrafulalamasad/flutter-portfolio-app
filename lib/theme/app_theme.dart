import 'package:flutter/material.dart';

class AppColors {
  // Pure white & black base
  static const Color background = Color(0xFFFFFFFF);
  static const Color surface = Color(0xFFF9FAFB);
  static const Color card = Color(0xFFFFFFFF);

  // Solid accent — green-600
  static const Color accent = Color(0xFF16A34A);
  static const Color accentLight = Color(0xFFDCFCE7);

  // Secondary — amber-600
  static const Color secondary = Color(0xFFD97706);
  static const Color secondaryLight = Color(0xFFFEF3C7);

  // Text — pure black
  static const Color textPrimary = Color(0xFF000000);
  static const Color textSecondary = Color(0xFF4B5563);
  static const Color textMuted = Color(0xFF9CA3AF);

  // Borders
  static const Color border = Color(0xFFE5E7EB);
  static const Color borderDark = Color(0xFFD1D5DB);
}

class AppTheme {
  static ThemeData get lightTheme {
    return ThemeData(
      brightness: Brightness.light,
      scaffoldBackgroundColor: AppColors.background,
      fontFamily: 'Roboto',
      colorScheme: const ColorScheme.light(
        primary: AppColors.accent,
        secondary: AppColors.secondary,
        surface: AppColors.surface,
        onSurface: AppColors.textPrimary,
      ),
    );
  }
}
