import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../../../core/data/mock_data.dart';
import '../../../../core/widgets/widgets.dart';
import '../../../../routing/app_routes.dart';
import '../../../../theme/forest_theme.dart';

/// Notification inbox.
class NotificationsScreen extends StatefulWidget {
  const NotificationsScreen({super.key});

  @override
  State<NotificationsScreen> createState() => _NotificationsScreenState();
}

class _NotificationsScreenState extends State<NotificationsScreen> {
  late final Set<String> _read = {
    for (final n in MockData.notifications)
      if (!n.isUnread) n.id,
  };

  @override
  Widget build(BuildContext context) {
    final text = Theme.of(context).textTheme;
    final unreadCount =
        MockData.notifications.where((n) => !_read.contains(n.id)).length;

    return AppScaffold(
      title: 'Notifications',
      actions: [
        TextButton(
          onPressed: unreadCount == 0
              ? null
              : () => setState(() {
                    _read.addAll(MockData.notifications.map((n) => n.id));
                  }),
          child: const Text('Mark all read'),
        ),
        IconButton(
          icon: const Icon(Icons.tune_rounded),
          tooltip: 'Notification preferences',
          onPressed: () => context.push(AppRoutes.notificationPreferences),
        ),
      ],
      padded: false,
      body: MockData.notifications.isEmpty
          ? const EmptyState(
              icon: Icons.notifications_none_rounded,
              title: 'You are all caught up',
              message: 'Alerts about your listings and bookings land here.',
            )
          : ListView.separated(
              padding: const EdgeInsets.fromLTRB(
                ForestSpacing.gutter,
                0,
                ForestSpacing.gutter,
                ForestSpacing.section,
              ),
              itemCount: MockData.notifications.length,
              separatorBuilder: (_, _) =>
                  const SizedBox(height: ForestSpacing.sm),
              itemBuilder: (context, i) {
                final notification = MockData.notifications[i];
                final unread = !_read.contains(notification.id);

                return Semantics(
                  button: true,
                  label: unread
                      ? 'Unread. ${notification.title}. ${notification.body}'
                      : '${notification.title}. ${notification.body}',
                  excludeSemantics: true,
                  child: Material(
                    color: unread
                        ? ForestColors.mint.withValues(alpha: 0.25)
                        : ForestColors.cardWhite,
                    borderRadius: ForestRadii.brTile,
                    clipBehavior: Clip.antiAlias,
                    child: InkWell(
                      onTap: () =>
                          setState(() => _read.add(notification.id)),
                      child: Container(
                        decoration: BoxDecoration(
                          borderRadius: ForestRadii.brTile,
                          border: Border.all(
                            color: ForestColors.borderStrongAlpha,
                          ),
                        ),
                        padding: const EdgeInsets.all(ForestSpacing.lg),
                        child: Row(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Container(
                              width: 40,
                              height: 40,
                              decoration: BoxDecoration(
                                color: ForestColors.forestAccent
                                    .withValues(alpha: 0.10),
                                borderRadius: BorderRadius.circular(
                                    ForestRadii.icon),
                              ),
                              child: Icon(
                                switch (notification.category) {
                                  'Bookings' => Icons.event_available_rounded,
                                  'Wallet' =>
                                    Icons.account_balance_wallet_rounded,
                                  _ => Icons.sell_rounded,
                                },
                                size: 18,
                                color: ForestColors.forestAccent,
                              ),
                            ),
                            const SizedBox(width: ForestSpacing.md),
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                mainAxisSize: MainAxisSize.min,
                                children: [
                                  Text(
                                    notification.title,
                                    style: text.titleMedium?.copyWith(
                                      fontWeight: unread
                                          ? FontWeight.w700
                                          : FontWeight.w600,
                                    ),
                                  ),
                                  const SizedBox(height: 2),
                                  Text(notification.body,
                                      style: text.bodyMedium),
                                  const SizedBox(height: ForestSpacing.xs),
                                  Text(notification.time,
                                      style: text.bodySmall),
                                ],
                              ),
                            ),
                            if (unread)
                              Container(
                                width: 8,
                                height: 8,
                                margin: const EdgeInsets.only(top: 6),
                                decoration: const BoxDecoration(
                                  color: ForestColors.danger,
                                  shape: BoxShape.circle,
                                ),
                              ),
                          ],
                        ),
                      ),
                    ),
                  ),
                );
              },
            ),
    );
  }
}
