import 'package:flutter/material.dart';

class BillColors {
  static const navy = Color(0xFF102A43);
  static const gold = Color(0xFFF7C948);
  static const mist = Color(0xFFE8F1F5);
  static const ink = Color(0xFF0B1F2E);
  static const muted = Color(0xFF486581);
}

ThemeData buildBillTheme() {
  return ThemeData(
    useMaterial3: true,
    colorScheme: ColorScheme.fromSeed(
      seedColor: BillColors.navy,
      brightness: Brightness.light,
      primary: BillColors.navy,
      onPrimary: const Color(0xFFF0F4F8),
      secondary: BillColors.gold,
      surface: BillColors.mist,
    ),
    scaffoldBackgroundColor: BillColors.mist,
    appBarTheme: const AppBarTheme(
      backgroundColor: Colors.transparent,
      foregroundColor: BillColors.navy,
      elevation: 0,
    ),
    filledButtonTheme: FilledButtonThemeData(
      style: FilledButton.styleFrom(
        backgroundColor: BillColors.navy,
        foregroundColor: const Color(0xFFF0F4F8),
        padding: const EdgeInsets.symmetric(horizontal: 22, vertical: 14),
      ),
    ),
  );
}
