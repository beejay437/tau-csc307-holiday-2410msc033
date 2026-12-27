import 'package:material_ui/material_ui.dart';

import '../services/transaction_summary.dart';
import '../theme/app_theme.dart';

/// A three-way switch: All, Income or Expenses.
class TypeFilterBar extends StatelessWidget {
  const TypeFilterBar({
    super.key,
    required this.selected,
    required this.onChanged,
  });

  final TypeFilter selected;
  final ValueChanged<TypeFilter> onChanged;

  String _labelFor(TypeFilter filter) {
    return switch (filter) {
      TypeFilter.all => 'All',
      TypeFilter.income => 'Income',
      TypeFilter.expense => 'Expenses',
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
            for (final filter in TypeFilter.values)
              Expanded(
                child: _Segment(
                  label: _labelFor(filter),
                  selected: filter == selected,
                  showDivider: filter != TypeFilter.values.first,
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

/// Dropdown to narrow the list to one category.
class CategoryFilter extends StatelessWidget {
  const CategoryFilter({
    super.key,
    required this.options,
    required this.selected,
    required this.onChanged,
  });

  final List<String> options;
  final String selected;
  final ValueChanged<String> onChanged;

  @override
  Widget build(BuildContext context) {
    final p = AppPalette.of(context);

    return InputDecorator(
      decoration: AppTheme.fieldDecoration(context, label: 'Category'),
      isEmpty: false,
      child: DropdownButtonHideUnderline(
        child: DropdownButton<String>(
          value: selected,
          isDense: true,
          isExpanded: true,
          dropdownColor: p.surface,
          style: TextStyle(fontFamily: AppText.mono, fontSize: 15, color: p.ink),
          items: [
            for (final name in options)
              DropdownMenuItem<String>(value: name, child: Text(name)),
          ],
          onChanged: (value) {
            if (value != null) onChanged(value);
          },
        ),
      ),
    );
  }
}
