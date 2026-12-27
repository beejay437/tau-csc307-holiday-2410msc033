import 'package:flutter_test/flutter_test.dart';

import 'package:app2_unit_converter/models/unit_category.dart';
import 'package:app2_unit_converter/services/unit_converter.dart';

/// Finds a unit by category name and symbol, e.g. unit('Length', 'km').
UnitDef unit(String category, String symbol) {
  return unitCategories
      .firstWhere((c) => c.name == category)
      .units
      .firstWhere((u) => u.symbol == symbol);
}

void main() {
  group('convert', () {
    test('kilometres to metres', () {
      final result = convert(1, unit('Length', 'km'), unit('Length', 'm'));
      expect(result, closeTo(1000, 1e-9));
    });

    test('miles to metres', () {
      final result = convert(1, unit('Length', 'mi'), unit('Length', 'm'));
      expect(result, closeTo(1609.344, 1e-6));
    });

    test('kilograms to grams', () {
      final result = convert(2.5, unit('Mass', 'kg'), unit('Mass', 'g'));
      expect(result, closeTo(2500, 1e-6));
    });

    test('pounds to kilograms', () {
      final result = convert(1, unit('Mass', 'lb'), unit('Mass', 'kg'));
      expect(result, closeTo(0.45359237, 1e-9));
    });

    test('Celsius to Fahrenheit', () {
      final result = convert(
        100,
        unit('Temperature', '\u00B0C'),
        unit('Temperature', '\u00B0F'),
      );
      expect(result, closeTo(212, 1e-9));
    });

    test('Fahrenheit to Celsius', () {
      final result = convert(
        32,
        unit('Temperature', '\u00B0F'),
        unit('Temperature', '\u00B0C'),
      );
      expect(result, closeTo(0, 1e-9));
    });

    test('Celsius to Kelvin', () {
      final result = convert(
        0,
        unit('Temperature', '\u00B0C'),
        unit('Temperature', 'K'),
      );
      expect(result, closeTo(273.15, 1e-9));
    });

    test('-40 is the same in Celsius and Fahrenheit', () {
      final result = convert(
        -40,
        unit('Temperature', '\u00B0C'),
        unit('Temperature', '\u00B0F'),
      );
      expect(result, closeTo(-40, 1e-9));
    });

    test('litres to US gallons', () {
      final result = convert(3.785411784, unit('Volume', 'L'), unit('Volume', 'gal'));
      expect(result, closeTo(1, 1e-9));
    });

    test('converting there and back returns the starting value', () {
      for (final category in unitCategories) {
        for (final a in category.units) {
          for (final b in category.units) {
            final back = convert(convert(42, a, b), b, a);
            expect(back, closeTo(42, 1e-6), reason: '${a.symbol} <-> ${b.symbol}');
          }
        }
      }
    });
  });

  group('formatNumber', () {
    test('drops trailing zeros on whole numbers', () {
      expect(formatNumber(1000.0), '1000');
      expect(formatNumber(212.0), '212');
    });

    test('keeps useful decimals', () {
      expect(formatNumber(0.5), '0.5');
      expect(formatNumber(33.8), '33.8');
    });

    test('handles zero and negatives', () {
      expect(formatNumber(0), '0');
      expect(formatNumber(-40), '-40');
    });

    test('uses scientific notation for tiny and huge numbers', () {
      expect(formatNumber(1e-9), contains('e-9'));
      expect(formatNumber(1e13), contains('e+13'));
    });

    test('shows a dash when the value is not a number', () {
      expect(formatNumber(double.nan), '\u2014');
    });
  });
}
