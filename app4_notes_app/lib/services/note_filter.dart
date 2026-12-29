import '../models/note.dart';

enum NoteFilter { all, notes, tasks }

/// Pinned first, then open items before finished tasks, then newest first.
int compareNotes(Note a, Note b) {
  if (a.isPinned != b.isPinned) return a.isPinned ? -1 : 1;
  if (a.isDone != b.isDone) return a.isDone ? 1 : -1;
  return b.updatedAt.compareTo(a.updatedAt);
}

/// The notes that match the search text and the type filter, in display
/// order. The search ignores capital letters and looks in the title and body.
List<Note> filterNotes(
  List<Note> notes, {
  String query = '',
  NoteFilter filter = NoteFilter.all,
}) {
  final needle = query.trim().toLowerCase();

  final result = notes.where((note) {
    final typeMatches = switch (filter) {
      NoteFilter.all => true,
      NoteFilter.notes => !note.isTask,
      NoteFilter.tasks => note.isTask,
    };
    final textMatches = needle.isEmpty ||
        note.title.toLowerCase().contains(needle) ||
        note.body.toLowerCase().contains(needle);
    return typeMatches && textMatches;
  }).toList();

  result.sort(compareNotes);
  return result;
}

/// A stretch of text, from [start] up to but not including [end].
class MatchRange {
  const MatchRange(this.start, this.end);

  final int start;
  final int end;
}

/// Where [query] appears in [text], ignoring capital letters. Used to
/// highlight the matching part of a note while the person types.
List<MatchRange> findMatches(String text, String query) {
  final needle = query.trim().toLowerCase();
  if (needle.isEmpty) return const [];

  final haystack = text.toLowerCase();
  // A few characters change length when lowercased. Skip highlighting then,
  // because the positions would no longer line up with the original text.
  if (haystack.length != text.length) return const [];

  final ranges = <MatchRange>[];
  var from = 0;
  while (true) {
    final index = haystack.indexOf(needle, from);
    if (index < 0) break;
    ranges.add(MatchRange(index, index + needle.length));
    from = index + needle.length;
  }
  return ranges;
}
