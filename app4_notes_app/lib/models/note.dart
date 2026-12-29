/// A note or a task. A task is a note you can tick off.
class Note {
  const Note({
    required this.id,
    required this.title,
    this.body = '',
    this.isTask = false,
    this.isDone = false,
    this.isPinned = false,
    required this.updatedAt,
  });

  /// Reads a note back from the map that [toJson] produced. Missing fields
  /// fall back to safe defaults, but a note without an id is rejected.
  factory Note.fromJson(Map<String, dynamic> json) {
    return Note(
      id: json['id'] as String,
      title: json['title'] as String? ?? '',
      body: json['body'] as String? ?? '',
      isTask: json['isTask'] as bool? ?? false,
      isDone: json['isDone'] as bool? ?? false,
      isPinned: json['isPinned'] as bool? ?? false,
      updatedAt:
          DateTime.tryParse(json['updatedAt'] as String? ?? '') ?? DateTime.now(),
    );
  }

  final String id;
  final String title;
  final String body;
  final bool isTask;
  final bool isDone;
  final bool isPinned;
  final DateTime updatedAt;

  /// A copy with some fields changed. The id never changes.
  Note copyWith({
    String? title,
    String? body,
    bool? isTask,
    bool? isDone,
    bool? isPinned,
    DateTime? updatedAt,
  }) {
    return Note(
      id: id,
      title: title ?? this.title,
      body: body ?? this.body,
      isTask: isTask ?? this.isTask,
      isDone: isDone ?? this.isDone,
      isPinned: isPinned ?? this.isPinned,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'title': title,
      'body': body,
      'isTask': isTask,
      'isDone': isDone,
      'isPinned': isPinned,
      'updatedAt': updatedAt.toIso8601String(),
    };
  }
}
