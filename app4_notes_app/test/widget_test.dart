import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

import 'package:app4_notes_app/main.dart';
import 'package:app4_notes_app/services/note_store.dart';

void main() {
  testWidgets('shows the starter notes on the first launch', (tester) async {
    await tester.pumpWidget(NotesApp(store: MemoryNoteStore()));
    await tester.pumpAndSettle();

    expect(find.text('Welcome to your notes'), findsOneWidget);
    // The list builds its cards lazily, so scroll down until the next one
    // exists. The search box has a tiny scroller of its own, so name the list's.
    await tester.scrollUntilVisible(
      find.text('Buy data bundle'),
      200,
      scrollable: find.byType(Scrollable).first,
    );
    expect(find.text('Buy data bundle'), findsOneWidget);
  });

  testWidgets('search narrows the list as you type', (tester) async {
    await tester.pumpWidget(NotesApp(store: MemoryNoteStore()));
    await tester.pumpAndSettle();

    await tester.enterText(find.byType(TextField), 'data');
    await tester.pump();

    expect(find.text('Buy data bundle'), findsOneWidget);
    expect(find.text('Welcome to your notes'), findsNothing);
  });

  testWidgets('a saved note is still there after the app restarts', (
    tester,
  ) async {
    // An empty list (not null) means "already used", so no starter notes.
    final store = MemoryNoteStore(initial: const []);

    await tester.pumpWidget(NotesApp(store: store));
    await tester.pumpAndSettle();

    await tester.tap(find.text('New'));
    await tester.pumpAndSettle();

    await tester.enterText(find.byType(TextFormField).first, 'Buy rice');
    await tester.ensureVisible(find.text('Save'));
    await tester.tap(find.text('Save'));
    await tester.pumpAndSettle();

    expect(find.text('Buy rice'), findsOneWidget);

    // "Restart": throw the whole app away, then start a new one that reads
    // from the same store.
    await tester.pumpWidget(const SizedBox());
    await tester.pumpWidget(NotesApp(store: store));
    await tester.pumpAndSettle();

    expect(find.text('Buy rice'), findsOneWidget);
  });
}