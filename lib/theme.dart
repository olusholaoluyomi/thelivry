import 'package:flutter/material.dart';

ThemeData appTheme = ThemeData(
  useMaterial3: true,
  fontFamily: 'Inter',
  colorScheme: ColorScheme.fromSeed(
    seedColor: const Color(0xFF008000),
    primary: const Color(0xFF008000),
    secondary: const Color(0xFFFF8C00),
  ),
  scaffoldBackgroundColor: Colors.white,
  appBarTheme: AppBarTheme().copyWith(
    backgroundColor: Colors.white,
  ),
  textTheme: const TextTheme().copyWith(
    titleLarge: TextStyle(
      fontSize: 40,
      height: 56 / 40,
      fontWeight: FontWeight.w600,
    ),
    titleMedium: TextStyle(
      fontSize: 24,
      height: 28.8 / 24,
      fontWeight: FontWeight.w600,
    ),
    titleSmall: TextStyle(
      fontSize: 22,
      height: 24 / 22,
      fontWeight: FontWeight.w500,
    ),
    labelLarge: TextStyle(
      fontSize: 18,
      height: 22.4 / 18,
      fontWeight: FontWeight.w500,
    ),
    bodyLarge: TextStyle(
      fontSize: 18,
      height: 22.4 / 18,
      fontWeight: FontWeight.w400,
    ),
    bodyMedium: TextStyle(
      fontSize: 16,
      height: 21 / 16,
      fontWeight: FontWeight.w400,
    ),
    bodySmall: TextStyle(
      fontSize: 14,
      height: 16.8 / 14,
      fontWeight: FontWeight.w400,
    ),
  ),
  textButtonTheme: const TextButtonThemeData(),
  inputDecorationTheme: const InputDecorationTheme(
    border: OutlineInputBorder(),
  ),
);
