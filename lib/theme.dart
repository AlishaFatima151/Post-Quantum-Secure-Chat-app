import 'package:flutter/material.dart';

class AppTheme {
  // Palette (extracted from your logo) — Neon gradient style
  static const Color bgDark = Color(0xFF020617);    // deep navy background
  static const Color cardDark = Color(0xFF0C1020);  // cards/appbar
  static const Color primary = Color(0xFF00C6FF);   // cyan
  static const Color accent = Color(0xFF6A00FF);    // purple
  static const Color neon = Color(0xFF09FBD3);      // aqua neon (glow)
  static const Color cyan = Color(0xFF0A84FF);      // soft blue
  static const Color chatBubble = Color(0xFF111317); // darker chat bubble
  static const Color textBright = Color(0xFFFFFFFF);
  static const Color textDim = Color(0xFF9CA3AF);

  // Neon gradients
  static const LinearGradient neonGradient = LinearGradient(
    colors: [AppTheme.neon, AppTheme.primary, AppTheme.accent],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );

  static final ThemeData darkTheme = ThemeData(
    brightness: Brightness.dark,
    useMaterial3: true,
    scaffoldBackgroundColor: bgDark,
    primaryColor: primary,
    fontFamily: 'Roboto',
    appBarTheme: const AppBarTheme(
      backgroundColor: cardDark,
      foregroundColor: textBright,
      elevation: 4,
    ),
    colorScheme: const ColorScheme.dark(
      primary: primary,
      secondary: accent,
      surface: cardDark,
      onSurface: textBright,
    ),
    textTheme: const TextTheme(
      bodyLarge: TextStyle(color: textBright),
      bodyMedium: TextStyle(color: textBright),
    ),
    inputDecorationTheme: InputDecorationTheme(
      filled: true,
      fillColor: cardDark,
      hintStyle: TextStyle(color: textDim),
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(14),
        borderSide: BorderSide(color: cyan.withOpacity(0.3)),
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(14),
        borderSide: BorderSide(color: neon, width: 1.6),
      ),
    ),
    bottomNavigationBarTheme: BottomNavigationBarThemeData(
      backgroundColor: cardDark,
      selectedItemColor: neon,
      unselectedItemColor: textDim,
      type: BottomNavigationBarType.fixed,
      elevation: 12,
    ),
  );
}
