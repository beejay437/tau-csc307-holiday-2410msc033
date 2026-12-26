import 'package:material_ui/material_ui.dart';

import '../theme/app_theme.dart';

/// A heading with a heavy rule under it, like a section of a printed form.
class SectionBlock extends StatelessWidget {
  const SectionBlock({super.key, required this.title, required this.child});

  final String title;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    final p = AppPalette.of(context);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Text(
          title,
          style: TextStyle(
            fontFamily: AppText.display,
            fontSize: 30,
            fontWeight: FontWeight.w700,
            height: 1.1,
            color: p.ink,
          ),
        ),
        const SizedBox(height: 6),
        Container(height: 2, color: p.ink),
        const SizedBox(height: 16),
        child,
      ],
    );
  }
}
