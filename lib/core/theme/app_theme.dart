import 'package:flutter/material.dart';
class AppTheme {
  static const Color focusTileColor = Color(0xFFE1F0E8);
static const Color projectsTileColor = Color(0xFFE8EAF7);

static const Color focusIconColor = Color(0xFF176B4D);
static const Color projectsIconColor = Color(0xFF535F9B);
  static ThemeData get lightTheme {
    return ThemeData(
      colorScheme: ColorScheme.fromSeed(
        seedColor: Color(0xFF0A714E),
    ),
      useMaterial3: true,
      scaffoldBackgroundColor: Color(0xFFF4F8F5),
     cardTheme: CardThemeData(
      elevation: 1,
      color: Color(0xFFFFFFFF),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(20),
      ),
     ),
     textTheme: const TextTheme(
  headlineSmall: TextStyle(
    fontSize: 24,
    fontWeight: FontWeight.bold,
  ),
),

    );
  }
}