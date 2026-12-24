import 'package:flutter/material.dart';

import '../models/transaction.dart';
import '../theme/blueprint_theme.dart';

class BalanceSummaryCard extends StatelessWidget {
  const BalanceSummaryCard({
    super.key,
    required this.totalIncome,
    required this.totalExpense,
  });

  final double totalIncome;
  final double totalExpense;

  @override
  Widget build(BuildContext context) {
    final p = context.blueprint;
    final balance = totalIncome - totalExpense;

    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: p.cobalt,
        borderRadius: BorderRadius.circular(16),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Remaining balance',
            style: TextStyle(
              color: p.onCobalt.withValues(alpha: 0.82),
              fontSize: 13,
              fontWeight: FontWeight.w500,
            ),
          ),
          const SizedBox(height: 4),
          FittedBox(
            fit: BoxFit.scaleDown,
            alignment: Alignment.centerLeft,
            child: Text(
              formatNaira(balance),
              key: const ValueKey('balance_amount_text'),
              style: BlueprintTheme.mono(
                color: p.onCobalt,
                size: 34,
                weight: FontWeight.w600,
              ),
            ),
          ),
          const SizedBox(height: 16),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
            decoration: BoxDecoration(
              color: Colors.black.withValues(alpha: 0.14),
              borderRadius: BorderRadius.circular(12),
            ),
            child: Row(
              children: [
                Expanded(
                  child: _SummaryStat(
                    icon: Icons.south_west_rounded,
                    label: 'Income',
                    amount: formatNaira(totalIncome),
                    textColor: p.onCobalt,
                  ),
                ),
                Container(
                  width: 1,
                  height: 30,
                  color: p.onCobalt.withValues(alpha: 0.25),
                ),
                const SizedBox(width: 14),
                Expanded(
                  child: _SummaryStat(
                    icon: Icons.north_east_rounded,
                    label: 'Expenses',
                    amount: formatNaira(totalExpense),
                    textColor: p.onCobalt,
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

class _SummaryStat extends StatelessWidget {
  const _SummaryStat({
    required this.icon,
    required this.label,
    required this.amount,
    required this.textColor,
  });

  final IconData icon;
  final String label;
  final String amount;
  final Color textColor;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Icon(icon, size: 17, color: textColor.withValues(alpha: 0.85)),
        const SizedBox(width: 8),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                label,
                style: TextStyle(
                  color: textColor.withValues(alpha: 0.78),
                  fontSize: 11.5,
                ),
              ),
              FittedBox(
                fit: BoxFit.scaleDown,
                alignment: Alignment.centerLeft,
                child: Text(
                  amount,
                  style: BlueprintTheme.mono(
                    color: textColor,
                    size: 14,
                    weight: FontWeight.w600,
                  ),
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}
