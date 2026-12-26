import 'package:flutter/material.dart';

/// All colours used in the app live here, one set for each mode.
class AppPalette {
  const AppPalette({
    required this.background,
    required this.surface,
    required this.border,
    required this.ink,
    required this.muted,
    required this.accent,
    required this.onAccent,
    required this.accentSoft,
  });

  final Color background;
  final Color surface;
  final Color border;
  final Color ink; // main text
  final Color muted; // secondary text
  final Color accent;
  final Color onAccent; // text/icons drawn on top of the accent colour
  final Color accentSoft; // light tint of the accent for chips and icon tiles

  static const AppPalette light = AppPalette(
    background: Color(0xFFE9EEF0),
    surface: Color(0xFFFFFFFF),
    border: Color(0xFFD0D9DD),
    ink: Color(0xFF0F1A1F),
    muted: Color(0xFF55666F),
    accent: Color(0xFF0A6D5F),
    onAccent: Color(0xFFFFFFFF),
    accentSoft: Color(0xFFD6EEE8),
  );

  static const AppPalette dark = AppPalette(
    background: Color(0xFF12171B),
    surface: Color(0xFF1B2227),
    border: Color(0xFF2D3840),
    ink: Color(0xFFE6ECEF),
    muted: Color(0xFF8FA0A9),
    accent: Color(0xFF3FC8A8),
    onAccent: Color(0xFF04201A),
    accentSoft: Color(0xFF1F3A35),
  );

  /// Picks the right palette for the theme that is currently active.
  static AppPalette of(BuildContext context) {
    return Theme.of(context).brightness == Brightness.dark ? dark : light;
  }
}

class AppTheme {
  AppTheme._();

  static ThemeData get light => _build(AppPalette.light, Brightness.light);
  static ThemeData get dark => _build(AppPalette.dark, Brightness.dark);

  static ThemeData _build(AppPalette p, Brightness brightness) {
    return ThemeData(
      useMaterial3: true,
      brightness: brightness,
      scaffoldBackgroundColor: p.background,
      colorScheme: ColorScheme(
        brightness: brightness,
        primary: p.accent,
        onPrimary: p.onAccent,
        secondary: p.accent,
        onSecondary: p.onAccent,
        error: const Color(0xFFB3261E),
        onError: Colors.white,
        surface: p.surface,
        onSurface: p.ink,
        outline: p.muted,
      ),
      appBarTheme: AppBarTheme(
        backgroundColor: p.background,
        foregroundColor: p.ink,
        elevation: 0,
        scrolledUnderElevation: 0,
        centerTitle: false,
      ),
      snackBarTheme: SnackBarThemeData(
        behavior: SnackBarBehavior.floating,
        backgroundColor: p.ink,
        contentTextStyle: TextStyle(color: p.background, fontSize: 14),
      ),
    );
  }
}
