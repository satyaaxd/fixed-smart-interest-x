// lib/core/theme/app_theme.dart
// BUG FIXED: 'AppBarThemeData' does not exist — correct class is 'AppBarTheme'.
// BUG FIXED: 'CardThemeData' does not exist — correct class is 'CardTheme'.
//            These caused compile errors on Flutter stable channel.

import 'package:flutter/material.dart';

class AppTheme {
  static ThemeData get lightTheme {
    return ThemeData(
      useMaterial3: true,
      colorScheme: ColorScheme.fromSeed(
        seedColor: const Color(0xFF0D2344),
        brightness: Brightness.light,
      ),
      scaffoldBackgroundColor: const Color(0xFFF9F7F0),
      cardTheme: const CardTheme(
        elevation: 0,
        color: Colors.white,
      ),
      appBarTheme: const AppBarTheme(
        backgroundColor: Colors.transparent,
        elevation: 0,
        centerTitle: false,
        foregroundColor: Colors.black,
      ),
      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          backgroundColor: const Color(0xFF0D2344),
          foregroundColor: Colors.white,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(14),
          ),
        ),
      ),
    );
  }
}
