import 'package:material_ui/material_ui.dart';

import '../theme/app_theme.dart';

/// A heading with a heavy rule under it, like a section of a printed form.
/// [trailing] sits at the right end of the heading, e.g. a "Clear all" button.
class SectionBlock extends StatelessWidget {
  const SectionBlock({
    super.key,
    required this.title,
    required this.child,
    this.trailing,
  });

  final String title;
  final Widget child;
  final Widget? trailing;

  @override
  Widget build(BuildContext context) {
    final p = AppPalette.of(context);
    final action = trailing;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Row(
          crossAxisAlignment: CrossAxisAlignment.end,
          children: [
            Expanded(
              child: Text(
                title,
                style: TextStyle(
                  fontFamily: AppText.display,
                  fontSize: 30,
                  fontWeight: FontWeight.w700,
                  height: 1.1,
                  color: p.ink,
                ),
              ),
            ),
            if (action != null) action,
          ],
        ),
        const SizedBox(height: 6),
        Container(height: 2, color: p.ink),
        const SizedBox(height: 16),
        child,
      ],
    );
  }
}
