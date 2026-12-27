import 'package:flutter_test/flutter_test.dart';

import 'package:app3_expense_tracker/models/transaction.dart';
import 'package:app3_expense_tracker/services/transaction_summary.dart';
import 'package:app3_expense_tracker/services/validators.dart';

void main() {
  final items = [
    Transaction(
      id: '1',
      title: 'Rice',
      amount: 3500,
      type: TransactionType.expense,
      category: 'Food',
      date: DateTime(2026, 12, 27),
    ),
    Transaction(
      id: '2',
      title: 'Bus',
      amount: 800,
      type: TransactionType.expense,
      category: 'Transport',
      date: DateTime(2026, 12, 27),
    ),
    Transaction(
      id: '3',
      title: 'Allowance',
      amount: 60000,
      type: TransactionType.income,
      category: 'Allowance',
      date: DateTime(2026, 12, 25),
    ),
    Transaction(
      id: '4',
      title: 'Snacks',
      amount: 500,
      type: TransactionType.expense,
      category: 'Food',
      date: DateTime(2026, 12, 26),
    ),
  ];

  group('totals', () {
    test('adds up income and expenses separately', () {
      expect(totalIncome(items), 60000);
      expect(totalExpense(items), 4800);
    });

    test('balance is income minus expenses', () {
      expect(balance(items), 55200);
    });

    test('balance is negative when spending is higher', () {
      final overspent = [items[0], items[1]];
      expect(balance(overspent), -4300);
    });

    test('an empty list gives zeros', () {
      expect(totalIncome([]), 0);
      expect(totalExpense([]), 0);
      expect(balance([]), 0);
    });
  });

  group('applyFilters', () {
    test('returns everything by default', () {
      expect(applyFilters(items).length, 4);
    });

    test('filters by type', () {
      expect(applyFilters(items, type: TypeFilter.expense).length, 3);
      expect(applyFilters(items, type: TypeFilter.income).length, 1);
    });

    test('filters by category', () {
      expect(applyFilters(items, category: 'Food').length, 2);
    });

    test('combines type and category', () {
      final result = applyFilters(
        items,
        type: TypeFilter.income,
        category: 'Food',
      );
      expect(result, isEmpty);
    });
  });

  group('categoryNamesFor', () {
    test('starts with All categories', () {
      expect(categoryNamesFor(TypeFilter.all).first, allCategories);
    });

    test('lists income categories only for income', () {
      final names = categoryNamesFor(TypeFilter.income);
      expect(names, contains('Allowance'));
      expect(names, isNot(contains('Food')));
    });

    test('does not repeat Other when showing every category', () {
      final names = categoryNamesFor(TypeFilter.all);
      expect(names.where((name) => name == 'Other').length, 1);
    });
  });

  group('expenseByCategory', () {
    test('adds up spending per category, biggest first', () {
      final totals = expenseByCategory(items);

      expect(totals.length, 2);
      expect(totals[0].category, 'Food');
      expect(totals[0].total, 4000);
      expect(totals[1].category, 'Transport');
      expect(totals[1].total, 800);
    });

    test('ignores income', () {
      final totals = expenseByCategory(items);
      expect(totals.any((t) => t.category == 'Allowance'), isFalse);
    });
  });

  group('validateTitle', () {
    test('rejects empty and blank titles', () {
      expect(validateTitle(null), isNotNull);
      expect(validateTitle(''), isNotNull);
      expect(validateTitle('   '), isNotNull);
    });

    test('rejects titles over 40 characters', () {
      expect(validateTitle('x' * 41), isNotNull);
    });

    test('accepts a normal title', () {
      expect(validateTitle('Jollof rice'), isNull);
    });
  });

  group('validateAmount', () {
    test('rejects empty input', () {
      expect(validateAmount(null), isNotNull);
      expect(validateAmount(''), isNotNull);
    });

    test('rejects text, zero and negatives', () {
      expect(validateAmount('abc'), isNotNull);
      expect(validateAmount('0'), isNotNull);
      expect(validateAmount('-5'), isNotNull);
    });

    test('rejects absurdly large amounts', () {
      expect(validateAmount('2000000000'), isNotNull);
    });

    test('accepts whole and decimal amounts', () {
      expect(validateAmount('3500'), isNull);
      expect(validateAmount('12.50'), isNull);
    });
  });
}
