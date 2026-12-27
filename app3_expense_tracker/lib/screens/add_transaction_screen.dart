import 'package:flutter/services.dart';
import 'package:material_ui/material_ui.dart';

import '../models/category.dart';
import '../models/transaction.dart';
import '../services/validators.dart';
import '../theme/app_theme.dart';
import '../utils/formatters.dart';
import '../widgets/section_block.dart';

DateTime _dateOnly(DateTime date) => DateTime(date.year, date.month, date.day);

/// Collects a new transaction. Pops with the finished [Transaction], or with
/// nothing if the person goes back without saving.
class AddTransactionScreen extends StatefulWidget {
  const AddTransactionScreen({super.key});

  @override
  State<AddTransactionScreen> createState() => _AddTransactionScreenState();
}

class _AddTransactionScreenState extends State<AddTransactionScreen> {
  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();
  final TextEditingController _titleController = TextEditingController();
  final TextEditingController _amountController = TextEditingController();

  TransactionType _type = TransactionType.expense;
  String _category = expenseCategories.first.name;
  DateTime _date = _dateOnly(DateTime.now());

  @override
  void dispose() {
    _titleController.dispose();
    _amountController.dispose();
    super.dispose();
  }

  void _setType(TransactionType type) {
    if (type == _type) return;
    setState(() {
      _type = type;
      // Income and expenses have different categories.
      _category = categoriesFor(type).first.name;
    });
  }

  Future<void> _pickDate() async {
    final picked = await showDatePicker(
      context: context,
      initialDate: _date,
      firstDate: DateTime(2020),
      lastDate: DateTime.now(),
    );
    if (picked == null || !mounted) return;
    setState(() => _date = _dateOnly(picked));
  }

  void _save() {
    // Runs both validators. If either fails, the error shows under the field.
    if (!(_formKey.currentState?.validate() ?? false)) return;

    final transaction = Transaction(
      id: DateTime.now().microsecondsSinceEpoch.toString(),
      title: _titleController.text.trim(),
      amount: double.parse(_amountController.text.trim()),
      type: _type,
      category: _category,
      date: _date,
    );
    Navigator.of(context).pop(transaction);
  }

  @override
  Widget build(BuildContext context) {
    final p = AppPalette.of(context);

    return Scaffold(
      appBar: AppBar(
        toolbarHeight: 68,
        title: Text(
          'Add transaction',
          style: TextStyle(
            fontFamily: AppText.display,
            fontSize: 30,
            fontWeight: FontWeight.w700,
            color: p.ink,
          ),
        ),
        bottom: PreferredSize(
          preferredSize: const Size.fromHeight(2),
          child: Container(height: 2, color: p.ink),
        ),
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.fromLTRB(16, 24, 16, 48),
          child: Center(
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 560),
              child: Form(
                key: _formKey,
                autovalidateMode: AutovalidateMode.onUserInteraction,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    SectionBlock(
                      title: 'Type',
                      child: _TypeToggle(selected: _type, onChanged: _setType),
                    ),
                    const SizedBox(height: 32),
                    SectionBlock(
                      title: 'Details',
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.stretch,
                        children: [
                          TextFormField(
                            controller: _titleController,
                            textInputAction: TextInputAction.next,
                            textCapitalization: TextCapitalization.sentences,
                            decoration: AppTheme.fieldDecoration(
                              context,
                              label: 'Title',
                              hint: 'e.g. Jollof rice',
                            ),
                            validator: validateTitle,
                          ),
                          const SizedBox(height: 16),
                          TextFormField(
                            controller: _amountController,
                            keyboardType: const TextInputType.numberWithOptions(
                              decimal: true,
                            ),
                            inputFormatters: [
                              // 1,500 pasted from elsewhere becomes 1500.
                              FilteringTextInputFormatter.deny(RegExp(r'[,\s]')),
                              // Digits, one dot and at most two decimals.
                              FilteringTextInputFormatter.allow(
                                RegExp(r'^\d*\.?\d{0,2}'),
                              ),
                            ],
                            decoration: AppTheme.fieldDecoration(
                              context,
                              label: 'Amount',
                              hint: '0.00',
                              prefixText: '$nairaSign ',
                            ),
                            validator: validateAmount,
                          ),
                          const SizedBox(height: 16),
                          _DateField(date: _date, onTap: _pickDate),
                        ],
                      ),
                    ),
                    const SizedBox(height: 32),
                    SectionBlock(
                      title: 'Category',
                      child: Wrap(
                        spacing: 10,
                        runSpacing: 10,
                        children: [
                          for (final category in categoriesFor(_type))
                            _CategoryChip(
                              category: category,
                              selected: category.name == _category,
                              onTap: () =>
                                  setState(() => _category = category.name),
                            ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 36),
                    FilledButton(
                      onPressed: _save,
                      style: FilledButton.styleFrom(
                        backgroundColor: p.accent,
                        foregroundColor: p.onAccent,
                        padding: const EdgeInsets.symmetric(vertical: 16),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(4),
                          side: BorderSide(color: p.ink, width: 1.5),
                        ),
                        textStyle: const TextStyle(
                          fontFamily: AppText.display,
                          fontSize: 22,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                      child: const Text('Save transaction'),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}

/// Expense or income. The selected side is orange for expenses and green for
/// income, so it is obvious at a glance which one you are adding.
class _TypeToggle extends StatelessWidget {
  const _TypeToggle({required this.selected, required this.onChanged});

  final TransactionType selected;
  final ValueChanged<TransactionType> onChanged;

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
            Expanded(
              child: _TypeOption(
                label: 'Expense',
                icon: Icons.north_east,
                selected: selected == TransactionType.expense,
                color: p.accent,
                onTap: () => onChanged(TransactionType.expense),
              ),
            ),
            Expanded(
              child: Container(
                decoration: BoxDecoration(
                  border: Border(left: BorderSide(color: p.ink, width: 1.5)),
                ),
                child: _TypeOption(
                  label: 'Income',
                  icon: Icons.south_west,
                  selected: selected == TransactionType.income,
                  color: p.income,
                  onTap: () => onChanged(TransactionType.income),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _TypeOption extends StatelessWidget {
  const _TypeOption({
    required this.label,
    required this.icon,
    required this.selected,
    required this.color,
    required this.onTap,
  });

  final String label;
  final IconData icon;
  final bool selected;
  final Color color;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final p = AppPalette.of(context);
    final foreground = selected ? p.onAccent : p.ink;

    return Material(
      color: selected ? color : Colors.transparent,
      child: InkWell(
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.symmetric(vertical: 14),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(icon, size: 18, color: foreground),
              const SizedBox(width: 8),
              Text(
                label,
                style: TextStyle(
                  fontFamily: AppText.mono,
                  fontSize: 15,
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

/// Looks like a text field, but tapping it opens the date picker.
class _DateField extends StatelessWidget {
  const _DateField({required this.date, required this.onTap});

  final DateTime date;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final p = AppPalette.of(context);

    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(4),
      child: InputDecorator(
        decoration: AppTheme.fieldDecoration(context, label: 'Date'),
        isEmpty: false,
        child: Row(
          children: [
            Expanded(
              child: Text(
                formatDate(date),
                style: TextStyle(fontSize: 16, color: p.ink),
              ),
            ),
            Icon(Icons.calendar_today_outlined, size: 20, color: p.ink),
          ],
        ),
      ),
    );
  }
}

class _CategoryChip extends StatelessWidget {
  const _CategoryChip({
    required this.category,
    required this.selected,
    required this.onTap,
  });

  final Category category;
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
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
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
