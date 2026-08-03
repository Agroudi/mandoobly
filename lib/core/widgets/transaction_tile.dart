import 'package:flutter/material.dart';

import '../../theme/forest_theme.dart';
import '../models/account_models.dart';

/// Single wallet ledger row.
class TransactionTile extends StatelessWidget {
  const TransactionTile({super.key, required this.transaction, this.onTap});

  final WalletTransaction transaction;
  final VoidCallback? onTap;

  ({IconData icon, Color color, bool credit}) get _display =>
      switch (transaction.kind) {
        TransactionKind.payment => (
            icon: Icons.arrow_outward_rounded,
            color: ForestColors.textSecondary,
            credit: false,
          ),
        TransactionKind.payout => (
            icon: Icons.account_balance_rounded,
            color: ForestColors.forestMid,
            credit: false,
          ),
        TransactionKind.refund => (
            icon: Icons.undo_rounded,
            color: ForestColors.verified,
            credit: true,
          ),
        TransactionKind.topUp => (
            icon: Icons.add_rounded,
            color: ForestColors.verified,
            credit: true,
          ),
      };

  @override
  Widget build(BuildContext context) {
    final text = Theme.of(context).textTheme;
    final display = _display;

    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(ForestRadii.banner),
      child: ConstrainedBox(
        constraints: const BoxConstraints(minHeight: ForestA11y.minTapTarget),
        child: Padding(
          padding: const EdgeInsets.symmetric(vertical: 10),
          child: Row(
            children: [
              Container(
                width: 40,
                height: 40,
                decoration: BoxDecoration(
                  color: display.color.withValues(alpha: 0.10),
                  borderRadius: BorderRadius.circular(ForestRadii.icon),
                ),
                child: Icon(display.icon, size: 18, color: display.color),
              ),
              const SizedBox(width: ForestSpacing.md),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text(
                      transaction.title,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: text.bodyLarge
                          ?.copyWith(fontWeight: FontWeight.w500),
                    ),
                    Text(
                      '${transaction.subtitle} · ${transaction.date}',
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: text.bodySmall,
                    ),
                  ],
                ),
              ),
              const SizedBox(width: ForestSpacing.sm),
              Column(
                crossAxisAlignment: CrossAxisAlignment.end,
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(
                    '${display.credit ? '+' : '−'}${transaction.amount}',
                    style: text.titleMedium?.copyWith(
                      color: display.credit
                          ? ForestColors.verified
                          : ForestColors.textPrimary,
                    ),
                  ),
                  if (!transaction.isSettled)
                    Text(
                      'Pending',
                      style: text.labelSmall?.copyWith(
                        color: ForestColors.gold,
                        letterSpacing: 0,
                      ),
                    ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
