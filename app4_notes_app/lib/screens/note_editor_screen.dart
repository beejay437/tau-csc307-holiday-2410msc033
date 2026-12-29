import 'package:material_ui/material_ui.dart';

import '../models/note.dart';
import '../services/validators.dart';
import '../theme/app_theme.dart';
import '../utils/formatters.dart';
import '../widgets/app_checkbox.dart';
import '../widgets/section_block.dart';

/// What the editor hands back to the list: either a saved note or the id of a
/// note the person chose to delete. Going back without saving returns nothing.
class EditorResult {
  const EditorResult.saved(Note saved) : note = saved, deletedId = null;
  const EditorResult.deleted(String id) : note = null, deletedId = id;

  final Note? note;
  final String? deletedId;
}

/// Creates a new note, or edits [note] when one is passed in.
class NoteEditorScreen extends StatefulWidget {
  const NoteEditorScreen({super.key, this.note});

  final Note? note;

  @override
  State<NoteEditorScreen> createState() => _NoteEditorScreenState();
}

class _NoteEditorScreenState extends State<NoteEditorScreen> {
  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();
  late final TextEditingController _titleController;
  late final TextEditingController _bodyController;
  late bool _isTask;
  late bool _isDone;
  late bool _isPinned;

  @override
  void initState() {
    super.initState();
    final note = widget.note;
    _titleController = TextEditingController(text: note?.title ?? '');
    _bodyController = TextEditingController(text: note?.body ?? '');
    _isTask = note?.isTask ?? false;
    _isDone = note?.isDone ?? false;
    _isPinned = note?.isPinned ?? false;
  }

  @override
  void dispose() {
    _titleController.dispose();
    _bodyController.dispose();
    super.dispose();
  }

  void _save() {
    // Runs the validators. If one fails, the error shows under the field.
    if (!(_formKey.currentState?.validate() ?? false)) return;

    final existing = widget.note;
    final note = Note(
      id: existing?.id ?? DateTime.now().microsecondsSinceEpoch.toString(),
      title: _titleController.text.trim(),
      body: _bodyController.text.trim(),
      isTask: _isTask,
      // Only tasks can be done. Turning a task into a note clears it.
      isDone: _isTask && _isDone,
      isPinned: _isPinned,
      updatedAt: DateTime.now(),
    );
    Navigator.of(context).pop(EditorResult.saved(note));
  }

  Future<void> _confirmDelete() async {
    final existing = widget.note;
    if (existing == null) return;

    final confirmed = await showDialog<bool>(
      context: context,
      builder: (_) => _DeleteDialog(title: existing.title),
    );
    if (confirmed != true || !mounted) return;
    Navigator.of(context).pop(EditorResult.deleted(existing.id));
  }

  @override
  Widget build(BuildContext context) {
    final p = AppPalette.of(context);
    final existing = widget.note;

    return Scaffold(
      appBar: AppBar(
        toolbarHeight: 68,
        title: Text(
          existing == null ? 'New note' : 'Edit note',
          style: TextStyle(
            fontFamily: AppText.display,
            fontSize: 30,
            fontWeight: FontWeight.w700,
            color: p.ink,
          ),
        ),
        actions: [
          if (existing != null)
            IconButton(
              onPressed: _confirmDelete,
              tooltip: 'Delete',
              icon: Icon(Icons.delete_outline, color: p.ink),
            ),
          const SizedBox(width: 8),
        ],
        bottom: PreferredSize(
          preferredSize: const Size.fromHeight(2),
          child: Container(height: 2, color: p.ink),
        ),
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.fromLTRB(16, 24, 16, 48),
          child: Center(
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 560),
              child: Form(
                key: _formKey,
                autovalidateMode: AutovalidateMode.onUserInteraction,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    SectionBlock(
                      title: 'Type',
                      child: _KindToggle(
                        isTask: _isTask,
                        onChanged: (value) => setState(() => _isTask = value),
                      ),
                    ),
                    const SizedBox(height: 32),
                    SectionBlock(
                      title: 'Content',
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.stretch,
                        children: [
                          if (existing != null)
                            Padding(
                              padding: const EdgeInsets.only(bottom: 14),
                              child: Text(
                                'Last edited ${formatDate(existing.updatedAt)}',
                                style: TextStyle(
                                  fontFamily: AppText.mono,
                                  fontSize: 12,
                                  color: p.muted,
                                ),
                              ),
                            ),
                          TextFormField(
                            controller: _titleController,
                            textInputAction: TextInputAction.next,
                            textCapitalization: TextCapitalization.sentences,
                            decoration: AppTheme.fieldDecoration(
                              context,
                              label: 'Title',
                              hint: 'e.g. Read chapter 4',
                            ),
                            validator: validateNoteTitle,
                          ),
                          const SizedBox(height: 16),
                          TextFormField(
                            controller: _bodyController,
                            keyboardType: TextInputType.multiline,
                            textCapitalization: TextCapitalization.sentences,
                            minLines: 6,
                            maxLines: 12,
                            decoration: AppTheme.fieldDecoration(
                              context,
                              label: 'Details',
                              hint: 'Write anything you want to remember',
                              multiline: true,
                            ),
                            validator: validateNoteBody,
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 32),
                    SectionBlock(
                      title: 'Options',
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.stretch,
                        children: [
                          _OptionRow(
                            label: 'Pin to the top',
                            value: _isPinned,
                            onChanged: (value) =>
                                setState(() => _isPinned = value),
                          ),
                          if (_isTask)
                            _OptionRow(
                              label: 'Mark as done',
                              value: _isDone,
                              onChanged: (value) =>
                                  setState(() => _isDone = value),
                            ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 36),
                    FilledButton(
                      onPressed: _save,
                      style: FilledButton.styleFrom(
                        backgroundColor: p.accent,
                        foregroundColor: p.onAccent,
                        padding: const EdgeInsets.symmetric(vertical: 16),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(4),
                          side: BorderSide(color: p.ink, width: 1.5),
                        ),
                        textStyle: const TextStyle(
                          fontFamily: AppText.display,
                          fontSize: 22,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                      child: const Text('Save'),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}

/// Note or Task.
class _KindToggle extends StatelessWidget {
  const _KindToggle({required this.isTask, required this.onChanged});

  final bool isTask;
  final ValueChanged<bool> onChanged;

  @override
  Widget build(BuildContext context) {
    final p = AppPalette.of(context);

    return Container(
      decoration: BoxDecoration(
        border: Border.all(color: p.ink, width: 1.5),
        borderRadius: BorderRadius.circular(4),
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(2.5),
        child: Row(
          children: [
            Expanded(
              child: _KindOption(
                label: 'Note',
                icon: Icons.notes,
                selected: !isTask,
                onTap: () => onChanged(false),
              ),
            ),
            Expanded(
              child: Container(
                decoration: BoxDecoration(
                  border: Border(left: BorderSide(color: p.ink, width: 1.5)),
                ),
                child: _KindOption(
                  label: 'Task',
                  icon: Icons.check_box_outlined,
                  selected: isTask,
                  onTap: () => onChanged(true),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _KindOption extends StatelessWidget {
  const _KindOption({
    required this.label,
    required this.icon,
    required this.selected,
    required this.onTap,
  });

  final String label;
  final IconData icon;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final p = AppPalette.of(context);
    final foreground = selected ? p.onAccent : p.ink;

    return Material(
      color: selected ? p.accent : Colors.transparent,
      child: InkWell(
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.symmetric(vertical: 14),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(icon, size: 18, color: foreground),
              const SizedBox(width: 8),
              Text(
                label,
                style: TextStyle(
                  fontFamily: AppText.mono,
                  fontSize: 15,
                  fontWeight: FontWeight.w500,
                  color: foreground,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

/// A label with a tick box on the right. The whole row can be tapped.
class _OptionRow extends StatelessWidget {
  const _OptionRow({
    required this.label,
    required this.value,
    required this.onChanged,
  });

  final String label;
  final bool value;
  final ValueChanged<bool> onChanged;

  @override
  Widget build(BuildContext context) {
    final p = AppPalette.of(context);

    return InkWell(
      onTap: () => onChanged(!value),
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 14, horizontal: 4),
        decoration: BoxDecoration(
          border: Border(bottom: BorderSide(color: p.border)),
        ),
        child: Row(
          children: [
            Expanded(
              child: Text(label, style: TextStyle(fontSize: 17, color: p.ink)),
            ),
            AppCheckbox(
              checked: value,
              onToggle: () => onChanged(!value),
              label: label,
            ),
          ],
        ),
      ),
    );
  }
}

class _DeleteDialog extends StatelessWidget {
  const _DeleteDialog({required this.title});

  final String title;

  @override
  Widget build(BuildContext context) {
    final p = AppPalette.of(context);

    return AlertDialog(
      backgroundColor: p.surface,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(4),
        side: BorderSide(color: p.ink, width: 1.5),
      ),
      title: Text(
        'Delete this note?',
        style: TextStyle(
          fontFamily: AppText.display,
          fontSize: 28,
          fontWeight: FontWeight.w700,
          color: p.ink,
        ),
      ),
      content: Text(
        '"$title" will be removed. You can undo it right after.',
        style: TextStyle(fontSize: 16, color: p.ink),
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.of(context).pop(false),
          style: TextButton.styleFrom(foregroundColor: p.ink),
          child: const Text('Cancel'),
        ),
        FilledButton(
          onPressed: () => Navigator.of(context).pop(true),
          style: FilledButton.styleFrom(
            backgroundColor: p.danger,
            foregroundColor: p.onDanger,
          ),
          child: const Text('Delete'),
        ),
      ],
    );
  }
}
