import 'package:flutter/services.dart';
import 'package:material_ui/material_ui.dart';

import '../models/unit_category.dart';
import '../services/unit_converter.dart';
import '../theme/app_theme.dart';
import '../widgets/section_block.dart';

class ConverterTab extends StatefulWidget {
  const ConverterTab({super.key});

  @override
  State<ConverterTab> createState() => _ConverterTabState();
}

class _ConverterTabState extends State<ConverterTab>
    with AutomaticKeepAliveClientMixin {
  final TextEditingController _inputController =
      TextEditingController(text: '1');
  int _categoryIndex = 0;
  int _fromIndex = 0;
  int _toIndex = 1;

  // Keeps what you typed when you switch to the CGPA tab and back.
  @override
  bool get wantKeepAlive => true;

  @override
  void dispose() {
    _inputController.dispose();
    super.dispose();
  }

  void _selectCategory(int index) {
    setState(() {
      _categoryIndex = index;
      _fromIndex = 0;
      _toIndex = 1;
    });
  }

  void _swapUnits() {
    setState(() {
      final previousFrom = _fromIndex;
      _fromIndex = _toIndex;
      _toIndex = previousFrom;
    });
  }

  @override
  Widget build(BuildContext context) {
    super.build(context);
    final p = AppPalette.of(context);

    final category = unitCategories[_categoryIndex];
    final from = category.units[_fromIndex];
    final to = category.units[_toIndex];

    // null when the box is empty or holds something like "-" or ".".
    final input = double.tryParse(_inputController.text.trim());
    final resultText =
        input == null ? null : formatNumber(convert(input, from, to));

    return SingleChildScrollView(
      padding: const EdgeInsets.fromLTRB(16, 24, 16, 48),
      child: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 640),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              SectionBlock(
                title: 'Category',
                child: Wrap(
                  spacing: 10,
                  runSpacing: 10,
                  children: [
                    for (var i = 0; i < unitCategories.length; i++)
                      _CategoryButton(
                        category: unitCategories[i],
                        selected: i == _categoryIndex,
                        onTap: () => _selectCategory(i),
                      ),
                  ],
                ),
              ),
              const SizedBox(height: 36),
              SectionBlock(
                title: 'Convert',
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    _Panel(
                      label: 'From',
                      child: Row(
                        children: [
                          Expanded(
                            child: TextField(
                              controller: _inputController,
                              onChanged: (_) => setState(() {}),
                              cursorColor: p.accent,
                              keyboardType: const TextInputType.numberWithOptions(
                                decimal: true,
                                signed: true,
                              ),
                              inputFormatters: [
                                FilteringTextInputFormatter.allow(
                                  RegExp(r'^-?\d*\.?\d*'),
                                ),
                              ],
                              style: TextStyle(
                                fontFamily: AppText.display,
                                fontSize: 40,
                                fontWeight: FontWeight.w700,
                                color: p.ink,
                              ),
                              decoration: const InputDecoration(
                                border: InputBorder.none,
                                hintText: '0',
                                isDense: true,
                                contentPadding: EdgeInsets.zero,
                              ),
                            ),
                          ),
                          const SizedBox(width: 12),
                          _UnitDropdown(
                            units: category.units,
                            selectedIndex: _fromIndex,
                            onChanged: (index) =>
                                setState(() => _fromIndex = index),
                          ),
                        ],
                      ),
                    ),
                    Padding(
                      padding: const EdgeInsets.symmetric(vertical: 10),
                      child: Center(child: _SwapButton(onTap: _swapUnits)),
                    ),
                    _Panel(
                      label: 'To',
                      child: Row(
                        children: [
                          Expanded(
                            child: FittedBox(
                              fit: BoxFit.scaleDown,
                              alignment: Alignment.centerLeft,
                              child: Text(
                                resultText ?? '\u2014',
                                style: TextStyle(
                                  fontFamily: AppText.display,
                                  fontSize: 40,
                                  fontWeight: FontWeight.w700,
                                  color: resultText == null ? p.muted : p.ink,
                                ),
                              ),
                            ),
                          ),
                          const SizedBox(width: 12),
                          _UnitDropdown(
                            units: category.units,
                            selectedIndex: _toIndex,
                            onChanged: (index) =>
                                setState(() => _toIndex = index),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 14),
                    Text(
                      input == null
                          ? 'Enter a number to convert.'
                          : '1 ${from.symbol} = '
                              '${formatNumber(convert(1, from, to))} '
                              '${to.symbol}',
                      style: TextStyle(
                        fontFamily: AppText.mono,
                        fontSize: 13,
                        color: p.muted,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

/// A bordered box with a small label, used for the "From" and "To" rows.
class _Panel extends StatelessWidget {
  const _Panel({required this.label, required this.child});

  final String label;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    final p = AppPalette.of(context);

    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: p.surface,
        borderRadius: BorderRadius.circular(4),
        border: Border.all(color: p.ink, width: 1.5),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            label,
            style: TextStyle(
              fontFamily: AppText.mono,
              fontSize: 12,
              color: p.muted,
            ),
          ),
          const SizedBox(height: 6),
          child,
        ],
      ),
    );
  }
}

class _CategoryButton extends StatelessWidget {
  const _CategoryButton({
    required this.category,
    required this.selected,
    required this.onTap,
  });

  final UnitCategory category;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final p = AppPalette.of(context);
    final foreground = selected ? p.onAccent : p.ink;

    return Material(
      color: selected ? p.accent : p.surface,
      clipBehavior: Clip.antiAlias,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(4),
        side: BorderSide(color: p.ink, width: 1.5),
      ),
      child: InkWell(
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(category.icon, size: 18, color: foreground),
              const SizedBox(width: 8),
              Text(
                category.name,
                style: TextStyle(
                  fontFamily: AppText.mono,
                  fontSize: 14,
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

/// Shows the unit symbol when closed, and "Kilometre (km)" in the open list.
class _UnitDropdown extends StatelessWidget {
  const _UnitDropdown({
    required this.units,
    required this.selectedIndex,
    required this.onChanged,
  });

  final List<UnitDef> units;
  final int selectedIndex;
  final ValueChanged<int> onChanged;

  @override
  Widget build(BuildContext context) {
    final p = AppPalette.of(context);

    return Container(
      width: 112,
      padding: const EdgeInsets.symmetric(horizontal: 10),
      decoration: BoxDecoration(
        border: Border.all(color: p.ink, width: 1.5),
        borderRadius: BorderRadius.circular(3),
      ),
      child: DropdownButtonHideUnderline(
        child: DropdownButton<int>(
          value: selectedIndex,
          isExpanded: true,
          dropdownColor: p.surface,
          icon: Icon(Icons.expand_more, color: p.ink),
          style: TextStyle(fontFamily: AppText.mono, fontSize: 14, color: p.ink),
          selectedItemBuilder: (context) => [
            for (final unit in units)
              Align(
                alignment: Alignment.centerLeft,
                child: Text(
                  unit.symbol,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
              ),
          ],
          items: [
            for (var i = 0; i < units.length; i++)
              DropdownMenuItem<int>(
                value: i,
                child: Text('${units[i].name} (${units[i].symbol})'),
              ),
          ],
          onChanged: (value) {
            if (value != null) onChanged(value);
          },
        ),
      ),
    );
  }
}

class _SwapButton extends StatelessWidget {
  const _SwapButton({required this.onTap});

  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final p = AppPalette.of(context);

    return Material(
      color: p.surface,
      clipBehavior: Clip.antiAlias,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(4),
        side: BorderSide(color: p.ink, width: 1.5),
      ),
      child: InkWell(
        onTap: onTap,
        child: SizedBox(
          width: 44,
          height: 44,
          child: Icon(Icons.swap_vert, color: p.ink),
        ),
      ),
    );
  }
}
