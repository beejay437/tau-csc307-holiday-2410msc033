import 'package:material_ui/material_ui.dart';

/// Font family names. They must match the `family:` entries in pubspec.yaml.
class AppText {
  AppText._();

  static const String display = 'BarlowCondensed'; // titles and headings
  static const String body = 'Barlow'; // paragraphs
  static const String mono = 'DMMono'; // labels and small details
}

/// Every colour used in the app, one set per mode.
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
    required this.success,
    required this.danger,
    required this.onDanger,
  });

  final Color background;
  final Color surface; // cards and fields
  final Color border; // hairlines
  final Color ink; // main text, outlines and heavy rules
  final Color muted; // secondary text
  final Color accent; // signal orange
  final Color onAccent; // text drawn on top of the accent
  final Color accentSoft; // highlight tint
  final Color success; // green, used for completed tasks
  final Color danger; // errors and the swipe-to-delete background
  final Color onDanger; // text drawn on top of danger

  static const AppPalette light = AppPalette(
    background: Color(0xFFE2E4E2),
    surface: Color(0xFFFFFFFF),
    border: Color(0xFFC3C8C9),
    ink: Color(0xFF111214),
    muted: Color(0xFF5A6065),
    accent: Color(0xFFFF5B1F),
    onAccent: Color(0xFF111214),
    accentSoft: Color(0xFFFFE3D6),
    success: Color(0xFF3DBE7F),
    danger: Color(0xFFB3261E),
    onDanger: Color(0xFFFFFFFF),
  );

  static const AppPalette dark = AppPalette(
    background: Color(0xFF0C0D0E),
    surface: Color(0xFF161819),
    border: Color(0xFF2E3235),
    ink: Color(0xFFF1F1EC),
    muted: Color(0xFF8D9297),
    accent: Color(0xFFFF6A2B),
    onAccent: Color(0xFF111214),
    accentSoft: Color(0xFF3A2218),
    success: Color(0xFF4ED28F),
    danger: Color(0xFFFF8A80),
    onDanger: Color(0xFF111214),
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
        error: p.danger,
        onError: p.onDanger,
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
      // The "Undo" button on the delete message.
      snackBarTheme: SnackBarThemeData(actionTextColor: p.onAccent),
    );
  }

  /// The look shared by every text field: square-ish corners, heavy outline,
  /// orange when focused and red when there is an error.
  static InputDecoration fieldDecoration(
    BuildContext context, {
    required String label,
    String? hint,
    Widget? prefixIcon,
    Widget? suffixIcon,
    bool multiline = false,
  }) {
    final p = AppPalette.of(context);

    OutlineInputBorder border(Color color, double width) {
      return OutlineInputBorder(
        borderRadius: BorderRadius.circular(4),
        borderSide: BorderSide(color: color, width: width),
      );
    }

    return InputDecoration(
      labelText: label,
      hintText: hint,
      prefixIcon: prefixIcon,
      suffixIcon: suffixIcon,
      alignLabelWithHint: multiline,
      filled: true,
      fillColor: p.surface,
      labelStyle: TextStyle(fontFamily: AppText.mono, fontSize: 14, color: p.muted),
      floatingLabelStyle: TextStyle(
        fontFamily: AppText.mono,
        fontSize: 14,
        color: p.ink,
      ),
      hintStyle: TextStyle(color: p.muted),
      errorStyle: TextStyle(
        fontFamily: AppText.mono,
        fontSize: 12,
        color: p.danger,
      ),
      border: border(p.ink, 1.5),
      enabledBorder: border(p.ink, 1.5),
      focusedBorder: border(p.accent, 2.5),
      errorBorder: border(p.danger, 1.5),
      focusedErrorBorder: border(p.danger, 2.5),
    );
  }
}
