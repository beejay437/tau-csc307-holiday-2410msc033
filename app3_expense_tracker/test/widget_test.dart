import 'package:flutter_test/flutter_test.dart';

import 'package:app3_expense_tracker/main.dart';

void main() {
  testWidgets('shows the balance and the sample transactions', (tester) async {
    await tester.pumpWidget(const ExpenseApp());

    expect(find.text('Balance'), findsOneWidget);
    expect(find.text('Transactions (6)'), findsOneWidget);
  });

  testWidgets('opens the Add transaction screen', (tester) async {
    await tester.pumpWidget(const ExpenseApp());

    await tester.tap(find.text('Add'));
    await tester.pumpAndSettle();

    expect(find.text('Save transaction'), findsOneWidget);
  });
}
