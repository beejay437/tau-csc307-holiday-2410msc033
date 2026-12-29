import 'package:material_ui/material_ui.dart';

import '../services/note_filter.dart';
import '../theme/app_theme.dart';

/// A three-way switch: All, Notes or Tasks.
class NoteFilterBar extends StatelessWidget {
  const NoteFilterBar({
    super.key,
    required this.selected,
    required this.onChanged,
  });

  final NoteFilter selected;
  final ValueChanged<NoteFilter> onChanged;

  String _labelFor(NoteFilter filter) {
    return switch (filter) {
      NoteFilter.all => 'All',
      NoteFilter.notes => 'Notes',
      NoteFilter.tasks => 'Tasks',
    };
  }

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
            for (final filter in NoteFilter.values)
              Expanded(
                child: _Segment(
                  label: _labelFor(filter),
                  selected: filter == selected,
                  showDivider: filter != NoteFilter.values.first,
                  onTap: () => onChanged(filter),
                ),
              ),
          ],
        ),
      ),
    );
  }
}

class _Segment extends StatelessWidget {
  const _Segment({
    required this.label,
    required this.selected,
    required this.showDivider,
    required this.onTap,
  });

  final String label;
  final bool selected;
  final bool showDivider;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final p = AppPalette.of(context);

    return Container(
      decoration: BoxDecoration(
        border: showDivider
            ? Border(left: BorderSide(color: p.ink, width: 1.5))
            : null,
      ),
      child: Material(
        color: selected ? p.accent : Colors.transparent,
        child: InkWell(
          onTap: onTap,
          child: Padding(
            padding: const EdgeInsets.symmetric(vertical: 12),
            child: Center(
              child: Text(
                label,
                style: TextStyle(
                  fontFamily: AppText.mono,
                  fontSize: 14,
                  fontWeight: FontWeight.w500,
                  color: selected ? p.onAccent : p.ink,
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
