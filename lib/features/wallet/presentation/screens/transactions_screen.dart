import 'package:flutter/material.dart';

import '../../../../core/data/mock_data.dart';
import '../../../../core/models/account_models.dart';
import '../../../../core/widgets/widgets.dart';
import '../../../../theme/forest_theme.dart';

/// Full wallet ledger with a kind filter.
class TransactionsScreen extends StatefulWidget {
  const TransactionsScreen({super.key});

  @override
  State<TransactionsScreen> createState() => _TransactionsScreenState();
}

class _TransactionsScreenState extends State<TransactionsScreen> {
  TransactionKind? _filter;

  @override
  Widget build(BuildContext context) {
    final transactions = _filter == null
        ? MockData.transactions
        : MockData.transactions.where((t) => t.kind == _filter).toList();

    return AppScaffold(
      title: 'Transactions',
      actions: [
        IconButton(
          icon: const Icon(Icons.download_outlined),
          tooltip: 'Export statement',
          onPressed: () {},
        ),
      ],
      padded: false,
      body: Column(
        children: [
          SizedBox(
            height: 40,
            child: ListView(
              scrollDirection: Axis.horizontal,
              padding: ForestSpacing.gutterH,
              children: [
                _FilterChip(
                  label: 'All',
                  selected: _filter == null,
                  onTap: () => setState(() => _filter = null),
                ),
                for (final kind in TransactionKind.values)
                  _FilterChip(
                    label: switch (kind) {
                      TransactionKind.payment => 'Payments',
                      TransactionKind.payout => 'Payouts',
                      TransactionKind.refund => 'Refunds',
                      TransactionKind.topUp => 'Top-ups',
                    },
                    selected: _filter == kind,
                    onTap: () => setState(() => _filter = kind),
                  ),
              ],
            ),
          ),
          const SizedBox(height: ForestSpacing.lg),
          Expanded(
            child: transactions.isEmpty
                ? const EmptyState(
                    icon: Icons.receipt_long_outlined,
                    title: 'No transactions',
                    message: 'Nothing matches this filter yet.',
                  )
                : ListView(
                    padding: const EdgeInsets.fromLTRB(
                      ForestSpacing.gutter,
                      0,
                      ForestSpacing.gutter,
                      ForestSpacing.section,
                    ),
                    children: [
                      SectionCard(
                        dividers: true,
                        children: [
                          for (final transaction in transactions)
                            TransactionTile(
                              transaction: transaction,
                              onTap: () {},
                            ),
                        ],
                      ),
                    ],
                  ),
          ),
        ],
      ),
    );
  }
}

class _FilterChip extends StatelessWidget {
  const _FilterChip({
    required this.label,
    required this.selected,
    required this.onTap,
  });

  final String label;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(right: ForestSpacing.sm),
      child: Semantics(
        button: true,
        selected: selected,
        child: InkWell(
          onTap: onTap,
          borderRadius: ForestRadii.brPill,
          child: AnimatedContainer(
            duration: ForestMotion.fast,
            padding: const EdgeInsets.symmetric(horizontal: 16),
            alignment: Alignment.center,
            decoration: BoxDecoration(
              color: selected
                  ? ForestColors.primary
                  : ForestColors.surfaceBanner,
              borderRadius: ForestRadii.brPill,
            ),
            child: Text(
              label,
              style: Theme.of(context).textTheme.titleSmall?.copyWith(
                    color:
                        selected ? Colors.white : ForestColors.textSecondary,
                  ),
            ),
          ),
        ),
      ),
    );
  }
}
