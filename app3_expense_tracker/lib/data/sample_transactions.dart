import '../models/transaction.dart';

/// A few example transactions, newest first. Dates are relative to [today] so
/// the list always looks current. To start with an empty list, pass `[]` to
/// HomeScreen in main.dart instead.
List<Transaction> sampleTransactions(DateTime today) {
  DateTime daysAgo(int days) {
    return DateTime(today.year, today.month, today.day - days);
  }

  return [
    Transaction(
      id: 'sample-1',
      title: 'Jollof rice and chicken',
      amount: 3500,
      type: TransactionType.expense,
      category: 'Food',
      date: daysAgo(0),
    ),
    Transaction(
      id: 'sample-2',
      title: 'Bus fare to campus',
      amount: 800,
      type: TransactionType.expense,
      category: 'Transport',
      date: daysAgo(0),
    ),
    Transaction(
      id: 'sample-3',
      title: 'Monthly allowance',
      amount: 60000,
      type: TransactionType.income,
      category: 'Allowance',
      date: daysAgo(2),
    ),
    Transaction(
      id: 'sample-4',
      title: 'Data bundle',
      amount: 3000,
      type: TransactionType.expense,
      category: 'Data & airtime',
      date: daysAgo(3),
    ),
    Transaction(
      id: 'sample-5',
      title: 'Textbook photocopies',
      amount: 2500,
      type: TransactionType.expense,
      category: 'Education',
      date: daysAgo(5),
    ),
    Transaction(
      id: 'sample-6',
      title: 'Freelance logo design',
      amount: 15000,
      type: TransactionType.income,
      category: 'Business',
      date: daysAgo(6),
    ),
  ];
}
