import 'package:material_ui/material_ui.dart';

import '../models/note.dart';
import '../theme/app_theme.dart';
import '../utils/formatters.dart';
import 'app_checkbox.dart';
import 'highlighted_text.dart';

/// One note or task in the list. Tasks get a tick box on the left, and any
/// text matching [query] is highlighted.
class NoteCard extends StatelessWidget {
  const NoteCard({
    super.key,
    required this.note,
    required this.query,
    required this.today,
    required this.onTap,
    required this.onToggleDone,
  });

  final Note note;
  final String query;
  final DateTime today;
  final VoidCallback onTap;
  final VoidCallback onToggleDone;

  @override
  Widget build(BuildContext context) {
    final p = AppPalette.of(context);
    final done = note.isTask && note.isDone;
    final kind = !note.isTask
        ? 'Note'
        : (done ? 'Task \u00B7 done' : 'Task \u00B7 open');

    final titleStyle = TextStyle(
      fontFamily: AppText.display,
      fontSize: 26,
      fontWeight: FontWeight.w700,
      height: 1.1,
      color: done ? p.muted : p.ink,
      decoration: done ? TextDecoration.lineThrough : null,
    );
    final bodyStyle = TextStyle(
      fontSize: 15,
      height: 1.4,
      color: done ? p.muted : p.ink,
    );

    return Material(
      color: p.surface,
      clipBehavior: Clip.antiAlias,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(4),
        side: BorderSide(color: p.ink, width: 1.5),
      ),
      child: InkWell(
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              if (note.isTask) ...[
                AppCheckbox(
                  checked: note.isDone,
                  onToggle: onToggleDone,
                  label: 'Mark ${note.title} as done',
                ),
                const SizedBox(width: 14),
              ],
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Expanded(
                          child: HighlightedText(
                            text: note.title,
                            query: query,
                            style: titleStyle,
                            maxLines: 2,
                          ),
                        ),
                        if (note.isPinned)
                          Padding(
                            padding: const EdgeInsets.only(left: 8, top: 4),
                            child: Icon(Icons.push_pin, size: 18, color: p.ink),
                          ),
                      ],
                    ),
                    if (note.body.isNotEmpty) ...[
                      const SizedBox(height: 6),
                      HighlightedText(
                        text: note.body,
                        query: query,
                        style: bodyStyle,
                        maxLines: 3,
                      ),
                    ],
                    const SizedBox(height: 10),
                    Row(
                      children: [
                        Icon(
                          note.isTask ? Icons.task_alt : Icons.notes,
                          size: 14,
                          color: p.muted,
                        ),
                        const SizedBox(width: 6),
                        Flexible(
                          child: Text(
                            '$kind \u00B7 ${describeDate(note.updatedAt, today)}',
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: TextStyle(
                              fontFamily: AppText.mono,
                              fontSize: 12,
                              color: p.muted,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
