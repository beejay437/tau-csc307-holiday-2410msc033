import '../models/note.dart';

/// A few example notes for the very first launch, so the screen is not empty.
/// They are saved like any other note and can be edited or deleted. To start
/// with nothing, return an empty list here instead.
List<Note> sampleNotes(DateTime today) {
  DateTime daysAgo(int days) {
    return DateTime(today.year, today.month, today.day - days, 9);
  }

  return [
    Note(
      id: 'sample-1',
      title: 'Welcome to your notes',
      body: 'Notes and tasks are saved on this device, so they are still here '
          'after you close the app.',
      isPinned: true,
      updatedAt: daysAgo(0),
    ),
    Note(
      id: 'sample-2',
      title: 'Buy data bundle',
      body: 'Before Friday so the weekend is covered.',
      isTask: true,
      updatedAt: daysAgo(1),
    ),
    Note(
      id: 'sample-3',
      title: 'Project ideas',
      body: 'Automate the weekly attendance sheet with a script. Learn how to '
          'keep the login secure.',
      updatedAt: daysAgo(2),
    ),
    Note(
      id: 'sample-4',
      title: 'Revise CGPA formula',
      body: 'Grade point times credit units, added up and divided by total '
          'units.',
      isTask: true,
      isDone: true,
      updatedAt: daysAgo(3),
    ),
  ];
}
