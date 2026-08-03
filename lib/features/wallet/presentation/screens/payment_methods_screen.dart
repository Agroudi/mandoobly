import 'package:flutter/material.dart';

import '../../../../core/data/mock_data.dart';
import '../../../../core/widgets/widgets.dart';
import '../../../../theme/forest_theme.dart';

class PaymentMethodsScreen extends StatefulWidget {
  const PaymentMethodsScreen({super.key});

  @override
  State<PaymentMethodsScreen> createState() => _PaymentMethodsScreenState();
}

class _PaymentMethodsScreenState extends State<PaymentMethodsScreen> {
  late String _defaultId = MockData.paymentMethods
      .firstWhere((m) => m.isDefault, orElse: () => MockData.paymentMethods.first)
      .id;

  @override
  Widget build(BuildContext context) {
    final text = Theme.of(context).textTheme;

    return AppScaffold(
      title: 'Payment Methods',
      padded: false,
      body: ListView(
        padding: const EdgeInsets.fromLTRB(
          ForestSpacing.gutter,
          0,
          ForestSpacing.gutter,
          ForestSpacing.section,
        ),
        children: [
          Text(
            'Cards are stored with our payment processor. Mandobly never sees '
            'your full card number.',
            style: text.bodyMedium,
          ),
          const SizedBox(height: ForestSpacing.gutter),
          for (final method in MockData.paymentMethods) ...[
            _MethodCard(
              label: method.label,
              detail: method.detail,
              brand: method.brand,
              isDefault: _defaultId == method.id,
              onMakeDefault: () => setState(() => _defaultId = method.id),
            ),
            const SizedBox(height: ForestSpacing.md),
          ],
          const SizedBox(height: ForestSpacing.md),
          ForestButton(
            label: 'Add payment method',
            icon: Icons.add_rounded,
            variant: ForestButtonVariant.secondary,
            onPressed: () {},
          ),
        ],
      ),
    );
  }
}

class _MethodCard extends StatelessWidget {
  const _MethodCard({
    required this.label,
    required this.detail,
    required this.brand,
    required this.isDefault,
    required this.onMakeDefault,
  });

  final String label;
  final String detail;
  final String brand;
  final bool isDefault;
  final VoidCallback onMakeDefault;

  @override
  Widget build(BuildContext context) {
    final text = Theme.of(context).textTheme;

    return Container(
      padding: const EdgeInsets.all(ForestSpacing.lg),
      decoration: BoxDecoration(
        color: ForestColors.cardWhite,
        borderRadius: ForestRadii.brTile,
        border: Border.all(
          color: isDefault
              ? ForestColors.forestAccent
              : ForestColors.borderStrongAlpha,
          width: isDefault ? 2 : 1,
        ),
      ),
      child: Column(
        children: [
          Row(
            children: [
              Container(
                width: 48,
                height: 34,
                decoration: BoxDecoration(
                  color: ForestColors.surfaceBanner,
                  borderRadius: BorderRadius.circular(ForestRadii.small),
                ),
                child: Icon(
                  brand == 'bank'
                      ? Icons.account_balance_rounded
                      : Icons.credit_card_rounded,
                  size: 18,
                  color: ForestColors.textStrong,
                ),
              ),
              const SizedBox(width: ForestSpacing.md),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text(label, style: text.titleMedium),
                    Text(detail, style: text.bodySmall),
                  ],
                ),
              ),
              if (isDefault)
                const MintPillBadge(label: 'Default', dense: true)
              else
                IconButton(
                  icon: const Icon(Icons.more_horiz_rounded),
                  tooltip: 'Options',
                  onPressed: () {},
                ),
            ],
          ),
          if (!isDefault) ...[
            const SizedBox(height: ForestSpacing.sm),
            Align(
              alignment: Alignment.centerLeft,
              child: TextButton(
                onPressed: onMakeDefault,
                child: const Text('Make default'),
              ),
            ),
          ],
        ],
      ),
    );
  }
}
