import 'package:material_ui/material_ui.dart';

import '../theme/app_theme.dart';

/// A two-option Light / Dark switch. [onChanged] receives true for dark mode.
/// The selected option is filled with the accent colour in both modes.
class ThemeToggle extends StatelessWidget {
  const ThemeToggle({super.key, required this.isDark, required this.onChanged});

  final bool isDark;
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
          mainAxisSize: MainAxisSize.min,
          children: [
            _Option(
              label: 'Light',
              icon: Icons.light_mode_outlined,
              selected: !isDark,
              onTap: () => onChanged(false),
              palette: p,
            ),
            _Option(
              label: 'Dark',
              icon: Icons.dark_mode_outlined,
              selected: isDark,
              onTap: () => onChanged(true),
              palette: p,
            ),
          ],
        ),
      ),
    );
  }
}

class _Option extends StatelessWidget {
  const _Option({
    required this.label,
    required this.icon,
    required this.selected,
    required this.onTap,
    required this.palette,
  });

  final String label;
  final IconData icon;
  final bool selected;
  final VoidCallback onTap;
  final AppPalette palette;

  @override
  Widget build(BuildContext context) {
    final p = palette;
    final foreground = selected ? p.onAccent : p.ink;

    return Material(
      color: selected ? p.accent : Colors.transparent,
      child: InkWell(
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(icon, size: 16, color: foreground),
              const SizedBox(width: 6),
              Text(
                label,
                style: TextStyle(
                  fontFamily: AppText.mono,
                  fontSize: 13,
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