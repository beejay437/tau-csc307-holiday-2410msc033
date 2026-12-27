import 'package:flutter_test/flutter_test.dart';

import 'package:app3_expense_tracker/utils/formatters.dart';

void main() {
  group('formatNaira', () {
    test('adds thousands separators', () {
      expect(formatNaira(1234567.5), '\u20A61,234,567.50');
      expect(formatNaira(1000), '\u20A61,000');
    });

    test('hides the decimals on whole amounts', () {
      expect(formatNaira(3500), '\u20A63,500');
      expect(formatNaira(0), '\u20A60');
    });

    test('keeps two decimals when there are cents', () {
      expect(formatNaira(999.99), '\u20A6999.99');
      expect(formatNaira(12.5), '\u20A612.50');
    });

    test('puts the minus sign before the naira sign', () {
      expect(formatNaira(-2500), '-\u20A62,500');
    });
  });

  group('formatDate', () {
    test('uses day, short month and year', () {
      expect(formatDate(DateTime(2026, 12, 27)), '27 Dec 2026');
      expect(formatDate(DateTime(2026, 1, 5)), '5 Jan 2026');
    });
  });

  group('describeDate', () {
    final today = DateTime(2026, 12, 27, 15, 30);

    test('says Today for the same day', () {
      expect(describeDate(DateTime(2026, 12, 27), today), 'Today');
    });

    test('says Yesterday for the day before', () {
      expect(describeDate(DateTime(2026, 12, 26), today), 'Yesterday');
    });

    test('shows the full date for anything older', () {
      expect(describeDate(DateTime(2026, 12, 20), today), '20 Dec 2026');
    });

    test('works across a month boundary', () {
      final firstOfMonth = DateTime(2027, 1, 1);
      expect(describeDate(DateTime(2026, 12, 31), firstOfMonth), 'Yesterday');
    });
  });
}
