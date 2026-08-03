import 'package:flutter/material.dart';

import '../../theme/forest_theme.dart';
import '../models/account_models.dart';

/// Colour-coded pill for order and booking lifecycle states.
class StatusPill extends StatelessWidget {
  const StatusPill({super.key, required this.status});

  final OrderStatus status;

  ({String label, Color color}) get _display => switch (status) {
        OrderStatus.pending => (
            label: 'Pending',
            color: ForestColors.gold,
          ),
        OrderStatus.confirmed => (
            label: 'Confirmed',
            color: ForestColors.forestMid,
          ),
        OrderStatus.inProgress => (
            label: 'In progress',
            color: ForestColors.forestSoft,
          ),
        OrderStatus.completed => (
            label: 'Completed',
            color: ForestColors.verified,
          ),
        OrderStatus.cancelled => (
            label: 'Cancelled',
            color: ForestColors.danger,
          ),
      };

  @override
  Widget build(BuildContext context) {
    final display = _display;

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
      decoration: BoxDecoration(
        color: display.color.withValues(alpha: 0.12),
        borderRadius: ForestRadii.brPill,
      ),
      child: Text(
        display.label,
        style: Theme.of(context).textTheme.labelMedium?.copyWith(
              color: display.color,
              fontWeight: FontWeight.w700,
            ),
      ),
    );
  }
}
