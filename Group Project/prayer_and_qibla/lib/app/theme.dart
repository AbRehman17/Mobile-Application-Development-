import 'package:flutter/material.dart';

const deepGreen = Color(0xFF0F5132);
const cream = Color(0xFFF7F1E3);
const gold = Color(0xFFC9A227);

/// Palette helper: gives the right colour for light or dark mode.
/// Use it like:  final p = Pal.of(context);  then  p.bg, p.card, p.text ...
class Pal {
  Pal._(this.dark);
  final bool dark;

  factory Pal.of(BuildContext context) =>
      Pal._(Theme.of(context).brightness == Brightness.dark);

  Color get bg => dark ? const Color(0xFF111A15) : const Color(0xFFFDF9F1);
  Color get card => dark ? const Color(0xFF1F2D25) : const Color(0xFFE9E1C9);
  Color get cardOff => dark ? const Color(0xFF16201A) : Colors.white;
  Color get selected =>
      dark ? const Color(0xFF3B3417) : const Color(0xFFF1E4B0);
  Color get pale => dark ? const Color(0xFF34503F) : const Color(0xFFCBDDD2);
  Color get text => dark ? const Color(0xFFEFE8D2) : deepGreen;
  Color get surface => dark ? const Color(0xFF1A261F) : Colors.white;
  Color get accent => dark ? const Color(0xFF2F7A56) : deepGreen;
  Color get goldDark => const Color(0xFF8A7420);
}

final appTheme = ThemeData(
  useMaterial3: true,
  colorScheme: ColorScheme.fromSeed(
    seedColor: deepGreen,
    primary: deepGreen,
    secondary: gold,
  ),
  scaffoldBackgroundColor: const Color(0xFFFDF9F1),
  appBarTheme: const AppBarTheme(
    backgroundColor: deepGreen,
    foregroundColor: Colors.white,
    shape: Border(bottom: BorderSide(color: gold, width: 3)),
  ),
  cardTheme: CardThemeData(
    color: Colors.white,
    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
  ),
);

final darkTheme = ThemeData(
  useMaterial3: true,
  brightness: Brightness.dark,
  colorScheme: ColorScheme.fromSeed(
    seedColor: deepGreen,
    brightness: Brightness.dark,
    primary: const Color(0xFF2F7A56),
    onPrimary: Colors.white,
    secondary: gold,
  ),
  scaffoldBackgroundColor: const Color(0xFF111A15),
  appBarTheme: const AppBarTheme(
    backgroundColor: deepGreen,
    foregroundColor: Colors.white,
    shape: Border(bottom: BorderSide(color: gold, width: 3)),
  ),
  cardTheme: CardThemeData(
    color: const Color(0xFF1F2D25),
    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
  ),
);
