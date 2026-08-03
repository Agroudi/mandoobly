import 'package:flutter/material.dart';

import '../../theme/forest_theme.dart';
import 'forest_button.dart';
import 'mint_pill_badge.dart';

/// Wallet hero showing available balance and primary money actions.
class BalanceCard extends StatelessWidget {
  const BalanceCard({
    super.key,
    required this.balance,
    required this.currencyLabel,
    this.pendingAmount,
    this.onTopUp,
    this.onWithdraw,
  });

  final String balance;
  final String currencyLabel;
  final String? pendingAmount;
  final VoidCallback? onTopUp;
  final VoidCallback? onWithdraw;

  @override
  Widget build(BuildContext context) {
    final text = Theme.of(context).textTheme;

    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(ForestSpacing.xl),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(ForestRadii.sheet),
        boxShadow: ForestShadows.hero,
        gradient: const LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [
            ForestColors.primary,
            ForestColors.forestAccent,
            ForestColors.forestMid,
          ],
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisSize: MainAxisSize.min,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Flexible(
                child: Text(
                  'Available balance',
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: text.bodyMedium
                      ?.copyWith(color: Colors.white.withValues(alpha: 0.80)),
                ),
              ),
              const SizedBox(width: ForestSpacing.sm),
              MintPillBadge(
                label: currencyLabel,
                tone: MintPillTone.glass,
                dense: true,
              ),
            ],
          ),
          const SizedBox(height: ForestSpacing.sm),
          FittedBox(
            fit: BoxFit.scaleDown,
            alignment: Alignment.centerLeft,
            child: Text(
              balance,
              maxLines: 1,
              style: text.displayLarge?.copyWith(color: Colors.white),
            ),
          ),
          if (pendingAmount != null) ...[
            const SizedBox(height: ForestSpacing.xs),
            Row(
              children: [
                const Icon(Icons.schedule_rounded,
                    size: 13, color: ForestColors.mint),
                const SizedBox(width: ForestSpacing.xs),
                Flexible(
                  child: Text(
                    '$pendingAmount pending clearance',
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: text.bodySmall?.copyWith(color: ForestColors.mint),
                  ),
                ),
              ],
            ),
          ],
          const SizedBox(height: ForestSpacing.xl),
          Row(
            children: [
              Expanded(
                child: ForestButton(
                  label: 'Top up',
                  icon: Icons.add_rounded,
                  variant: ForestButtonVariant.mint,
                  size: ForestButtonSize.medium,
                  onPressed: onTopUp,
                ),
              ),
              const SizedBox(width: ForestSpacing.md),
              Expanded(
                child: ForestButton(
                  label: 'Withdraw',
                  icon: Icons.arrow_outward_rounded,
                  variant: ForestButtonVariant.secondary,
                  size: ForestButtonSize.medium,
                  onPressed: onWithdraw,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
