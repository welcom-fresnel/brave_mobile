import 'package:flutter/material.dart';

class BraveColors {
  static const background = Color(0xFF0A0A0F);
  static const surface = Color(0xFF13131A);
  static const primary = Color(0xFFC9A84C);
  static const secondary = Color(0xFFE8D5A3);
  static const textPrimary = Color(0xFFF5F5F5);
  static const textSecondary = Color(0xFF8A8A9A);
  static const success = Color(0xFF2ECC71);
  static const error = Color(0xFFE74C3C);
}

class BraveTheme {
  static final darkTheme = ThemeData(
    brightness: Brightness.dark,
    scaffoldBackgroundColor: BraveColors.background,
    cardColor: BraveColors.surface,
    primaryColor: BraveColors.primary,
    colorScheme: ColorScheme.dark(
      primary: BraveColors.primary,
      secondary: BraveColors.secondary,
      // `background` is deprecated in some SDKs; prefer surface for backgrounds
      background: BraveColors.surface,
      surface: BraveColors.surface,
      onPrimary: BraveColors.background,
      onSurface: BraveColors.textPrimary,
    ),
    appBarTheme: const AppBarTheme(
      backgroundColor: BraveColors.surface,
      elevation: 0,
      centerTitle: true,
    ),
    floatingActionButtonTheme: const FloatingActionButtonThemeData(
      backgroundColor: BraveColors.primary,
    ),
    textTheme: const TextTheme(
      // Updated TextTheme names for newer Flutter SDKs
      titleLarge: TextStyle(color: BraveColors.textPrimary),
      bodyLarge: TextStyle(color: BraveColors.textPrimary),
      bodyMedium: TextStyle(color: BraveColors.textSecondary),
    ),
  );

  // Light theme not used but provided for completeness
  static final lightTheme = ThemeData.light();
}
