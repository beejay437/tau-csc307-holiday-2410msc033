import 'package:material_ui/material_ui.dart';

import '../theme/app_theme.dart';

/// The orange block at the top: how many tasks are open, how many notes there
/// are, and a bar showing how much of your task list is done.
class SummaryBand extends StatelessWidget {
  const SummaryBand({
    super.key,
    required this.openTasks,
    required this.doneTasks,
    required this.noteCount,
  });

  final int openTasks;
  final int doneTasks;
  final int noteCount;

  @override
  Widget build(BuildContext context) {
    final p = AppPalette.of(context);
    final totalTasks = openTasks + doneTasks;
    final progress = totalTasks == 0 ? 0.0 : doneTasks / totalTasks;

    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: p.accent,
        borderRadius: BorderRadius.circular(4),
        border: Border.all(color: p.ink, width: 1.5),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              Expanded(
                child: _Stat(
                  label: 'Open tasks',
                  value: '$openTasks',
                  fontSize: 64,
                  alignEnd: false,
                ),
              ),
              _Stat(
                label: 'Notes',
                value: '$noteCount',
                fontSize: 40,
                alignEnd: true,
              ),
            ],
          ),
          const SizedBox(height: 18),
          // The track, with the dark fill showing how much is done.
          Container(
            height: 12,
            decoration: BoxDecoration(
              border: Border.all(color: p.onAccent, width: 1.5),
            ),
            alignment: Alignment.centerLeft,
            child: FractionallySizedBox(
              widthFactor: progress,
              child: Container(color: p.onAccent),
            ),
          ),
          const SizedBox(height: 8),
          Text(
            totalTasks == 0
                ? 'No tasks yet'
                : '$doneTasks of $totalTasks tasks done',
            style: TextStyle(
              fontFamily: AppText.mono,
              fontSize: 12,
              color: p.onAccent,
            ),
          ),
        ],
      ),
    );
  }
}

class _Stat extends StatelessWidget {
  const _Stat({
    required this.label,
    required this.value,
    required this.fontSize,
    required this.alignEnd,
  });

  final String label;
  final String value;
  final double fontSize;
  final bool alignEnd;

  @override
  Widget build(BuildContext context) {
    final p = AppPalette.of(context);

    return Column(
      crossAxisAlignment:
          alignEnd ? CrossAxisAlignment.end : CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: TextStyle(
            fontFamily: AppText.mono,
            fontSize: 13,
            fontWeight: FontWeight.w500,
            color: p.onAccent,
          ),
        ),
        const SizedBox(height: 4),
        Text(
          value,
          style: TextStyle(
            fontFamily: AppText.display,
            fontSize: fontSize,
            fontWeight: FontWeight.w700,
            height: 1.0,
            color: p.onAccent,
          ),
        ),
      ],
    );
  }
}
