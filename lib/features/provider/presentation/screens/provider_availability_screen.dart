import 'package:flutter/material.dart';

import '../../../../core/widgets/widgets.dart';
import '../../../../theme/forest_theme.dart';

/// Weekly working hours and time-off controls.
class ProviderAvailabilityScreen extends StatefulWidget {
  const ProviderAvailabilityScreen({super.key});

  @override
  State<ProviderAvailabilityScreen> createState() =>
      _ProviderAvailabilityScreenState();
}

class _ProviderAvailabilityScreenState
    extends State<ProviderAvailabilityScreen> {
  static const _days = [
    'Monday',
    'Tuesday',
    'Wednesday',
    'Thursday',
    'Friday',
    'Saturday',
    'Sunday',
  ];

  final _enabled = <String, bool>{
    'Monday': true,
    'Tuesday': true,
    'Wednesday': true,
    'Thursday': true,
    'Friday': true,
    'Saturday': false,
    'Sunday': false,
  };

  final _hours = <String, String>{
    for (final d in _days) d: '08:00 – 17:00',
  };

  bool _acceptingWork = true;
  bool _instantBooking = false;

  Future<void> _editHours(String day) async {
    final choice = await BottomSheetSelector.show<String>(
      context,
      title: '$day hours',
      initialValue: _hours[day],
      options: const [
        SelectorOption(value: '08:00 – 17:00', label: '08:00 – 17:00'),
        SelectorOption(value: '09:00 – 18:00', label: '09:00 – 18:00'),
        SelectorOption(value: '07:00 – 15:00', label: '07:00 – 15:00'),
        SelectorOption(
          value: '10:00 – 14:00',
          label: '10:00 – 14:00',
          subtitle: 'Half day',
        ),
      ],
    );

    if (choice != null && mounted) {
      setState(() => _hours[day] = choice);
    }
  }

  @override
  Widget build(BuildContext context) {
    return AppScaffold(
      title: 'Availability',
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
            children: [
              MintSwitch(
                value: _acceptingWork,
                title: 'Accepting new work',
                subtitle: 'Turn off to pause all incoming requests.',
                onChanged: (v) => setState(() => _acceptingWork = v),
              ),
              const Divider(),
              MintSwitch(
                value: _instantBooking,
                title: 'Instant booking',
                subtitle:
                    'Let trusted members book open slots without approval.',
                onChanged: (v) => setState(() => _instantBooking = v),
              ),
            ],
          ),
          const SizedBox(height: ForestSpacing.gutter),
          SectionCard(
            title: 'Weekly hours',
            dividers: true,
            children: [
              for (final day in _days)
                _DayRow(
                  day: day,
                  hours: _hours[day]!,
                  enabled: _enabled[day]!,
                  onToggle: (v) => setState(() => _enabled[day] = v),
                  onEditHours: () => _editHours(day),
                ),
            ],
          ),
          const SizedBox(height: ForestSpacing.gutter),
          SectionCard(
            title: 'Time off',
            children: [
              ForestListTile(
                icon: Icons.beach_access_outlined,
                title: 'Schedule time off',
                subtitle: 'Block dates when you are unavailable',
                onTap: () {},
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _DayRow extends StatelessWidget {
  const _DayRow({
    required this.day,
    required this.hours,
    required this.enabled,
    required this.onToggle,
    required this.onEditHours,
  });

  final String day;
  final String hours;
  final bool enabled;
  final ValueChanged<bool> onToggle;
  final VoidCallback onEditHours;

  @override
  Widget build(BuildContext context) {
    final text = Theme.of(context).textTheme;

    return ConstrainedBox(
      constraints: const BoxConstraints(minHeight: ForestA11y.minTapTarget),
      child: Row(
        children: [
          SizedBox(
            width: 96,
            child: Text(
              day,
              style: text.bodyLarge?.copyWith(fontWeight: FontWeight.w500),
            ),
          ),
          Expanded(
            child: enabled
                ? Align(
                    alignment: Alignment.centerLeft,
                    child: TextButton(
                      onPressed: onEditHours,
                      child: Text(hours),
                    ),
                  )
                : Text('Unavailable', style: text.bodySmall),
          ),
          Switch(value: enabled, onChanged: onToggle),
        ],
      ),
    );
  }
}
