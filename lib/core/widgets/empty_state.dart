import 'package:flutter/material.dart';

import '../../theme/forest_theme.dart';
import 'forest_button.dart';

/// Empty / error placeholder with an optional recovery action.
class EmptyState extends StatelessWidget {
  const EmptyState({
    super.key,
    required this.icon,
    required this.title,
    required this.message,
    this.actionLabel,
    this.onAction,
    this.isError = false,
  });

  /// Error presentation — same layout, danger-tinted glyph.
  const EmptyState.error({
    super.key,
    this.icon = Icons.cloud_off_rounded,
    this.title = 'Something went wrong',
    this.message =
        'We could not load this right now. Check your connection and try again.',
    this.actionLabel = 'Try again',
    this.onAction,
  }) : isError = true;

  final IconData icon;
  final String title;
  final String message;
  final String? actionLabel;
  final VoidCallback? onAction;
  final bool isError;

  @override
  Widget build(BuildContext context) {
    final text = Theme.of(context).textTheme;
    final tint = isError ? ForestColors.danger : ForestColors.forestAccent;

    return Center(
      child: Padding(
        padding: const EdgeInsets.symmetric(
          horizontal: ForestSpacing.section,
          vertical: ForestSpacing.section,
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              width: 88,
              height: 88,
              decoration: BoxDecoration(
                color: tint.withValues(alpha: 0.08),
                borderRadius: BorderRadius.circular(28),
              ),
              child: Icon(icon, size: 36, color: tint),
            ),
            const SizedBox(height: ForestSpacing.xl),
            Text(title, textAlign: TextAlign.center, style: text.titleLarge),
            const SizedBox(height: ForestSpacing.sm),
            Text(
              message,
              textAlign: TextAlign.center,
              style: text.bodyMedium?.copyWith(
                color: ForestColors.textSecondary,
              ),
            ),
            if (actionLabel != null && onAction != null) ...[
              const SizedBox(height: ForestSpacing.xl),
              ForestButton(
                label: actionLabel!,
                onPressed: onAction,
                expanded: false,
                size: ForestButtonSize.medium,
              ),
            ],
          ],
        ),
      ),
    );
  }
}
