import 'package:flutter/material.dart';

class AppTheme {
  static ThemeData light() {
    final primary = Color(0xFF1E88E5);
    final accent = Color(0xFFFF7043);
    final bg = Color(0xFFFAFAFA);

    return ThemeData(
      primaryColor: primary,
      colorScheme: ColorScheme.fromSeed(seedColor: primary, primary: primary, secondary: accent),
      scaffoldBackgroundColor: bg,
      appBarTheme: AppBarTheme(backgroundColor: primary, foregroundColor: Colors.white),
      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          backgroundColor: primary,
          foregroundColor: Colors.white,
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
        ),
      ),
      inputDecorationTheme: InputDecorationTheme(
        border: OutlineInputBorder(borderRadius: BorderRadius.circular(8)),
      ),
    );
  }
}
