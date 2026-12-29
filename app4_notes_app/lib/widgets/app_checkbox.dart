import 'package:material_ui/material_ui.dart';

import '../theme/app_theme.dart';

/// A square tick box. Green with a tick when checked.
class AppCheckbox extends StatelessWidget {
  const AppCheckbox({
    super.key,
    required this.checked,
    required this.onToggle,
    this.label,
  });

  final bool checked;
  final VoidCallback onToggle;

  /// Read out by screen readers, e.g. "Mark Buy data bundle as done".
  final String? label;

  @override
  Widget build(BuildContext context) {
    final p = AppPalette.of(context);

    return Semantics(
      checked: checked,
      label: label,
      child: Material(
        color: checked ? p.success : Colors.transparent,
        clipBehavior: Clip.antiAlias,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(3),
          side: BorderSide(color: p.ink, width: 2),
        ),
        child: InkWell(
          onTap: onToggle,
          child: SizedBox(
            width: 28,
            height: 28,
            child: checked ? Icon(Icons.check, size: 20, color: p.onAccent) : null,
          ),
        ),
      ),
    );
  }
}
