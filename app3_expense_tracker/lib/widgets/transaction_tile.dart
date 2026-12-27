import 'package:material_ui/material_ui.dart';

import '../models/category.dart';
import '../models/transaction.dart';
import '../theme/app_theme.dart';
import '../utils/formatters.dart';

class TransactionTile extends StatelessWidget {
  const TransactionTile({
    super.key,
    required this.transaction,
    required this.today,
  });

  final Transaction transaction;
  final DateTime today;

  @override
  Widget build(BuildContext context) {
    final p = AppPalette.of(context);
    final category = categoryFor(transaction.type, transaction.category);
    final isIncome = transaction.isIncome;
    final sign = isIncome ? '+' : '\u2212';
    final date = describeDate(transaction.date, today);

    // The row has a solid background so the red "Delete" layer behind it only
    // shows while it is being swiped.
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 4),
      decoration: BoxDecoration(
        color: p.background,
        border: Border(bottom: BorderSide(color: p.border)),
      ),
      child: Row(
        children: [
          Container(
            width: 40,
            height: 40,
            alignment: Alignment.center,
            decoration: BoxDecoration(
              color: isIncome ? p.income : p.accent,
              borderRadius: BorderRadius.circular(3),
            ),
            child: Icon(category.icon, size: 22, color: p.onAccent),
          ),
          const SizedBox(width: 14),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  transaction.title,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.w600,
                    color: p.ink,
                  ),
                ),
                Text(
                  '${transaction.category} \u00B7 $date',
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
          Text(
        '$sign\u2009${formatNaira(transaction.amount)}',
            style: TextStyle(
              fontFamily: AppText.display,
              fontSize: 24,
              fontWeight: FontWeight.w700,
              color: p.ink,
            ),
          ),
        ],
      ),
    );
  }
}
