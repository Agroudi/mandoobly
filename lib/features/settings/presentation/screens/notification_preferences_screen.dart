import 'package:flutter/material.dart';

import '../../../../core/widgets/widgets.dart';
import '../../../../theme/forest_theme.dart';

/// Per-channel notification switches.
class NotificationPreferencesScreen extends StatefulWidget {
  const NotificationPreferencesScreen({super.key});

  @override
  State<NotificationPreferencesScreen> createState() =>
      _NotificationPreferencesScreenState();
}

class _NotificationPreferencesScreenState
    extends State<NotificationPreferencesScreen> {
  final _prefs = <String, bool>{
    'push_bookings': true,
    'push_messages': true,
    'push_offers': false,
    'email_summary': true,
    'email_receipts': true,
    'email_marketing': false,
    'sms_urgent': true,
  };

  bool _quietHours = true;

  void _set(String key, bool value) => setState(() => _prefs[key] = value);

  @override
  Widget build(BuildContext context) {
    return AppScaffold(
      title: 'Notification Preferences',
      padded: false,
      body: ListView(
        padding: const EdgeInsets.fromLTRB(
          ForestSpacing.gutter,
          0,
          ForestSpacing.gutter,
          ForestSpacing.section,
        ),
        children: [
          SectionCard(
            title: 'Push notifications',
            children: [
              MintSwitch(
                value: _prefs['push_bookings']!,
                title: 'Booking updates',
                subtitle: 'Confirmations, reminders and changes',
                onChanged: (v) => _set('push_bookings', v),
              ),
              const Divider(),
              MintSwitch(
                value: _prefs['push_messages']!,
                title: 'Messages',
                subtitle: 'New messages from agents and providers',
                onChanged: (v) => _set('push_messages', v),
              ),
              const Divider(),
              MintSwitch(
                value: _prefs['push_offers']!,
                title: 'Price drops and offers',
                subtitle: 'Alerts on listings you have saved',
                onChanged: (v) => _set('push_offers', v),
              ),
            ],
          ),
          const SizedBox(height: ForestSpacing.gutter),

          SectionCard(
            title: 'Email',
            children: [
              MintSwitch(
                value: _prefs['email_summary']!,
                title: 'Weekly summary',
                subtitle: 'Your listings, views and enquiries',
                onChanged: (v) => _set('email_summary', v),
              ),
              const Divider(),
              MintSwitch(
                value: _prefs['email_receipts']!,
                title: 'Receipts',
                subtitle: 'Order and payout confirmations',
                onChanged: (v) => _set('email_receipts', v),
              ),
              const Divider(),
              MintSwitch(
                value: _prefs['email_marketing']!,
                title: 'Curated collections',
                subtitle: 'Editorial picks and new arrivals',
                onChanged: (v) => _set('email_marketing', v),
              ),
            ],
          ),
          const SizedBox(height: ForestSpacing.gutter),

          SectionCard(
            title: 'SMS',
            children: [
              MintSwitch(
                value: _prefs['sms_urgent']!,
                title: 'Time-critical alerts only',
                subtitle: 'Provider running late, booking cancelled',
                onChanged: (v) => _set('sms_urgent', v),
              ),
            ],
          ),
          const SizedBox(height: ForestSpacing.gutter),

          SectionCard(
            title: 'Quiet hours',
            children: [
              MintSwitch(
                value: _quietHours,
                title: 'Pause 22:00 – 07:00',
                subtitle: 'Urgent alerts still come through',
                onChanged: (v) => setState(() => _quietHours = v),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
