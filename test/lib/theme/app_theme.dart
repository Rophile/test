// lib/theme/app_theme.dart
// Tema visual Rophile — soft feminine luxury

import 'package:flutter/material.dart';

class AppTheme {
  // ── Color Palette ─────────────────────────────────────────────────────────
  static const Color rosePrimary = Color(0xFFD4748C);
  static const Color roseDark = Color(0xFFB05470);
  static const Color roseLight = Color(0xFFF2C4CE);
  static const Color creamBg = Color(0xFFFDF6F0);
  static const Color creamCard = Color(0xFFFFFAF7);
  static const Color goldAccent = Color(0xFFCDA97A);
  static const Color goldLight = Color(0xFFEDD9B0);
  static const Color textDark = Color(0xFF2C1A1D);
  static const Color textMid = Color(0xFF7A5C62);
  static const Color textLight = Color(0xFFB89FA3);
  static const Color successGreen = Color(0xFF7DB87A);
  static const Color errorRed = Color(0xFFD4745A);

  static ThemeData get theme {
    return ThemeData(
      useMaterial3: true,
      colorScheme: ColorScheme.light(
        primary: rosePrimary,
        secondary: goldAccent,
        surface: creamBg,
        error: errorRed,
        onPrimary: Colors.white,
        onSecondary: textDark,
        onSurface: textDark,
      ),
      scaffoldBackgroundColor: creamBg,
      fontFamily: 'Georgia',
      appBarTheme: const AppBarTheme(
        backgroundColor: creamBg,
        foregroundColor: textDark,
        elevation: 0,
        centerTitle: true,
        titleTextStyle: TextStyle(
          fontFamily: 'Georgia',
          fontSize: 20,
          fontWeight: FontWeight.bold,
          color: textDark,
          letterSpacing: 1.5,
        ),
      ),
      cardTheme: CardThemeData(
        color: creamCard,
        elevation: 0,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(16),
          side: const BorderSide(color: Color(0xFFEDD9B0), width: 1),
        ),
      ),
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: Colors.white,
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(30),
          borderSide: const BorderSide(color: roseLight),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(30),
          borderSide: const BorderSide(color: roseLight),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(30),
          borderSide: const BorderSide(color: rosePrimary, width: 1.5),
        ),
        contentPadding: const EdgeInsets.symmetric(
          horizontal: 20,
          vertical: 12,
        ),
        hintStyle: const TextStyle(color: textLight, fontSize: 14),
      ),
      chipTheme: ChipThemeData(
        backgroundColor: Colors.white,
        selectedColor: rosePrimary,
        labelStyle: const TextStyle(fontSize: 12, color: textMid),
        side: const BorderSide(color: roseLight),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
        padding: const EdgeInsets.symmetric(horizontal: 4),
      ),
    );
  }
}
