import '../models/category.dart';
import '../models/transaction.dart';

/// The value of the category dropdown that means "do not filter by category".
const String allCategories = 'All categories';

enum TypeFilter { all, income, expense }

class CategoryTotal {
  const CategoryTotal(this.category, this.total);

  final String category;
  final double total;
}

double totalIncome(List<Transaction> items) {
  return items
      .where((t) => t.isIncome)
      .fold<double>(0, (sum, t) => sum + t.amount);
}

double totalExpense(List<Transaction> items) {
  return items
      .where((t) => !t.isIncome)
      .fold<double>(0, (sum, t) => sum + t.amount);
}

/// Money in minus money out. Negative when you have spent more than you got.
double balance(List<Transaction> items) {
  return totalIncome(items) - totalExpense(items);
}

/// The transactions that match the type filter and the category filter.
List<Transaction> applyFilters(
  List<Transaction> items, {
  TypeFilter type = TypeFilter.all,
  String category = allCategories,
}) {
  return items.where((t) {
    final typeMatches = switch (type) {
      TypeFilter.all => true,
      TypeFilter.income => t.isIncome,
      TypeFilter.expense => !t.isIncome,
    };
    final categoryMatches = category == allCategories || t.category == category;
    return typeMatches && categoryMatches;
  }).toList();
}

/// Options for the category dropdown, starting with "All categories".
List<String> categoryNamesFor(TypeFilter type) {
  final names = switch (type) {
    TypeFilter.income => incomeCategories.map((c) => c.name),
    TypeFilter.expense => expenseCategories.map((c) => c.name),
    TypeFilter.all =>
      [...incomeCategories, ...expenseCategories].map((c) => c.name),
  };
  // A set drops the duplicate "Other".
  return [allCategories, ...names.toSet()];
}

/// How much was spent in each category, biggest first. Income is ignored.
List<CategoryTotal> expenseByCategory(List<Transaction> items) {
  final totals = <String, double>{};
  for (final t in items) {
    if (t.isIncome) continue;
    totals[t.category] = (totals[t.category] ?? 0) + t.amount;
  }

  final result = [
    for (final entry in totals.entries) CategoryTotal(entry.key, entry.value),
  ];
  result.sort((a, b) => b.total.compareTo(a.total));
  return result;
}
