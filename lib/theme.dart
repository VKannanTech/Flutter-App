import 'package:flutter/material.dart';

class AppTheme {
  static ThemeData lightTheme = ThemeData(
    primarySwatch: Colors.blue,
    scaffoldBackgroundColor: Colors.white,
    cardColor: Colors.grey[100],
    textTheme: const TextTheme(
      bodyMedium: TextStyle(color: Colors.black87, fontSize: 16),
      titleMedium: TextStyle(color: Colors.black87, fontWeight: FontWeight.bold, fontSize: 18),
      headlineSmall: TextStyle(color: Colors.blue, fontWeight: FontWeight.bold, fontSize: 22),
    ),
    colorScheme: ColorScheme.light(
      primary: Colors.blue,
      secondary: Colors.green,
      tertiary: Colors.orange, // For Flagged for Review
      surface: Colors.grey[100]!,
    ),
  );

  static ThemeData darkTheme = ThemeData(
    primarySwatch: Colors.blue,
    scaffoldBackgroundColor: Colors.grey[900],
    cardColor: Colors.grey[800],
    textTheme: const TextTheme(
      bodyMedium: TextStyle(color: Colors.white70, fontSize: 16),
      titleMedium: TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 18),
      headlineSmall: TextStyle(color: Colors.blueAccent, fontWeight: FontWeight.bold, fontSize: 22),
    ),
    colorScheme: ColorScheme.dark(
      primary: Colors.blue,
      secondary: Colors.greenAccent,
      tertiary: Colors.orangeAccent,
      surface: Colors.grey[800]!,
    ),
  );
}