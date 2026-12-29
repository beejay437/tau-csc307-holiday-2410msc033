import 'dart:convert';

import '../models/note.dart';

/// Turns a list of notes into one piece of text that can be saved.
String encodeNotes(List<Note> notes) {
  return jsonEncode([for (final note in notes) note.toJson()]);
}

/// Turns saved text back into notes.
///
/// Returns null when nothing has been saved yet (the very first launch), an
/// empty list when the saved text is not a list at all, and skips any single
/// note that is damaged so one bad entry never hides all the others.
List<Note>? decodeNotes(String? raw) {
  if (raw == null) return null;

  final Object? decoded;
  try {
    decoded = jsonDecode(raw);
  } on FormatException {
    return [];
  }
  if (decoded is! List) return [];

  final notes = <Note>[];
  for (final item in decoded) {
    if (item is! Map<String, dynamic>) continue;
    try {
      notes.add(Note.fromJson(item));
    } on TypeError {
      // A note with a missing or wrong-typed id; skip it.
      continue;
    }
  }
  return notes;
}
