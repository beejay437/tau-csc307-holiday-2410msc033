import '../models/unit_category.dart';

/// Converts [value] from one unit to another by going through the base unit.
double convert(double value, UnitDef from, UnitDef to) {
  return to.fromBase(from.toBase(value));
}

/// Formats a result for display: up to six decimals with trailing zeros
/// removed, and scientific notation for very small or very large numbers.
String formatNumber(double value) {
  if (value.isNaN || value.isInfinite) return '\u2014';
  if (value == 0) return '0';

  final magnitude = value.abs();
  if (magnitude < 0.000001 || magnitude >= 1e12) {
    return value.toStringAsExponential(4);
  }

  var text = value.toStringAsFixed(6);
  if (text.contains('.')) {
    text = text.replaceAll(RegExp(r'0+$'), '');
    text = text.replaceAll(RegExp(r'\.$'), '');
  }
  return text;
}
