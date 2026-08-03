import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../../../core/data/mock_data.dart';
import '../../../../core/models/account_models.dart';
import '../../../../core/widgets/widgets.dart';
import '../../../../routing/app_routes.dart';
import '../../../../theme/forest_theme.dart';

/// Provider home: earnings, upcoming work and performance.
class ProviderDashboardScreen extends StatelessWidget {
  const ProviderDashboardScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final text = Theme.of(context).textTheme;
    final upcoming = MockData.bookings
        .where((b) => b.status != OrderStatus.completed)
        .toList();

    return AppScaffold(
      title: 'Dashboard',
      actions: [
        IconButton(
          icon: const Icon(Icons.calendar_month_outlined),
          tooltip: 'Availability',
          onPressed: () => context.push(AppRoutes.providerAvailability),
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
          Container(
            padding: const EdgeInsets.all(ForestSpacing.xl),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(ForestRadii.sheet),
              boxShadow: ForestShadows.hero,
              gradient: const LinearGradient(
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
                colors: [ForestColors.primary, ForestColors.forestMid],
              ),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Earnings this month',
                  style: text.bodyMedium?.copyWith(
                    color: Colors.white.withValues(alpha: 0.80),
                  ),
                ),
                const SizedBox(height: ForestSpacing.xs),
                Text(
                  r'$6,240.00',
                  style: text.displayLarge?.copyWith(color: Colors.white),
                ),
                const SizedBox(height: ForestSpacing.sm),
                Row(
                  children: [
                    const Icon(Icons.trending_up_rounded,
                        size: 15, color: ForestColors.mint),
                    const SizedBox(width: ForestSpacing.xs),
                    Flexible(
                      child: Text(
                        '18% ahead of last month',
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style:
                            text.bodySmall?.copyWith(color: ForestColors.mint),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: ForestSpacing.xl),
                ForestButton(
                  label: 'Withdraw earnings',
                  variant: ForestButtonVariant.mint,
                  size: ForestButtonSize.medium,
                  onPressed: () => context.push(AppRoutes.withdraw),
                ),
              ],
            ),
          ),
          const SizedBox(height: ForestSpacing.section),

          Row(
            children: [
              const Expanded(
                child: StatCard(
                  label: 'Jobs completed',
                  value: '486',
                  icon: Icons.task_alt_rounded,
                  trend: '+9',
                ),
              ),
              const SizedBox(width: ForestSpacing.md),
              const Expanded(
                child: StatCard(
                  label: 'Rating',
                  value: '4.9',
                  icon: Icons.star_border_rounded,
                ),
              ),
            ],
          ),
          const SizedBox(height: ForestSpacing.md),
          Row(
            children: [
              const Expanded(
                child: StatCard(
                  label: 'Response time',
                  value: '48m',
                  icon: Icons.bolt_rounded,
                  trend: '−12m',
                  trendUp: true,
                ),
              ),
              const SizedBox(width: ForestSpacing.md),
              const Expanded(
                child: StatCard(
                  label: 'Repeat clients',
                  value: '63%',
                  icon: Icons.autorenew_rounded,
                ),
              ),
            ],
          ),
          const SizedBox(height: ForestSpacing.section),

          SectionHeader(
            title: 'Upcoming work',
            actionLabel: 'All bookings',
            onAction: () => context.push(AppRoutes.providerBookings),
          ),
          const SizedBox(height: ForestSpacing.lg),
          if (upcoming.isEmpty)
            const EmptyState(
              icon: Icons.event_busy_outlined,
              title: 'No jobs scheduled',
              message: 'Open your availability to start receiving requests.',
            )
          else
            for (final booking in upcoming) ...[
              BookingCard(
                booking: booking,
                primaryActionLabel: 'Open job',
                onPrimaryAction: () =>
                    context.push(AppRoutes.providerBookings),
                secondaryActionLabel: 'Message',
                onSecondaryAction: () => context.go(AppRoutes.chat),
              ),
              const SizedBox(height: ForestSpacing.lg),
            ],

          const SizedBox(height: ForestSpacing.md),
          SectionCard(
            title: 'Manage',
            children: [
              ForestListTile(
                icon: Icons.photo_library_outlined,
                title: 'Portfolio',
                subtitle: 'Showcase your completed work',
                onTap: () => context.push(AppRoutes.providerPortfolio),
              ),
              ForestListTile(
                icon: Icons.calendar_month_outlined,
                title: 'Availability',
                subtitle: 'Weekly hours and time off',
                onTap: () => context.push(AppRoutes.providerAvailability),
              ),
              ForestListTile(
                icon: Icons.account_balance_wallet_outlined,
                title: 'Payouts',
                subtitle: 'Bank accounts and schedule',
                onTap: () => context.push(AppRoutes.paymentMethods),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
