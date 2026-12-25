import 'package:flutter/material.dart';

/// PLACEHOLDER: not a verified European Pay colour.
/// Replace with the value sampled from the real app; every screen follows it.
const brandColor = Color(0xFF1F3A93);

/// Spacing scale.
const spaceS = 8.0;
const spaceM = 16.0;
const spaceL = 24.0;

ThemeData buildTheme(Brightness brightness) {
  return ThemeData(
    colorScheme: ColorScheme.fromSeed(
      seedColor: brandColor,
      brightness: brightness,
    ),
    filledButtonTheme: FilledButtonThemeData(
      style: FilledButton.styleFrom(minimumSize: const Size(64, 52)),
    ),
    outlinedButtonTheme: OutlinedButtonThemeData(
      style: OutlinedButton.styleFrom(minimumSize: const Size(64, 52)),
    ),
  );
}
