import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../../../core/data/mock_data.dart';
import '../../../../core/models/account_models.dart';
import '../../../../core/widgets/widgets.dart';
import '../../../../routing/app_routes.dart';
import '../../../../theme/forest_theme.dart';

/// The member's own service bookings (the buyer-side view).
class BookingsScreen extends StatelessWidget {
  const BookingsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final upcoming = MockData.bookings
        .where((b) => b.status != OrderStatus.completed &&
            b.status != OrderStatus.cancelled)
        .toList();
    final past = MockData.bookings
        .where((b) => b.status == OrderStatus.completed ||
            b.status == OrderStatus.cancelled)
        .toList();

    return DefaultTabController(
      length: 2,
      child: AppScaffold(
        title: 'Bookings',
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
                    Tab(text: 'Upcoming (${upcoming.length})'),
                    const Tab(text: 'Past'),
                  ],
                ),
              ),
            ),
            Expanded(
              child: TabBarView(
                children: [
                  _BookingList(
                    bookings: upcoming,
                    emptyMessage:
                        'Book a verified professional and it will appear here.',
                    primaryLabel: 'Reschedule',
                    secondaryLabel: 'Message',
                  ),
                  _BookingList(
                    bookings: past,
                    emptyMessage: 'Services you have completed are kept here.',
                    primaryLabel: 'Book again',
                    secondaryLabel: 'Leave a review',
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _BookingList extends StatelessWidget {
  const _BookingList({
    required this.bookings,
    required this.emptyMessage,
    this.primaryLabel,
    this.secondaryLabel,
  });

  final List<BookingSummary> bookings;
  final String emptyMessage;
  final String? primaryLabel;
  final String? secondaryLabel;

  @override
  Widget build(BuildContext context) {
    if (bookings.isEmpty) {
      return EmptyState(
        icon: Icons.event_available_outlined,
        title: 'No bookings',
        message: emptyMessage,
        actionLabel: 'Find a professional',
        onAction: () => context.go(AppRoutes.services),
      );
    }

    return ListView.separated(
      padding: const EdgeInsets.all(ForestSpacing.gutter),
      itemCount: bookings.length,
      separatorBuilder: (_, _) => const SizedBox(height: ForestSpacing.lg),
      itemBuilder: (context, i) => BookingCard(
        booking: bookings[i],
        primaryActionLabel: primaryLabel,
        onPrimaryAction: () {},
        secondaryActionLabel: secondaryLabel,
        onSecondaryAction: () => context.go(AppRoutes.chat),
      ),
    );
  }
}
