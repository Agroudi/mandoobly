import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../../../core/data/mock_data.dart';
import '../../../../core/models/account_models.dart';
import '../../../../core/widgets/widgets.dart';
import '../../../../routing/app_routes.dart';
import '../../../../theme/forest_theme.dart';

class OrdersScreen extends StatelessWidget {
  const OrdersScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final active = MockData.orders
        .where((o) => o.status != OrderStatus.completed &&
            o.status != OrderStatus.cancelled)
        .toList();
    final past = MockData.orders
        .where((o) => o.status == OrderStatus.completed ||
            o.status == OrderStatus.cancelled)
        .toList();

    return DefaultTabController(
      length: 2,
      child: AppScaffold(
        title: 'Orders',
        padded: false,
        body: Column(
          children: [
            Padding(
              padding: ForestSpacing.gutterH,
              child: Container(
                padding: const EdgeInsets.all(4),
                decoration: BoxDecoration(
                  color: ForestColors.surfaceBanner,
                  borderRadius: ForestRadii.brPill,
                ),
                child: TabBar(
                  dividerColor: Colors.transparent,
                  indicatorSize: TabBarIndicatorSize.tab,
                  indicator: const BoxDecoration(
                    color: ForestColors.primary,
                    borderRadius: ForestRadii.brPill,
                  ),
                  labelColor: Colors.white,
                  unselectedLabelColor: ForestColors.textSecondary,
                  labelStyle: Theme.of(context).textTheme.titleSmall,
                  tabs: [
                    Tab(text: 'Active (${active.length})'),
                    const Tab(text: 'History'),
                  ],
                ),
              ),
            ),
            Expanded(
              child: TabBarView(
                children: [
                  _OrderList(orders: active),
                  _OrderList(orders: past),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _OrderList extends StatelessWidget {
  const _OrderList({required this.orders});

  final List<OrderSummary> orders;

  @override
  Widget build(BuildContext context) {
    if (orders.isEmpty) {
      return EmptyState(
        icon: Icons.receipt_long_outlined,
        title: 'No orders here',
        message: 'Purchases you make will be tracked on this screen.',
        actionLabel: 'Browse the marketplace',
        onAction: () => context.go(AppRoutes.home),
      );
    }

    return ListView.separated(
      padding: const EdgeInsets.all(ForestSpacing.gutter),
      itemCount: orders.length,
      separatorBuilder: (_, _) => const SizedBox(height: ForestSpacing.lg),
      itemBuilder: (context, i) {
        final order = orders[i];
        return _OrderCard(
          order: order,
          onTap: () => context.push(AppRoutes.orderDetail(order.id)),
        );
      },
    );
  }
}

class _OrderCard extends StatelessWidget {
  const _OrderCard({required this.order, this.onTap});

  final OrderSummary order;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final text = Theme.of(context).textTheme;

    return Semantics(
      button: true,
      label: '${order.title}, ${order.amount}',
      excludeSemantics: true,
      child: Material(
        color: ForestColors.cardWhite,
        borderRadius: ForestRadii.brTile,
        clipBehavior: Clip.antiAlias,
        child: InkWell(
          onTap: onTap,
          child: Container(
            decoration: BoxDecoration(
              borderRadius: ForestRadii.brTile,
              border: Border.all(color: ForestColors.borderStrongAlpha),
            ),
            padding: const EdgeInsets.all(ForestSpacing.lg),
            child: Column(
              children: [
                Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    NetworkPhoto(
                      url: order.imageUrl,
                      width: 64,
                      height: 64,
                      borderRadius: BorderRadius.circular(ForestRadii.icon),
                    ),
                    const SizedBox(width: ForestSpacing.md),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Text(order.reference, style: text.labelSmall),
                          Text(
                            order.title,
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: text.titleMedium,
                          ),
                          Text(order.subtitle, style: text.bodySmall),
                        ],
                      ),
                    ),
                    const SizedBox(width: ForestSpacing.sm),
                    StatusPill(status: order.status),
                  ],
                ),
                const SizedBox(height: ForestSpacing.md),
                const Divider(),
                const SizedBox(height: ForestSpacing.md),
                Row(
                  children: [
                    Expanded(
                      child: Text(
                        order.date,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: text.bodySmall,
                      ),
                    ),
                    const SizedBox(width: ForestSpacing.sm),
                    Text(order.amount, style: text.titleLarge),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
