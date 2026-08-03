import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../../../core/data/mock_data.dart';
import '../../../../core/models/account_models.dart';
import '../../../../core/widgets/widgets.dart';
import '../../../../routing/app_routes.dart';
import '../../../../theme/forest_theme.dart';

/// Incoming and scheduled jobs for a provider.
class ProviderBookingsScreen extends StatelessWidget {
  const ProviderBookingsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final requests = MockData.bookings
        .where((b) => b.status == OrderStatus.pending)
        .toList();
    final scheduled = MockData.bookings
        .where((b) => b.status == OrderStatus.confirmed ||
            b.status == OrderStatus.inProgress)
        .toList();
    final past = MockData.bookings
        .where((b) => b.status == OrderStatus.completed ||
            b.status == OrderStatus.cancelled)
        .toList();

    return DefaultTabController(
      length: 3,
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
                    Tab(text: 'Requests (${requests.length})'),
                    const Tab(text: 'Scheduled'),
                    const Tab(text: 'Past'),
                  ],
                ),
              ),
            ),
            Expanded(
              child: TabBarView(
                children: [
                  _BookingList(
                    bookings: requests,
                    emptyTitle: 'No new requests',
                    emptyMessage:
                        'New job requests from members will land here.',
                    primaryLabel: 'Accept',
                    secondaryLabel: 'Decline',
                  ),
                  _BookingList(
                    bookings: scheduled,
                    emptyTitle: 'Nothing scheduled',
                    emptyMessage:
                        'Accepted jobs appear here with their time and address.',
                    primaryLabel: 'Start job',
                    secondaryLabel: 'Message',
                  ),
                  _BookingList(
                    bookings: past,
                    emptyTitle: 'No history yet',
                    emptyMessage:
                        'Completed and cancelled jobs are archived here.',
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
    required this.emptyTitle,
    required this.emptyMessage,
    this.primaryLabel,
    this.secondaryLabel,
  });

  final List<BookingSummary> bookings;
  final String emptyTitle;
  final String emptyMessage;
  final String? primaryLabel;
  final String? secondaryLabel;

  @override
  Widget build(BuildContext context) {
    if (bookings.isEmpty) {
      return EmptyState(
        icon: Icons.event_note_outlined,
        title: emptyTitle,
        message: emptyMessage,
      );
    }

    return ListView.separated(
      padding: const EdgeInsets.all(ForestSpacing.gutter),
      itemCount: bookings.length,
      separatorBuilder: (_, _) => const SizedBox(height: ForestSpacing.lg),
      itemBuilder: (context, i) => BookingCard(
        booking: bookings[i],
        primaryActionLabel: primaryLabel,
        onPrimaryAction: primaryLabel == null ? null : () {},
        secondaryActionLabel: secondaryLabel,
        onSecondaryAction:
            secondaryLabel == null ? null : () => context.go(AppRoutes.chat),
      ),
    );
  }
}
