import 'package:material_ui/material_ui.dart';

import 'screens/home_screen.dart';
import 'services/note_store.dart';
import 'theme/app_theme.dart';

void main() => runApp(NotesApp(store: PrefsNoteStore()));

class NotesApp extends StatelessWidget {
  const NotesApp({super.key, required this.store});

  /// Where the notes are saved. The tests pass an in-memory store instead.
  final NoteStore store;

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Notes & Tasks',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.light,
      darkTheme: AppTheme.dark,
      themeMode: ThemeMode.system,
      home: HomeScreen(store: store),
    );
  }
}
