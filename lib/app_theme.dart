import 'package:flutter/material.dart';

class AppTheme {
  // Colors matched to screenshots (approximate)
  static const Color green = Color(0xFF1DB954); // primary success green
  static const Color orange = Color(0xFFFFA726);
  static const Color dark = Color(0xFF111111);
  static const Color blue = Color(0xFF1E3A8A);
  static const Color lightGrey = Color(0xFFF5F5F5);

  static ThemeData get theme {
    return ThemeData(
      primaryColor: green,
      scaffoldBackgroundColor: Colors.white,
      fontFamily: 'Roboto',
      colorScheme: ColorScheme.fromSeed(
        seedColor: green,
        primary: green,
        secondary: blue,
      ),
      inputDecorationTheme: const InputDecorationTheme(
        border: OutlineInputBorder(),
        filled: true,
        fillColor: Colors.white,
        contentPadding: EdgeInsets.symmetric(horizontal: 12, vertical: 14),
      ),
      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          backgroundColor: dark,
          foregroundColor: Colors.white,
          minimumSize: const Size(double.infinity, 48),
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
        ),
      ),
      textButtonTheme: TextButtonThemeData(
        style: TextButton.styleFrom(
          foregroundColor: green,
          textStyle: const TextStyle(fontWeight: FontWeight.w600),
        ),
      ),
      appBarTheme: const AppBarTheme(
        backgroundColor: Colors.white,
        foregroundColor: Colors.black,
        elevation: 0,
      ),
    );
  }
}
