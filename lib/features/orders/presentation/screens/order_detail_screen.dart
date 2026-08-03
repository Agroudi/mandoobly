import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../../../core/data/mock_data.dart';
import '../../../../core/models/account_models.dart';
import '../../../../core/widgets/widgets.dart';
import '../../../../routing/app_routes.dart';
import '../../../../theme/forest_theme.dart';

class OrderDetailScreen extends StatelessWidget {
  const OrderDetailScreen({super.key, required this.orderId});

  final String orderId;

  @override
  Widget build(BuildContext context) {
    final text = Theme.of(context).textTheme;
    final order = MockData.orders.where((o) => o.id == orderId).firstOrNull;

    if (order == null) {
      return AppScaffold(
        title: 'Order',
        body: EmptyState(
          icon: Icons.search_off_rounded,
          title: 'Order not found',
          message: 'This order may have been removed from your history.',
          actionLabel: 'Back to orders',
          onAction: () => context.go(AppRoutes.orders),
        ),
      );
    }

    return AppScaffold(
      title: order.reference,
      actions: [
        IconButton(
          icon: const Icon(Icons.headset_mic_outlined),
          tooltip: 'Contact support',
          onPressed: () => context.push(AppRoutes.helpSupport),
        ),
      ],
      padded: false,
      body: ListView(
        padding: const EdgeInsets.fromLTRB(
          ForestSpacing.gutter,
          0,
          ForestSpacing.gutter,
          ForestSpacing.section,
        ),
        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              NetworkPhoto(
                url: order.imageUrl,
                width: 88,
                height: 88,
                borderRadius: BorderRadius.circular(ForestRadii.banner),
              ),
              const SizedBox(width: ForestSpacing.lg),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text(order.title, style: text.titleLarge),
                    Text(order.subtitle, style: text.bodyMedium),
                    const SizedBox(height: ForestSpacing.sm),
                    StatusPill(status: order.status),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: ForestSpacing.section),

          SectionCard(
            title: 'Progress',
            children: [
              for (var i = 0; i < order.timeline.length; i++)
                _TimelineStep(
                  label: order.timeline[i],
                  isLast: i == order.timeline.length - 1,
                  isComplete: true,
                ),
              if (order.status != OrderStatus.completed)
                const _TimelineStep(
                  label: 'Delivery · Estimated 12 Aug',
                  isLast: true,
                  isComplete: false,
                ),
            ],
          ),
          const SizedBox(height: ForestSpacing.gutter),

          SectionCard(
            title: 'Payment',
            dividers: true,
            children: [
              _SummaryRow(label: 'Subtotal', value: order.amount),
              const _SummaryRow(label: 'Delivery', value: r'$0.00'),
              const _SummaryRow(label: 'Protection fee', value: r'$24.00'),
              _SummaryRow(label: 'Total', value: order.amount, emphasis: true),
            ],
          ),
          const SizedBox(height: ForestSpacing.gutter),

          SectionCard(
            title: 'Delivery address',
            children: [
              Text(
                'Alex Sterling\n122 Forest View Dr\nAspen, CO 81611\nUnited States',
                style: text.bodyLarge,
              ),
            ],
          ),
          const SizedBox(height: ForestSpacing.section),

          Row(
            children: [
              Expanded(
                child: ForestButton(
                  label: 'Message seller',
                  variant: ForestButtonVariant.secondary,
                  onPressed: () => context.go(AppRoutes.chat),
                ),
              ),
              const SizedBox(width: ForestSpacing.md),
              Expanded(
                child: ForestButton(
                  label: 'Track order',
                  onPressed: () {},
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _TimelineStep extends StatelessWidget {
  const _TimelineStep({
    required this.label,
    required this.isLast,
    required this.isComplete,
  });

  final String label;
  final bool isLast;
  final bool isComplete;

  @override
  Widget build(BuildContext context) {
    final tint =
        isComplete ? ForestColors.verified : ForestColors.mutedGrey;

    return IntrinsicHeight(
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Column(
            children: [
              Icon(
                isComplete
                    ? Icons.check_circle_rounded
                    : Icons.radio_button_unchecked_rounded,
                size: 18,
                color: tint,
              ),
              if (!isLast)
                Expanded(
                  child: Container(
                    width: 2,
                    margin: const EdgeInsets.symmetric(vertical: 2),
                    color: ForestColors.borderSubtle,
                  ),
                ),
            ],
          ),
          const SizedBox(width: ForestSpacing.md),
          Expanded(
            child: Padding(
              padding: EdgeInsets.only(bottom: isLast ? 0 : ForestSpacing.lg),
              child: Text(
                label,
                style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                      color: isComplete
                          ? ForestColors.textPrimary
                          : ForestColors.textSecondary,
                    ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _SummaryRow extends StatelessWidget {
  const _SummaryRow({
    required this.label,
    required this.value,
    this.emphasis = false,
  });

  final String label;
  final String value;
  final bool emphasis;

  @override
  Widget build(BuildContext context) {
    final text = Theme.of(context).textTheme;

    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 10),
      child: Row(
        children: [
          Expanded(
            child: Text(
              label,
              style: emphasis ? text.titleMedium : text.bodyMedium,
            ),
          ),
          Text(
            value,
            style: emphasis
                ? text.titleLarge
                : text.bodyLarge?.copyWith(color: ForestColors.textPrimary),
          ),
        ],
      ),
    );
  }
}
