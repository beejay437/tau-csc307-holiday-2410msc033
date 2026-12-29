import 'package:shared_preferences/shared_preferences.dart';

import '../models/note.dart';
import 'note_codec.dart';

/// Where notes are kept between launches. The screens only talk to this
/// interface, so the storage can be swapped (for example in tests).
abstract class NoteStore {
  /// The saved notes, or null if nothing has ever been saved.
  Future<List<Note>?> load();

  /// Replaces everything that was saved with [notes].
  Future<void> save(List<Note> notes);
}

/// Saves the notes as one piece of text with the shared_preferences plugin.
/// On Android and iOS this is the app's private storage, and in a browser it
/// is localStorage, so the notes are still there after the app is closed.
class PrefsNoteStore implements NoteStore {
  PrefsNoteStore({SharedPreferencesAsync? preferences})
      : _preferences = preferences ?? SharedPreferencesAsync();

  static const String storageKey = 'notes_v1';

  final SharedPreferencesAsync _preferences;

  @override
  Future<List<Note>?> load() async {
    final raw = await _preferences.getString(storageKey);
    return decodeNotes(raw);
  }

  @override
  Future<void> save(List<Note> notes) {
    return _preferences.setString(storageKey, encodeNotes(notes));
  }
}

/// Keeps notes in memory only. Used by the tests to check that saved notes
/// come back when the app is started again.
class MemoryNoteStore implements NoteStore {
  MemoryNoteStore({List<Note>? initial})
      : _notes = initial == null ? null : List<Note>.of(initial);

  List<Note>? _notes;

  @override
  Future<List<Note>?> load() async {
    final saved = _notes;
    return saved == null ? null : List<Note>.of(saved);
  }

  @override
  Future<void> save(List<Note> notes) async {
    _notes = List<Note>.of(notes);
  }
}
