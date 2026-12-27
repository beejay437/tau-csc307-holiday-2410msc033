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

/// Joins a main value and its smaller part into one number, e.g. 6 ft 1 in is
/// 6 + 1/12 feet. The smaller part takes the sign of the main value.
double combineCompound(double mainValue, double extra, int perUnit) {
  final sign = mainValue.isNegative ? -1 : 1;
  return mainValue + sign * extra / perUnit;
}

/// Splits a value into whole units and a remainder in the smaller unit, e.g.
/// 5.97 ft is 5 ft 11.64 in. The remainder is rounded to 2 decimals.
({bool negative, int whole, double rest}) splitCompound(
  double value,
  int perUnit,
) {
  final magnitude = value.abs();
  var whole = magnitude.floor();
  var rest = double.parse(((magnitude - whole) * perUnit).toStringAsFixed(2));
  if (rest >= perUnit) {
    whole += 1;
    rest = 0;
  }
  return (negative: value < 0, whole: whole, rest: rest);
}

/// "5 ft 11.64 in" for units that have a smaller part (feet, pounds), or null
/// for every other unit.
String? formatCompound(double value, UnitDef unit) {
  final perUnit = unit.subPerUnit;
  final subSymbol = unit.subSymbol;
  if (perUnit == null || subSymbol == null) return null;
  if (value.isNaN || value.isInfinite) return null;

  final parts = splitCompound(value, perUnit);
  final sign = parts.negative ? '-' : '';
  final rest = formatNumber(parts.rest);
  return '$sign${parts.whole} ${unit.symbol} $rest $subSymbol';
}
