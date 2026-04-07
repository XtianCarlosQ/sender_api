import 'package:flutter/material.dart';

/// Builds the visual theme used by the phase 1 sender interface.
abstract final class AppTheme {
  /// Returns the default light theme for web, desktop, and mobile.
  static ThemeData light() {
    // The previous palette was too luminous, so this version keeps a calmer,
    // lower-contrast light theme with darker neutrals and less white glare.
    const Color surface = Color(0xFFE2E0DA);
    const Color surfaceHigh = Color(0xFFF0EEE8);
    const Color ink = Color(0xFF183038);
    const Color teal = Color(0xFF21545A);
    const Color cyan = Color(0xFF5E949A);
    const Color accent = Color(0xFF3A6C73);

    final ColorScheme colorScheme = ColorScheme.fromSeed(
      seedColor: teal,
      brightness: Brightness.light,
      primary: teal,
      secondary: cyan,
      surface: surfaceHigh,
    ).copyWith(
      primary: teal,
      secondary: cyan,
      tertiary: accent,
      surface: surfaceHigh,
      onSurface: ink,
      error: const Color(0xFF9F3A32),
    );

    return ThemeData(
      useMaterial3: true,
      colorScheme: colorScheme,
      scaffoldBackgroundColor: surface,
      fontFamily: 'Segoe UI',
      appBarTheme: const AppBarTheme(
        centerTitle: false,
        backgroundColor: Colors.transparent,
        foregroundColor: ink,
        elevation: 0,
      ),
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: const Color(0xFFF6F4EF),
        contentPadding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(14),
          borderSide: BorderSide(color: teal.withValues(alpha: 0.14)),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(14),
          borderSide: BorderSide(color: teal.withValues(alpha: 0.14)),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(14),
          borderSide: const BorderSide(color: cyan, width: 1.2),
        ),
      ),
      cardTheme: CardThemeData(
        color: const Color(0xFFFBF9F4).withValues(alpha: 0.90),
        elevation: 0,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(18)),
        margin: EdgeInsets.zero,
      ),
      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          backgroundColor: teal,
          foregroundColor: Colors.white,
          padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 14),
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
        ),
      ),
      outlinedButtonTheme: OutlinedButtonThemeData(
        style: OutlinedButton.styleFrom(
          foregroundColor: teal,
          side: BorderSide(color: teal.withValues(alpha: 0.24)),
          padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
        ),
      ),
      textTheme: const TextTheme(
        headlineMedium: TextStyle(
          fontSize: 22,
          fontWeight: FontWeight.w700,
          color: ink,
          letterSpacing: -0.4,
        ),
        titleLarge: TextStyle(fontSize: 18, fontWeight: FontWeight.w700, color: ink),
        titleMedium: TextStyle(fontSize: 14, fontWeight: FontWeight.w600, color: ink),
        bodyLarge: TextStyle(fontSize: 14, height: 1.4, color: ink),
        bodyMedium: TextStyle(fontSize: 13, height: 1.35, color: ink),
      ),
    );
  }
}
