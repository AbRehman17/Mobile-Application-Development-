import 'package:flutter/material.dart';

const deepGreen = Color(0xFF0F5132);
const cream = Color(0xFFF7F1E3);
const gold = Color(0xFFC9A227);

final appTheme = ThemeData(
  useMaterial3: true,
  colorScheme: ColorScheme.fromSeed(
    seedColor: deepGreen,
    primary: deepGreen,
    secondary: gold,
  ),
  scaffoldBackgroundColor: cream,
  appBarTheme: const AppBarTheme(
    backgroundColor: deepGreen,
    foregroundColor: Colors.white,
    // "green app bar with a gold line on every screen"
    shape: Border(bottom: BorderSide(color: gold, width: 3)),
  ),
  cardTheme: CardThemeData(
    color: Colors.white,
    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
  ),
  navigationBarTheme: NavigationBarThemeData(
    backgroundColor: Colors.white,
    indicatorColor: gold.withValues(alpha: 0.3),
  ),
);
