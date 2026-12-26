import 'package:material_ui/material_ui.dart';

/// Font family names. They must match the `family:` entries in pubspec.yaml.
class AppText {
  AppText._();

  static const String display = 'BarlowCondensed'; // names and headings
  static const String body = 'Barlow'; // paragraphs and values
  static const String mono = 'DMMono'; // labels, tags and codes
}

/// Every colour used in the app, one set per mode.
class AppPalette {
  const AppPalette({
    required this.background,
    required this.surface,
    required this.border,
    required this.outline,
    required this.ink,
    required this.muted,
    required this.accent,
    required this.onAccent,
    required this.accentSoft,
  });

  final Color background;
  final Color surface; // the ID card itself
  final Color border; // hairlines
  final Color outline; // the card's outer edge
  final Color ink; // main text and heavy rules
  final Color muted; // secondary text
  final Color accent; // signal orange
  final Color onAccent; // text drawn on top of the accent
  final Color accentSoft; // hover tint

  static const AppPalette light = AppPalette(
    background: Color(0xFFE2E4E2),
    surface: Color(0xFFFFFFFF),
    border: Color(0xFFC3C8C9),
    outline: Color(0xFF111214),
    ink: Color(0xFF111214),
    muted: Color(0xFF5A6065),
    accent: Color(0xFFFF5B1F),
    onAccent: Color(0xFF111214),
    accentSoft: Color(0xFFFFE3D6),
  );

  static const AppPalette dark = AppPalette(
    background: Color(0xFF0C0D0E),
    surface: Color(0xFF161819),
    border: Color(0xFF2E3235),
    outline: Color(0xFF3B4044),
    ink: Color(0xFFF1F1EC),
    muted: Color(0xFF8D9297),
    accent: Color(0xFFFF6A2B),
    onAccent: Color(0xFF111214),
    accentSoft: Color(0xFF3A2218),
  );

  /// Picks the palette that matches the theme currently on screen.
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
      fontFamily: AppText.body,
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
        surfaceTintColor: Colors.transparent,
        elevation: 0,
        scrolledUnderElevation: 0,
        centerTitle: false,
      ),
    );
  }
}
