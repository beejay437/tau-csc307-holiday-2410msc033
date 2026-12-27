import 'package:material_ui/material_ui.dart';

import 'transaction.dart';

class Category {
  const Category(this.name, this.icon);

  final String name;
  final IconData icon;
}

const List<Category> expenseCategories = [
  Category('Food', Icons.restaurant_outlined),
  Category('Transport', Icons.directions_bus_outlined),
  Category('Data & airtime', Icons.phone_android_outlined),
  Category('Rent', Icons.home_outlined),
  Category('Bills', Icons.receipt_long_outlined),
  Category('Shopping', Icons.shopping_bag_outlined),
  Category('Health', Icons.favorite_border),
  Category('Education', Icons.school_outlined),
  Category('Other', Icons.more_horiz),
];

const List<Category> incomeCategories = [
  Category('Allowance', Icons.account_balance_wallet_outlined),
  Category('Salary', Icons.work_outline),
  Category('Gift', Icons.card_giftcard),
  Category('Business', Icons.storefront_outlined),
  Category('Other', Icons.more_horiz),
];

/// The categories you can pick from for a given kind of transaction.
List<Category> categoriesFor(TransactionType type) {
  return type == TransactionType.income ? incomeCategories : expenseCategories;
}

/// Finds a category by name, falling back to "Other" (the last one).
Category categoryFor(TransactionType type, String name) {
  final list = categoriesFor(type);
  return list.firstWhere((c) => c.name == name, orElse: () => list.last);
}
