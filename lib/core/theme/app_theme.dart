import 'package:flutter/material.dart';

class AppTheme {
  AppTheme._();

  // Cybersecurity Navy Blue, White & Light Blue Palette
  static const Color navyDark = Color(0xFF0A192F);
  static const Color navySurface = Color(0xFF112240);
  static const Color navyLight = Color(0xFF1D3557);
  static const Color lightBlue = Color(0xFF38BDF8);
  static const Color lightBlueSoft = Color(0xFFBAE6FD);
  static const Color white = Color(0xFFFFFFFF);
  static const Color textMuted = Color(0xFF94A3B8);
  static const Color warningAmber = Color(0xFFF59E0B);
  static const Color criticalRed = Color(0xFFEF4444);
  static const Color safeGreen = Color(0xFF10B981);

  static ThemeData get darkTheme {
    return ThemeData(
      useMaterial3: true,
      brightness: Brightness.dark,
      scaffoldBackgroundColor: navyDark,
      primaryColor: lightBlue,
      colorScheme: const ColorScheme.dark(
        primary: lightBlue,
        secondary: lightBlueSoft,
        surface: navySurface,
        onPrimary: navyDark,
        onSecondary: navyDark,
        onSurface: white,
        error: criticalRed,
      ),
      appBarTheme: const AppBarTheme(
        backgroundColor: navyDark,
        foregroundColor: white,
        elevation: 0,
        centerTitle: false,
        titleTextStyle: TextStyle(
          color: white,
          fontSize: 20,
          fontWeight: FontWeight.w700,
          letterSpacing: 1.8,
        ),
      ),
      cardTheme: CardTheme(
        color: navySurface,
        elevation: 0,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(16),
          side: BorderSide(color: lightBlue.withOpacity(0.18)),
        ),
      ),
      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          backgroundColor: lightBlue,
          foregroundColor: navyDark,
          elevation: 0,
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 14),
          textStyle: const TextStyle(
            fontWeight: FontWeight.w700,
            letterSpacing: 0.6,
          ),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
          ),
        ),
      ),
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: navySurface,
        hintStyle: const TextStyle(color: textMuted),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: BorderSide(color: lightBlue.withOpacity(0.25)),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: BorderSide(color: lightBlue.withOpacity(0.25)),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: const BorderSide(color: lightBlue, width: 1.5),
        ),
      ),
    );
  }
}
