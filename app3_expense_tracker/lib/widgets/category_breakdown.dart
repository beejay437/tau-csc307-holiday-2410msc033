import 'package:material_ui/material_ui.dart';

import '../services/transaction_summary.dart';
import '../theme/app_theme.dart';
import '../utils/formatters.dart';

/// The top spending categories, each with a bar sized by its share of all
/// spending. [totals] must be sorted biggest first.
class CategoryBreakdown extends StatelessWidget {
  const CategoryBreakdown({super.key, required this.totals});

  final List<CategoryTotal> totals;

  @override
  Widget build(BuildContext context) {
    final sum = totals.fold<double>(0, (total, item) => total + item.total);
    final shown = totals.take(5).toList();

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        for (final item in shown)
          _BreakdownRow(
            category: item.category,
            total: item.total,
            share: sum == 0 ? 0 : item.total / sum,
          ),
      ],
    );
  }
}

class _BreakdownRow extends StatelessWidget {
  const _BreakdownRow({
    required this.category,
    required this.total,
    required this.share,
  });

  final String category;
  final double total;
  final double share; // 0 to 1

  @override
  Widget build(BuildContext context) {
    final p = AppPalette.of(context);

    return Padding(
      padding: const EdgeInsets.only(bottom: 14),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              Expanded(
                child: Text(
                  category,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w600,
                    color: p.ink,
                  ),
                ),
              ),
              const SizedBox(width: 12),
              Text(
                formatNaira(total),
                style: TextStyle(
                  fontFamily: AppText.display,
                  fontSize: 22,
                  fontWeight: FontWeight.w700,
                  color: p.ink,
                ),
              ),
              SizedBox(
                width: 48,
                child: Text(
                  '${(share * 100).round()}%',
                  textAlign: TextAlign.end,
                  style: TextStyle(
                    fontFamily: AppText.mono,
                    fontSize: 12,
                    color: p.muted,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 6),
          // The grey track, with the orange bar filling part of it.
          Container(
            height: 10,
            color: p.border,
            alignment: Alignment.centerLeft,
            child: FractionallySizedBox(
              widthFactor: share,
              child: Container(color: p.accent),
            ),
          ),
        ],
      ),
    );
  }
}
