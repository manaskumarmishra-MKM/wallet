import 'package:flutter/material.dart';

// Navy and red taken from the European Pay assignment brief.
const brandNavy = Color(0xFF172B55);
const brandRed = Color(0xFFD8323F);

/// Spacing scale.
const spaceS = 8.0;
const spaceM = 16.0;
const spaceL = 24.0;

ThemeData buildTheme(Brightness brightness) {
  return ThemeData(
    colorScheme: ColorScheme.fromSeed(
      seedColor: brandNavy,
      brightness: brightness,
      // Exact navy in light mode; dark mode uses the generated lighter tone.
      primary: brightness == Brightness.light ? brandNavy : null,
      onPrimary: brightness == Brightness.light ? Colors.white : null,
    ),
    progressIndicatorTheme: const ProgressIndicatorThemeData(color: brandRed),
    filledButtonTheme: FilledButtonThemeData(
      style: FilledButton.styleFrom(minimumSize: const Size(64, 52)),
    ),
    outlinedButtonTheme: OutlinedButtonThemeData(
      style: OutlinedButton.styleFrom(minimumSize: const Size(64, 52)),
    ),
  );
}
