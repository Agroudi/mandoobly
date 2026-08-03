import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../../../core/data/mock_data.dart';
import '../../../../core/widgets/widgets.dart';
import '../../../../theme/forest_theme.dart';

/// Move available balance to a linked account.
class WithdrawScreen extends StatefulWidget {
  const WithdrawScreen({super.key});

  @override
  State<WithdrawScreen> createState() => _WithdrawScreenState();
}

class _WithdrawScreenState extends State<WithdrawScreen> {
  static const _available = 4812.40;

  final _amount = TextEditingController();
  late String _destinationId = MockData.paymentMethods.last.id;
  bool _submitting = false;

  @override
  void dispose() {
    _amount.dispose();
    super.dispose();
  }

  double get _parsedAmount =>
      double.tryParse(_amount.text.replaceAll(RegExp(r'[^0-9.]'), '')) ?? 0;

  bool get _isValid => _parsedAmount > 0 && _parsedAmount <= _available;

  Future<void> _submit() async {
    setState(() => _submitting = true);
    await Future<void>.delayed(const Duration(milliseconds: 900));
    if (!mounted) return;
    setState(() => _submitting = false);

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(
          'Withdrawal of \$${_parsedAmount.toStringAsFixed(2)} requested.',
        ),
      ),
    );
    context.pop();
  }

  @override
  Widget build(BuildContext context) {
    final text = Theme.of(context).textTheme;
    final destination =
        MockData.paymentMethods.firstWhere((m) => m.id == _destinationId);

    return AppScaffold(
      title: 'Withdraw',
      padded: false,
      body: Column(
        children: [
          Expanded(
            child: ListView(
              padding: ForestSpacing.gutterH,
              children: [
                Center(
                  child: Column(
                    children: [
                      Text('Available to withdraw', style: text.bodyMedium),
                      const SizedBox(height: ForestSpacing.xs),
                      Text(
                        '\$${_available.toStringAsFixed(2)}',
                        style: text.displayLarge,
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: ForestSpacing.section),
                ForestInput(
                  label: 'Amount',
                  hintText: '0.00',
                  controller: _amount,
                  prefixIcon: Icons.attach_money_rounded,
                  keyboardType:
                      const TextInputType.numberWithOptions(decimal: true),
                  onChanged: (_) => setState(() {}),
                  helperText: _parsedAmount > _available
                      ? 'Amount exceeds your available balance.'
                      : 'Funds arrive within two business days.',
                ),
                const SizedBox(height: ForestSpacing.md),
                Row(
                  children: [
                    for (final preset in [25, 50, 100])
                      Padding(
                        padding:
                            const EdgeInsets.only(right: ForestSpacing.sm),
                        child: ForestButton(
                          label: preset == 100 ? 'All' : '$preset%',
                          variant: ForestButtonVariant.secondary,
                          size: ForestButtonSize.small,
                          expanded: false,
                          onPressed: () => setState(() {
                            _amount.text =
                                (_available * preset / 100).toStringAsFixed(2);
                          }),
                        ),
                      ),
                  ],
                ),
                const SizedBox(height: ForestSpacing.section),
                SectionCard(
                  title: 'Destination',
                  children: [
                    ForestListTile(
                      icon: destination.brand == 'bank'
                          ? Icons.account_balance_rounded
                          : Icons.credit_card_rounded,
                      title: destination.label,
                      subtitle: destination.detail,
                      onTap: _pickDestination,
                    ),
                  ],
                ),
                const SizedBox(height: ForestSpacing.gutter),
                Container(
                  padding: const EdgeInsets.all(ForestSpacing.lg),
                  decoration: BoxDecoration(
                    color: ForestColors.mint.withValues(alpha: 0.35),
                    borderRadius: ForestRadii.brTile,
                  ),
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Icon(Icons.info_outline_rounded,
                          size: 18, color: ForestColors.forestAccent),
                      const SizedBox(width: ForestSpacing.md),
                      Expanded(
                        child: Text(
                          'Withdrawals under \$100 carry a \$1.50 processing '
                          'fee. Transfers above that are free.',
                          style: text.bodyMedium?.copyWith(
                            color: ForestColors.forestAccent,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: ForestSpacing.xl),
              ],
            ),
          ),
          SafeArea(
            child: Padding(
              padding: const EdgeInsets.all(ForestSpacing.gutter),
              child: ForestButton(
                label: 'Withdraw funds',
                loading: _submitting,
                onPressed: _isValid ? _submit : null,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Future<void> _pickDestination() async {
    final choice = await BottomSheetSelector.show<String>(
      context,
      title: 'Withdraw to',
      initialValue: _destinationId,
      options: [
        for (final method in MockData.paymentMethods)
          SelectorOption(
            value: method.id,
            label: method.label,
            subtitle: method.detail,
          ),
      ],
    );

    if (choice != null && mounted) {
      setState(() => _destinationId = choice);
    }
  }
}
