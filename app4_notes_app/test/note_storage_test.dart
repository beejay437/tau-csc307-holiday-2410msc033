import 'package:flutter_test/flutter_test.dart';

import 'package:app4_notes_app/models/note.dart';
import 'package:app4_notes_app/services/note_codec.dart';
import 'package:app4_notes_app/services/note_store.dart';

void main() {
  final note = Note(
    id: '1',
    title: 'Buy rice',
    body: 'Two bags',
    isTask: true,
    isDone: false,
    isPinned: true,
    updatedAt: DateTime(2026, 12, 27, 10, 30),
  );

  group('Note', () {
    test('copyWith changes only the fields you pass', () {
      final changed = note.copyWith(title: 'Buy beans', isDone: true);

      expect(changed.id, '1');
      expect(changed.title, 'Buy beans');
      expect(changed.isDone, isTrue);
      expect(changed.body, 'Two bags');
      expect(changed.isPinned, isTrue);
      expect(changed.updatedAt, note.updatedAt);
    });

    test('toJson and fromJson give back the same note', () {
      final copy = Note.fromJson(note.toJson());

      expect(copy.id, note.id);
      expect(copy.title, note.title);
      expect(copy.body, note.body);
      expect(copy.isTask, note.isTask);
      expect(copy.isDone, note.isDone);
      expect(copy.isPinned, note.isPinned);
      expect(copy.updatedAt.isAtSameMomentAs(note.updatedAt), isTrue);
    });

    test('fromJson fills in defaults for missing fields', () {
      final copy = Note.fromJson({'id': '7'});

      expect(copy.title, '');
      expect(copy.body, '');
      expect(copy.isTask, isFalse);
      expect(copy.isDone, isFalse);
      expect(copy.isPinned, isFalse);
    });
  });

  group('encodeNotes and decodeNotes', () {
    test('saved notes come back unchanged', () {
      final decoded = decodeNotes(encodeNotes([note]));

      expect(decoded, isNotNull);
      expect(decoded!.length, 1);
      expect(decoded.first.title, 'Buy rice');
      expect(decoded.first.isTask, isTrue);
      expect(decoded.first.isPinned, isTrue);
    });

    test('an empty list is saved and loaded as an empty list', () {
      expect(decodeNotes(encodeNotes([])), isEmpty);
    });

    test('nothing saved yet gives null, not an empty list', () {
      expect(decodeNotes(null), isNull);
    });

    test('damaged text gives an empty list instead of crashing', () {
      expect(decodeNotes('{not json'), isEmpty);
      expect(decodeNotes(''), isEmpty);
    });

    test('text that is not a list gives an empty list', () {
      expect(decodeNotes('{"a": 1}'), isEmpty);
    });

    test('one damaged note does not hide the good ones', () {
      final decoded = decodeNotes(
        '[{"id":"1","title":"Good"}, {"title":"no id"}, 5]',
      );

      expect(decoded!.length, 1);
      expect(decoded.first.title, 'Good');
    });
  });

  group('MemoryNoteStore', () {
    test('starts with nothing saved when no initial notes are given', () async {
      expect(await MemoryNoteStore().load(), isNull);
    });

    test('returns what was saved, like the app does after a restart', () async {
      final store = MemoryNoteStore();
      await store.save([note]);

      final loaded = await store.load();
      expect(loaded!.length, 1);
      expect(loaded.first.title, 'Buy rice');
    });

    test('saving replaces the earlier notes', () async {
      final store = MemoryNoteStore(initial: [note]);
      await store.save([]);

      expect(await store.load(), isEmpty);
    });
  });
}
