import 'package:material_ui/material_ui.dart';

import '../models/transaction.dart';
import '../services/transaction_summary.dart';
import '../theme/app_theme.dart';
import '../widgets/category_breakdown.dart';
import '../widgets/filter_controls.dart';
import '../widgets/section_block.dart';
import '../widgets/summary_band.dart';
import '../widgets/transaction_tile.dart';
import 'add_transaction_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key, required this.initialTransactions});

  final List<Transaction> initialTransactions;

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  // All the app's data lives here, newest first. setState rebuilds the screen
  // whenever it changes.
  late final List<Transaction> _transactions;
  TypeFilter _typeFilter = TypeFilter.all;
  String _categoryFilter = allCategories;

  @override
  void initState() {
    super.initState();
    _transactions = List<Transaction>.of(widget.initialTransactions);
  }

  void _setTypeFilter(TypeFilter filter) {
    setState(() {
      _typeFilter = filter;
      // The old category may not exist for the new type, so start over.
      _categoryFilter = allCategories;
    });
  }

  Future<void> _openAddScreen() async {
    final created = await Navigator.of(context).push<Transaction>(
      MaterialPageRoute<Transaction>(
        builder: (_) => const AddTransactionScreen(),
      ),
    );
    if (created == null || !mounted) return;

    // Keep the list sorted by date, newest first.
    final index = _transactions.indexWhere((t) => !t.date.isAfter(created.date));
    setState(() {
      _transactions.insert(index < 0 ? _transactions.length : index, created);
    });
  }

  void _deleteTransaction(Transaction transaction) {
    final index = _transactions.indexWhere((t) => t.id == transaction.id);
    if (index < 0) return;

    setState(() => _transactions.removeAt(index));

    final p = AppPalette.of(context);
    final screenWidth = MediaQuery.sizeOf(context).width;

    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(
        SnackBar(
          behavior: SnackBarBehavior.floating,
          width: screenWidth > 480 ? 440 : screenWidth - 32,
          duration: const Duration(seconds: 5),
          backgroundColor: p.accent,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(4),
            side: BorderSide(color: p.ink, width: 1.5),
          ),
          content: Text(
            'Deleted "${transaction.title}"',
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: TextStyle(
              fontSize: 15,
              fontWeight: FontWeight.w500,
              color: p.onAccent,
            ),
          ),
          action: SnackBarAction(
            label: 'Undo',
            onPressed: () => _undoDelete(index, transaction),
          ),
        ),
      );
  }

  /// Puts a deleted transaction back where it was.
  void _undoDelete(int index, Transaction transaction) {
    if (!mounted) return;
    setState(() {
      final safeIndex = index > _transactions.length ? _transactions.length : index;
      _transactions.insert(safeIndex, transaction);
    });
  }

  @override
  Widget build(BuildContext context) {
    final p = AppPalette.of(context);
    final visible = applyFilters(
      _transactions,
      type: _typeFilter,
      category: _categoryFilter,
    );
    final breakdown = expenseByCategory(_transactions);

    return Scaffold(
      appBar: AppBar(
        toolbarHeight: 68,
        title: Text(
          'Budget tracker',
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
      floatingActionButton: FloatingActionButton.extended(
        onPressed: _openAddScreen,
        backgroundColor: p.accent,
        foregroundColor: p.onAccent,
        elevation: 0,
        focusElevation: 0,
        hoverElevation: 0,
        highlightElevation: 0,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(4),
          side: BorderSide(color: p.ink, width: 1.5),
        ),
        icon: const Icon(Icons.add),
        label: const Text(
          'Add',
          style: TextStyle(
            fontFamily: AppText.display,
            fontSize: 22,
            fontWeight: FontWeight.w700,
          ),
        ),
      ),
      body: SafeArea(
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 640),
            child: ListView(
              // Extra space at the bottom so the Add button never covers a row.
              padding: const EdgeInsets.fromLTRB(16, 20, 16, 110),
              children: [
                SummaryBand(
                  balance: balance(_transactions),
                  income: totalIncome(_transactions),
                  expense: totalExpense(_transactions),
                ),
                if (breakdown.isNotEmpty) ...[
                  const SizedBox(height: 36),
                  SectionBlock(
                    title: 'Where it went',
                    child: CategoryBreakdown(totals: breakdown),
                  ),
                ],
                const SizedBox(height: 36),
                SectionBlock(
                  title: 'Transactions (${visible.length})',
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      TypeFilterBar(
                        selected: _typeFilter,
                        onChanged: _setTypeFilter,
                      ),
                      const SizedBox(height: 14),
                      CategoryFilter(
                        options: categoryNamesFor(_typeFilter),
                        selected: _categoryFilter,
                        onChanged: (name) =>
                            setState(() => _categoryFilter = name),
                      ),
                      const SizedBox(height: 14),
                      Text(
                        'Swipe a row left to delete it.',
                        style: TextStyle(
                          fontFamily: AppText.mono,
                          fontSize: 12,
                          color: p.muted,
                        ),
                      ),
                      const SizedBox(height: 8),
                      ..._buildRows(p, visible),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  List<Widget> _buildRows(AppPalette p, List<Transaction> visible) {
    if (visible.isEmpty) {
      return [
        Padding(
          padding: const EdgeInsets.symmetric(vertical: 24),
          child: Text(
            _transactions.isEmpty
                ? 'No transactions yet. Tap Add to record one.'
                : 'Nothing matches these filters.',
            style: TextStyle(fontSize: 16, color: p.muted),
          ),
        ),
      ];
    }

    final today = DateTime.now();
    return [
      for (final transaction in visible)
        Dismissible(
          // The key must be unique so Flutter removes the right row.
          key: ValueKey(transaction.id),
          direction: DismissDirection.endToStart,
          onDismissed: (_) => _deleteTransaction(transaction),
          background: Container(
            color: p.danger,
            alignment: Alignment.centerRight,
            padding: const EdgeInsets.only(right: 20),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(
                  'Delete',
                  style: TextStyle(
                    fontFamily: AppText.mono,
                    fontSize: 13,
                    fontWeight: FontWeight.w500,
                    color: p.onDanger,
                  ),
                ),
                const SizedBox(width: 8),
                Icon(Icons.delete_outline, color: p.onDanger),
              ],
            ),
          ),
          child: TransactionTile(transaction: transaction, today: today),
        ),
    ];
  }
}
