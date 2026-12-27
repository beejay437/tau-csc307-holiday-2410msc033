import 'package:material_ui/material_ui.dart';

/// One unit, e.g. kilometre. Every unit knows how to turn a value into the
/// category's base unit and back, so any unit can convert to any other unit
/// in the same category: value -> base -> target.
class UnitDef {
  const UnitDef({
    required this.name,
    required this.symbol,
    required this.toBase,
    required this.fromBase,
    this.subSymbol,
    this.subPerUnit,
  });

  /// A unit that is a fixed multiple of the base unit, e.g. 1 km = 1000 m.
  /// Feet and pounds also pass [subSymbol] and [subPerUnit] (12 in = 1 ft,
  /// 16 oz = 1 lb) so they can be typed as "6 ft 1 in" or "8 lb 4 oz".
  UnitDef.linear(
    String name,
    String symbol,
    double factor, {
    String? subSymbol,
    int? subPerUnit,
  }) : this(
          name: name,
          symbol: symbol,
          toBase: (value) => value * factor,
          fromBase: (base) => base / factor,
          subSymbol: subSymbol,
          subPerUnit: subPerUnit,
        );

  final String name;
  final String symbol;
  final double Function(double) toBase;
  final double Function(double) fromBase;

  /// The smaller unit this one splits into, e.g. "in" for feet. Null if none.
  final String? subSymbol;

  /// How many of the smaller unit make one of this unit, e.g. 12 for feet.
  final int? subPerUnit;
}

class UnitCategory {
  const UnitCategory({
    required this.name,
    required this.icon,
    required this.units,
  });

  final String name;
  final IconData icon;
  final List<UnitDef> units;
}

/// The first two units of each category are the starting "from" and "to".
/// Base units: metre, kilogram, degree Celsius and litre.
final List<UnitCategory> unitCategories = [
  UnitCategory(
    name: 'Length',
    icon: Icons.straighten,
    units: [
      UnitDef.linear('Kilometre', 'km', 1000),
      UnitDef.linear('Metre', 'm', 1),
      UnitDef.linear('Centimetre', 'cm', 0.01),
      UnitDef.linear('Millimetre', 'mm', 0.001),
      UnitDef.linear('Mile', 'mi', 1609.344),
      UnitDef.linear('Yard', 'yd', 0.9144),
      UnitDef.linear('Foot', 'ft', 0.3048, subSymbol: 'in', subPerUnit: 12),
      UnitDef.linear('Inch', 'in', 0.0254),
    ],
  ),
  UnitCategory(
    name: 'Mass',
    icon: Icons.scale_outlined,
    units: [
      UnitDef.linear('Kilogram', 'kg', 1),
      UnitDef.linear('Gram', 'g', 0.001),
      UnitDef.linear('Tonne', 't', 1000),
      UnitDef.linear('Pound', 'lb', 0.45359237, subSymbol: 'oz', subPerUnit: 16),
      UnitDef.linear('Ounce', 'oz', 0.028349523125),
    ],
  ),
  UnitCategory(
    name: 'Temperature',
    icon: Icons.thermostat,
    units: [
      // Temperature scales have different zero points, so they are not just
      // multiples of each other. Celsius is the base.
      UnitDef(
        name: 'Celsius',
        symbol: '\u00B0C',
        toBase: (value) => value,
        fromBase: (base) => base,
      ),
      UnitDef(
        name: 'Fahrenheit',
        symbol: '\u00B0F',
        toBase: (value) => (value - 32) * 5 / 9,
        fromBase: (base) => base * 9 / 5 + 32,
      ),
      UnitDef(
        name: 'Kelvin',
        symbol: 'K',
        toBase: (value) => value - 273.15,
        fromBase: (base) => base + 273.15,
      ),
    ],
  ),
  UnitCategory(
    name: 'Volume',
    icon: Icons.water_drop_outlined,
    units: [
      UnitDef.linear('Litre', 'L', 1),
      UnitDef.linear('Millilitre', 'mL', 0.001),
      UnitDef.linear('US gallon', 'gal', 3.785411784),
      UnitDef.linear('US cup', 'cup', 0.2365882365),
    ],
  ),
];
