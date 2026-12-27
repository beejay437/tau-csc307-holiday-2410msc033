import 'package:material_ui/material_ui.dart';

import '../theme/app_theme.dart';
import '../utils/formatters.dart';

/// The big orange block at the top: balance, money in and money out.
class SummaryBand extends StatelessWidget {
  const SummaryBand({
    super.key,
    required this.balance,
    required this.income,
    required this.expense,
  });

  final double balance;
  final double income;
  final double expense;

  @override
  Widget build(BuildContext context) {
    final p = AppPalette.of(context);

    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: p.accent,
        borderRadius: BorderRadius.circular(4),
        border: Border.all(color: p.ink, width: 1.5),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Text(
            'Balance',
            style: TextStyle(
              fontFamily: AppText.mono,
              fontSize: 13,
              fontWeight: FontWeight.w500,
              color: p.onAccent,
            ),
          ),
          const SizedBox(height: 4),
          FittedBox(
            fit: BoxFit.scaleDown,
            alignment: Alignment.centerLeft,
            child: Text(
              formatNaira(balance),
              style: TextStyle(
                fontFamily: AppText.display,
                fontSize: 64,
                fontWeight: FontWeight.w700,
                height: 1.0,
                color: p.onAccent,
              ),
            ),
          ),
          const SizedBox(height: 20),
          Row(
            children: [
              Expanded(
                child: _FlowBox(
                  label: 'Income',
                  amount: income,
                  icon: Icons.south_west,
                  iconColor: p.income,
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: _FlowBox(
                  label: 'Expenses',
                  amount: expense,
                  icon: Icons.north_east,
                  iconColor: p.accent,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _FlowBox extends StatelessWidget {
  const _FlowBox({
    required this.label,
    required this.amount,
    required this.icon,
    required this.iconColor,
  });

  final String label;
  final double amount;
  final IconData icon;
  final Color iconColor;

  @override
  Widget build(BuildContext context) {
    final p = AppPalette.of(context);

    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: p.surface,
        borderRadius: BorderRadius.circular(3),
        border: Border.all(color: p.ink, width: 1.5),
      ),
      child: Row(
        children: [
          Container(
            width: 36,
            height: 36,
            alignment: Alignment.center,
            decoration: BoxDecoration(
              color: iconColor,
              borderRadius: BorderRadius.circular(3),
            ),
            child: Icon(icon, size: 20, color: p.onAccent),
          ),
          const SizedBox(width: 10),
          Expanded(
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
                FittedBox(
                  fit: BoxFit.scaleDown,
                  alignment: Alignment.centerLeft,
                  child: Text(
                    formatNaira(amount),
                    style: TextStyle(
                      fontFamily: AppText.display,
                      fontSize: 26,
                      fontWeight: FontWeight.w700,
                      color: p.ink,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
