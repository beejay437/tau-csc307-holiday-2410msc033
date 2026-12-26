import 'package:flutter_test/flutter_test.dart';

import 'package:app1_profile_card/main.dart';

void main() {
  testWidgets('profile screen shows the student name', (tester) async {
    await tester.pumpWidget(const ProfileApp());

    expect(find.text('Bolaji Akintunde Ayomide'), findsOneWidget);
  });
}
