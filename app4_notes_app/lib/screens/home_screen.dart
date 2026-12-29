import 'package:material_ui/material_ui.dart';

import '../data/sample_notes.dart';
import '../models/note.dart';
import '../services/note_filter.dart';
import '../services/note_store.dart';
import '../theme/app_theme.dart';
import '../widgets/app_snack_bar.dart';
import '../widgets/note_card.dart';
import '../widgets/note_filter_bar.dart';
import '../widgets/summary_band.dart';
import 'note_editor_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key, required this.store});

  final NoteStore store;

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  // The notes live here while the app runs. Every change is also written to
  // the store, so they come back the next time the app starts.
  final TextEditingController _searchController = TextEditingController();
  List<Note> _notes = [];
  bool _loading = true;
  String _query = '';
  NoteFilter _filter = NoteFilter.all;

  @override
  void initState() {
    super.initState();
    _load();
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  Future<void> _load() async {
    var loaded = <Note>[];
    var firstLaunch = false;
    var failed = false;

    try {
      final saved = await widget.store.load();
      if (saved == null) {
        // Nothing was ever saved, so this is the very first launch.
        loaded = sampleNotes(DateTime.now());
        firstLaunch = true;
      } else {
        loaded = saved;
      }
    } catch (_) {
      failed = true;
    }
    if (!mounted) return;

    setState(() {
      _notes = loaded;
      _loading = false;
    });

    if (failed) {
      showAppSnackBar(context, 'Could not load your saved notes.');
    } else if (firstLaunch) {
      await _persist();
    }
  }

  /// Writes the current notes to the store. Called after every change.
  Future<void> _persist() async {
    try {
      await widget.store.save(List<Note>.of(_notes));
    } catch (_) {
      if (!mounted) return;
      showAppSnackBar(context, 'Could not save your changes.');
    }
  }

  Future<void> _openEditor([Note? existing]) async {
    final result = await Navigator.of(context).push<EditorResult>(
      MaterialPageRoute<EditorResult>(
        builder: (_) => NoteEditorScreen(note: existing),
      ),
    );
    if (result == null || !mounted) return;

    final saved = result.note;
    if (saved != null) {
      setState(() {
        final index = _notes.indexWhere((n) => n.id == saved.id);
        if (index < 0) {
          _notes.add(saved); // create
        } else {
          _notes[index] = saved; // update
        }
      });
      await _persist();
      return;
    }

    final deletedId = result.deletedId;
    if (deletedId != null) {
      final index = _notes.indexWhere((n) => n.id == deletedId);
      if (index >= 0) await _deleteNote(_notes[index]);
    }
  }

  Future<void> _toggleDone(Note note) async {
    setState(() {
      final index = _notes.indexWhere((n) => n.id == note.id);
      if (index >= 0) {
        _notes[index] = _notes[index].copyWith(isDone: !_notes[index].isDone);
      }
    });
    await _persist();
  }

  Future<void> _deleteNote(Note note) async {
    // Remove first, so the swiped row is gone from the list straight away.
    setState(() => _notes.removeWhere((n) => n.id == note.id));

    showAppSnackBar(
      context,
      'Deleted "${note.title}"',
      actionLabel: 'Undo',
      onAction: () => _restoreNote(note),
    );
    await _persist();
  }

  Future<void> _restoreNote(Note note) async {
    if (!mounted) return;
    setState(() => _notes.add(note));
    await _persist();
  }

  @override
  Widget build(BuildContext context) {
    final p = AppPalette.of(context);

    return Scaffold(
      appBar: AppBar(
        toolbarHeight: 68,
        title: Text(
          'Notes & tasks',
          style: TextStyle(
            fontFamily: AppText.display,
            fontSize: 30,
            fontWeight: FontWeight.w700,
            color: p.ink,
          ),
        ),
        bottom: PreferredSize(
          preferredSize: const Size.fromHeight(2),
          child: Container(height: 2, color: p.ink),
        ),
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () => _openEditor(),
        backgroundColor: p.accent,
        foregroundColor: p.onAccent,
        elevation: 0,
        focusElevation: 0,
        hoverElevation: 0,
        highlightElevation: 0,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(4),
          side: BorderSide(color: p.ink, width: 1.5),
        ),
        icon: const Icon(Icons.add),
        label: const Text(
          'New',
          style: TextStyle(
            fontFamily: AppText.display,
            fontSize: 22,
            fontWeight: FontWeight.w700,
          ),
        ),
      ),
      body: SafeArea(
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 640),
            child: _loading
                ? Center(child: CircularProgressIndicator(color: p.accent))
                : _buildList(p),
          ),
        ),
      ),
    );
  }

  Widget _buildList(AppPalette p) {
    // Recomputed on every keystroke, so the list narrows as you type.
    final visible = filterNotes(_notes, query: _query, filter: _filter);
    final openTasks = _notes.where((n) => n.isTask && !n.isDone).length;
    final doneTasks = _notes.where((n) => n.isTask && n.isDone).length;
    final noteCount = _notes.where((n) => !n.isTask).length;
    final searching = _query.trim().isNotEmpty;

    return ListView(
      // Extra space at the bottom so the New button never covers a card.
      padding: const EdgeInsets.fromLTRB(16, 20, 16, 110),
      children: [
        SummaryBand(
          openTasks: openTasks,
          doneTasks: doneTasks,
          noteCount: noteCount,
        ),
        const SizedBox(height: 20),
        TextField(
          controller: _searchController,
          onChanged: (value) => setState(() => _query = value),
          style: TextStyle(fontSize: 16, color: p.ink),
          cursorColor: p.accent,
          decoration: AppTheme.fieldDecoration(
            context,
            label: 'Search',
            hint: 'Title or text',
            prefixIcon: Icon(Icons.search, color: p.muted),
            suffixIcon: _query.isEmpty
                ? null
                : IconButton(
                    tooltip: 'Clear search',
                    icon: Icon(Icons.close, color: p.ink),
                    onPressed: () {
                      _searchController.clear();
                      setState(() => _query = '');
                    },
                  ),
          ),
        ),
        const SizedBox(height: 14),
        NoteFilterBar(
          selected: _filter,
          onChanged: (filter) => setState(() => _filter = filter),
        ),
        const SizedBox(height: 16),
        if (searching) ...[
          Text(
            '${visible.length} of ${_notes.length} match',
            style: TextStyle(
              fontFamily: AppText.mono,
              fontSize: 12,
              color: p.muted,
            ),
          ),
          const SizedBox(height: 14),
        ],
        ..._buildCards(p, visible, searching),
      ],
    );
  }

  List<Widget> _buildCards(AppPalette p, List<Note> visible, bool searching) {
    if (visible.isEmpty) {
      final message = _notes.isEmpty
          ? 'No notes yet. Tap New to write one.'
          : (searching
              ? 'No results for "${_query.trim()}".'
              : 'Nothing here yet.');
      return [_EmptyState(message: message)];
    }

    final today = DateTime.now();
    // "Pinned" and "Others" labels, only when both groups are on screen.
    final showGroups = !searching &&
        visible.any((n) => n.isPinned) &&
        visible.any((n) => !n.isPinned);

    final widgets = <Widget>[];
    for (var i = 0; i < visible.length; i++) {
      final note = visible[i];

      if (showGroups && (i == 0 || visible[i - 1].isPinned != note.isPinned)) {
        widgets.add(_GroupLabel(note.isPinned ? 'Pinned' : 'Others'));
      }

      widgets.add(
        Padding(
          padding: const EdgeInsets.only(bottom: 12),
          child: Dismissible(
            // The key must be unique so Flutter removes the right card.
            key: ValueKey(note.id),
            direction: DismissDirection.endToStart,
            onDismissed: (_) => _deleteNote(note),
            background: Container(
              color: p.danger,
              alignment: Alignment.centerRight,
              padding: const EdgeInsets.only(right: 20),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(
                    'Delete',
                    style: TextStyle(
                      fontFamily: AppText.mono,
                      fontSize: 13,
                      fontWeight: FontWeight.w500,
                      color: p.onDanger,
                    ),
                  ),
                  const SizedBox(width: 8),
                  Icon(Icons.delete_outline, color: p.onDanger),
                ],
              ),
            ),
            child: NoteCard(
              note: note,
              query: _query,
              today: today,
              onTap: () => _openEditor(note),
              onToggleDone: () => _toggleDone(note),
            ),
          ),
        ),
      );
    }
    return widgets;
  }
}

class _GroupLabel extends StatelessWidget {
  const _GroupLabel(this.label);

  final String label;

  @override
  Widget build(BuildContext context) {
    final p = AppPalette.of(context);

    return Padding(
      padding: const EdgeInsets.only(top: 4, bottom: 10),
      child: Text(
        label,
        style: TextStyle(
          fontFamily: AppText.mono,
          fontSize: 12,
          fontWeight: FontWeight.w500,
          color: p.muted,
        ),
      ),
    );
  }
}

class _EmptyState extends StatelessWidget {
  const _EmptyState({required this.message});

  final String message;

  @override
  Widget build(BuildContext context) {
    final p = AppPalette.of(context);

    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 40),
      child: Column(
        children: [
          Icon(Icons.edit_note, size: 48, color: p.muted),
          const SizedBox(height: 12),
          Text(
            message,
            textAlign: TextAlign.center,
            style: TextStyle(fontSize: 16, color: p.muted),
          ),
        ],
      ),
    );
  }
}
