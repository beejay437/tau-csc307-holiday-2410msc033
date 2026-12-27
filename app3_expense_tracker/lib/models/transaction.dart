enum TransactionType { income, expense }

class Transaction {
  const Transaction({
    required this.id,
    required this.title,
    required this.amount,
    required this.type,
    required this.category,
    required this.date,
  });

  /// Unique id. The swipe-to-delete list uses it to tell the rows apart.
  final String id;
  final String title;

  /// Always positive. [type] says whether it came in or went out.
  final double amount;
  final TransactionType type;
  final String category;
  final DateTime date;

  bool get isIncome => type == TransactionType.income;
}
