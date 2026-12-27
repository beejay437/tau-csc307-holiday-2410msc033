import 'package:flutter_test/flutter_test.dart';

import 'package:app2_unit_converter/main.dart';

void main() {
  testWidgets('shows the Convert and CGPA tabs', (tester) async {
    await tester.pumpWidget(const ConverterApp());

    expect(find.text('Convert'), findsWidgets);
    expect(find.text('CGPA'), findsOneWidget);
  });

  testWidgets('switches to the CGPA tab', (tester) async {
    await tester.pumpWidget(const ConverterApp());

    await tester.tap(find.text('CGPA'));
    await tester.pumpAndSettle();

    expect(find.text('Add course'), findsOneWidget);
  });
}
