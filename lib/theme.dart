import 'package:flutter/material.dart';

ThemeData themeData = ThemeData(
  primaryColor: const Color(0xFF181A20),
  colorScheme: ColorScheme.dark(
    primary: const Color(0xFF181A20),
    secondary: const Color(0xFF262A34),
  ),
  textTheme: const TextTheme(
    headlineLarge: const TextStyle(
      color: Colors.white,
      fontSize: 24,
      fontWeight: FontWeight.w700,
      letterSpacing: 1,
    ),
    headlineMedium: const TextStyle(
      color: Colors.white,
      fontSize: 20,
      fontWeight: FontWeight.w500,
      letterSpacing: 1,
    ),
    bodyLarge: const TextStyle(
      color: Colors.white,
      fontSize: 18,
      fontWeight: FontWeight.w400,
      letterSpacing: 1,
    ),
    // Keep old names for backwards compatibility
    headline1: const TextStyle(
      color: Colors.white,
      fontSize: 24,
      fontWeight: FontWeight.w700,
      letterSpacing: 1,
    ),
    headline2: const TextStyle(
      color: Colors.white,
      fontSize: 20,
      fontWeight: FontWeight.w500,
      letterSpacing: 1,
    ),
    bodyText1: const TextStyle(
      color: Colors.white,
      fontSize: 18,
      fontWeight: FontWeight.w400,
      letterSpacing: 1,
    ),
  ),
);

// Helper to get secondary color for backwards compatibility
Color get accentColor => themeData.colorScheme.secondary;
