import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../../../core/data/mock_data.dart';
import '../../../../core/widgets/widgets.dart';
import '../../../../routing/app_routes.dart';
import '../../../../theme/forest_theme.dart';

class WalletScreen extends StatelessWidget {
  const WalletScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final recent = MockData.transactions.take(4).toList();

    return AppScaffold(
      title: 'Wallet',
      padded: false,
      body: ListView(
        padding: const EdgeInsets.fromLTRB(
          ForestSpacing.gutter,
          0,
          ForestSpacing.gutter,
          ForestSpacing.section,
        ),
        children: [
          BalanceCard(
            balance: r'$4,812.40',
            currencyLabel: 'USD',
            pendingAmount: r'$212.50',
            onTopUp: () => context.push(AppRoutes.paymentMethods),
            onWithdraw: () => context.push(AppRoutes.withdraw),
          ),
          const SizedBox(height: ForestSpacing.section),
          Row(
            children: [
              const Expanded(
                child: StatCard(
                  label: 'Spent this month',
                  value: r'$1,438',
                  icon: Icons.shopping_bag_outlined,
                ),
              ),
              const SizedBox(width: ForestSpacing.md),
              const Expanded(
                child: StatCard(
                  label: 'Earned this month',
                  value: r'$6,240',
                  icon: Icons.trending_up_rounded,
                  trend: '+18%',
                ),
              ),
            ],
          ),
          const SizedBox(height: ForestSpacing.section),
          SectionCard(
            title: 'Payment methods',
            action: TextButton(
              onPressed: () => context.push(AppRoutes.paymentMethods),
              child: const Text('Manage'),
            ),
            children: [
              for (final method in MockData.paymentMethods.take(2))
                ForestListTile(
                  icon: switch (method.brand) {
                    'bank' => Icons.account_balance_rounded,
                    _ => Icons.credit_card_rounded,
                  },
                  title: method.label,
                  subtitle: method.detail,
                  showChevron: false,
                  trailing: method.isDefault
                      ? const MintPillBadge(label: 'Default', dense: true)
                      : null,
                ),
            ],
          ),
          const SizedBox(height: ForestSpacing.gutter),
          SectionHeader(
            title: 'Recent activity',
            actionLabel: 'See all',
            onAction: () => context.push(AppRoutes.transactions),
          ),
          const SizedBox(height: ForestSpacing.sm),
          SectionCard(
            dividers: true,
            children: [
              for (final transaction in recent)
                TransactionTile(transaction: transaction, onTap: () {}),
            ],
          ),
        ],
      ),
    );
  }
}
