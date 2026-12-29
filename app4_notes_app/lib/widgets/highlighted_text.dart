import 'package:material_ui/material_ui.dart';

import '../services/note_filter.dart';
import '../theme/app_theme.dart';

/// Shows [text] with every match of [query] highlighted in orange.
class HighlightedText extends StatelessWidget {
  const HighlightedText({
    super.key,
    required this.text,
    required this.query,
    required this.style,
    this.maxLines,
  });

  final String text;
  final String query;
  final TextStyle style;
  final int? maxLines;

  @override
  Widget build(BuildContext context) {
    final p = AppPalette.of(context);
    final matches = findMatches(text, query);
    final overflow = maxLines == null ? TextOverflow.clip : TextOverflow.ellipsis;

    if (matches.isEmpty) {
      return Text(text, style: style, maxLines: maxLines, overflow: overflow);
    }

    final spans = <TextSpan>[];
    var position = 0;
    for (final match in matches) {
      if (match.start > position) {
        spans.add(TextSpan(text: text.substring(position, match.start)));
      }
      spans.add(
        TextSpan(
          text: text.substring(match.start, match.end),
          style: TextStyle(backgroundColor: p.accent, color: p.onAccent),
        ),
      );
      position = match.end;
    }
    if (position < text.length) {
      spans.add(TextSpan(text: text.substring(position)));
    }

    return Text.rich(
      TextSpan(style: style, children: spans),
      maxLines: maxLines,
      overflow: overflow,
    );
  }
}
