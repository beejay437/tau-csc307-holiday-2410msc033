import 'package:flutter_test/flutter_test.dart';

import 'package:app4_notes_app/models/note.dart';
import 'package:app4_notes_app/services/note_filter.dart';
import 'package:app4_notes_app/services/validators.dart';

void main() {
  final day = DateTime(2026, 12, 27);

  final notes = [
    Note(
      id: '1',
      title: 'Buy data bundle',
      body: 'Before Friday',
      isTask: true,
      updatedAt: day,
    ),
    Note(
      id: '2',
      title: 'Project ideas',
      body: 'Automate attendance',
      updatedAt: day.subtract(const Duration(days: 1)),
    ),
    Note(
      id: '3',
      title: 'Revise CGPA',
      body: 'Grade point times units',
      isTask: true,
      isDone: true,
      updatedAt: day.add(const Duration(days: 1)),
    ),
    Note(
      id: '4',
      title: 'Welcome',
      body: 'Saved on this device',
      isPinned: true,
      updatedAt: day.subtract(const Duration(days: 5)),
    ),
  ];

  List<String> ids(List<Note> list) => [for (final n in list) n.id];

  group('filterNotes ordering', () {
    test('pinned first, finished tasks last, newest first in between', () {
      expect(ids(filterNotes(notes)), ['4', '1', '2', '3']);
    });
  });

  group('filterNotes search', () {
    test('finds a word in the title, ignoring capital letters', () {
      expect(ids(filterNotes(notes, query: 'DATA')), ['1']);
    });

    test('finds a word in the body', () {
      expect(ids(filterNotes(notes, query: 'attendance')), ['2']);
    });

    test('ignores spaces around the search text', () {
      expect(ids(filterNotes(notes, query: '  data  ')), ['1']);
    });

    test('an empty search shows everything', () {
      expect(filterNotes(notes, query: '').length, 4);
    });

    test('no match gives an empty list', () {
      expect(filterNotes(notes, query: 'zebra'), isEmpty);
    });
  });

  group('filterNotes type filter', () {
    test('tasks only', () {
      expect(ids(filterNotes(notes, filter: NoteFilter.tasks)), ['1', '3']);
    });

    test('notes only', () {
      expect(ids(filterNotes(notes, filter: NoteFilter.notes)), ['4', '2']);
    });

    test('search and type filter work together', () {
      final result = filterNotes(
        notes,
        query: 'grade',
        filter: NoteFilter.notes,
      );
      expect(result, isEmpty);
    });
  });

  group('findMatches', () {
    test('finds the position of a match, ignoring capital letters', () {
      final matches = findMatches('Buy data bundle', 'DATA');

      expect(matches.length, 1);
      expect(matches.first.start, 4);
      expect(matches.first.end, 8);
    });

    test('finds every match without overlapping', () {
      final matches = findMatches('banana', 'an');

      expect(matches.map((m) => m.start), [1, 3]);
    });

    test('gives nothing for an empty search or no match', () {
      expect(findMatches('banana', ''), isEmpty);
      expect(findMatches('banana', 'xyz'), isEmpty);
    });
  });

  group('validators', () {
    test('the title is required and limited to 60 characters', () {
      expect(validateNoteTitle(null), isNotNull);
      expect(validateNoteTitle('   '), isNotNull);
      expect(validateNoteTitle('x' * 61), isNotNull);
      expect(validateNoteTitle('Read chapter 4'), isNull);
    });

    test('the body is optional and limited to 2000 characters', () {
      expect(validateNoteBody(null), isNull);
      expect(validateNoteBody(''), isNull);
      expect(validateNoteBody('x' * 2001), isNotNull);
    });
  });
}
