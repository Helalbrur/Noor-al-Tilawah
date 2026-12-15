import 'package:flutter/material.dart';

const seed = Color(0xFF0F6B55);
const gold = Color(0xFFE0B252);

ThemeData appTheme(Brightness brightness) {
  final scheme =
      ColorScheme.fromSeed(seedColor: seed, brightness: brightness);
  return ThemeData(
    useMaterial3: true,
    colorScheme: scheme,
    fontFamily: 'HindSiliguri',
    fontFamilyFallback: const ['Amiri'],
    appBarTheme: const AppBarTheme(
      backgroundColor: seed,
      foregroundColor: Colors.white,
      centerTitle: true,
    ),
    cardTheme: CardThemeData(
      elevation: 0,
      color: scheme.surfaceContainerLow,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(18),
        side: BorderSide(color: scheme.outlineVariant),
      ),
    ),
  );
}
