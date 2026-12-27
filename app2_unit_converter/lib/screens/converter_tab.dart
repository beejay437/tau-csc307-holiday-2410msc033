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
  // Second box for feet and pounds: the inches in "6 ft 1 in", the ounces in
  // "8 lb 4 oz".
  final TextEditingController _extraController = TextEditingController();
  int _categoryIndex = 0;
  int _fromIndex = 0;
  int _toIndex = 1;

  // Keeps what you typed when you switch to the CGPA tab and back.
  @override
  bool get wantKeepAlive => true;

  @override
  void dispose() {
    _inputController.dispose();
    _extraController.dispose();
    super.dispose();
  }

  void _selectCategory(int index) {
    setState(() {
      _categoryIndex = index;
      _fromIndex = 0;
      _toIndex = 1;
      _extraController.clear();
    });
  }

  void _swapUnits() {
    setState(() {
      final previousFrom = _fromIndex;
      _fromIndex = _toIndex;
      _toIndex = previousFrom;
      _extraController.clear();
    });
  }

  /// What was typed, as a value in the "from" unit. For feet and pounds the
  /// second box (inches, ounces) is added in. Null while the main box does not
  /// hold a number, e.g. when it is empty or holds only "-" or ".".
  double? _inputValue(UnitDef from) {
    final perUnit = from.subPerUnit;
    final mainText = _inputController.text.trim();
    final extraText = _extraController.text.trim();

    var mainValue = double.tryParse(mainText);
    // Allow filling in only the inches or ounces box.
    if (mainValue == null &&
        perUnit != null &&
        mainText.isEmpty &&
        extraText.isNotEmpty) {
      mainValue = 0;
    }
    if (mainValue == null) return null;
    if (perUnit == null) return mainValue;
    return combineCompound(mainValue, double.tryParse(extraText) ?? 0, perUnit);
  }

  @override
  Widget build(BuildContext context) {
    super.build(context);
    final p = AppPalette.of(context);

    final category = unitCategories[_categoryIndex];
    final from = category.units[_fromIndex];
    final to = category.units[_toIndex];

    final input = _inputValue(from);
    final converted = input == null ? null : convert(input, from, to);
    final resultText = converted == null ? null : formatNumber(converted);
    // "5 ft 11.64 in" style line, only for feet and pounds.
    final compoundText =
        converted == null ? null : formatCompound(converted, to);
    final hasExtra = from.subPerUnit != null && from.subSymbol != null;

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
                            child: _NumberField(
                              controller: _inputController,
                              fontSize: hasExtra ? 32 : 40,
                              onChanged: () => setState(() {}),
                            ),
                          ),
                          if (hasExtra) ...[
                            const SizedBox(width: 8),
                            SizedBox(
                              width: 84,
                              child: _NumberField(
                                controller: _extraController,
                                fontSize: 32,
                                suffix: from.subSymbol,
                                allowNegative: false,
                                onChanged: () => setState(() {}),
                              ),
                            ),
                          ],
                          const SizedBox(width: 12),
                          _UnitDropdown(
                            units: category.units,
                            selectedIndex: _fromIndex,
                            onChanged: (index) => setState(() {
                              _fromIndex = index;
                              _extraController.clear();
                            }),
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
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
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
                                      color: resultText == null
                                          ? p.muted
                                          : p.ink,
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
                          if (compoundText != null)
                            Padding(
                              padding: const EdgeInsets.only(top: 6),
                              child: Text(
                                '= $compoundText',
                                style: TextStyle(
                                  fontFamily: AppText.mono,
                                  fontSize: 14,
                                  fontWeight: FontWeight.w500,
                                  color: p.ink,
                                ),
                              ),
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
              const SizedBox(height: 36),
              SectionBlock(
                title: 'All units',
                trailing: Text(
                  'Tap to select',
                  style: TextStyle(
                    fontFamily: AppText.mono,
                    fontSize: 12,
                    color: p.muted,
                  ),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    for (var i = 0; i < category.units.length; i++)
                      _UnitRow(
                        unit: category.units[i],
                        valueText: input == null
                            ? '\u2014'
                            : formatNumber(convert(input, from, category.units[i])),
                        selected: i == _toIndex,
                        onTap: () => setState(() => _toIndex = i),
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

/// One row of the "All units" list: the typed value in one unit. The row for
/// the current "To" unit is highlighted, and tapping a row selects it.
class _UnitRow extends StatelessWidget {
  const _UnitRow({
    required this.unit,
    required this.valueText,
    required this.selected,
    required this.onTap,
  });

  final UnitDef unit;
  final String valueText;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final p = AppPalette.of(context);

    return InkWell(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 12),
        decoration: BoxDecoration(
          color: selected ? p.accentSoft : null,
          border: Border(bottom: BorderSide(color: p.border)),
        ),
        child: Row(
          children: [
            Expanded(
              flex: 3,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    unit.name,
                    style: TextStyle(
                      fontSize: 17,
                      fontWeight: FontWeight.w600,
                      color: p.ink,
                    ),
                  ),
                  Text(
                    unit.symbol,
                    style: TextStyle(
                      fontFamily: AppText.mono,
                      fontSize: 12,
                      color: p.muted,
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              flex: 2,
              child: FittedBox(
                fit: BoxFit.scaleDown,
                alignment: Alignment.centerRight,
                child: Text(
                  valueText,
                  style: TextStyle(
                    fontFamily: AppText.display,
                    fontSize: 26,
                    fontWeight: FontWeight.w700,
                    color: p.ink,
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

/// A number box without a border, used inside the From panel. [suffix] shows
/// a small unit label after the number, e.g. "in" next to the inches box.
class _NumberField extends StatelessWidget {
  const _NumberField({
    required this.controller,
    required this.onChanged,
    this.fontSize = 40,
    this.suffix,
    this.allowNegative = true,
  });

  final TextEditingController controller;
  final VoidCallback onChanged;
  final double fontSize;
  final String? suffix;
  final bool allowNegative;

  @override
  Widget build(BuildContext context) {
    final p = AppPalette.of(context);

    return TextField(
      controller: controller,
      onChanged: (_) => onChanged(),
      cursorColor: p.accent,
      keyboardType: TextInputType.numberWithOptions(
        decimal: true,
        signed: allowNegative,
      ),
      inputFormatters: [
        // Pasted numbers like 1,000 lose the comma instead of being cut short.
        FilteringTextInputFormatter.deny(RegExp(r'[,\s]')),
        FilteringTextInputFormatter.allow(
          RegExp(allowNegative ? r'^-?\d*\.?\d*' : r'^\d*\.?\d*'),
        ),
      ],
      style: TextStyle(
        fontFamily: AppText.display,
        fontSize: fontSize,
        fontWeight: FontWeight.w700,
        color: p.ink,
      ),
      decoration: InputDecoration(
        border: InputBorder.none,
        hintText: '0',
        suffixText: suffix,
        suffixStyle: TextStyle(
          fontFamily: AppText.mono,
          fontSize: 14,
          color: p.muted,
        ),
        isDense: true,
        contentPadding: EdgeInsets.zero,
      ),
    );
  }
}
