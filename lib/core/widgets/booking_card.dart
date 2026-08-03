import 'package:flutter/material.dart';

import '../../theme/forest_theme.dart';
import '../models/account_models.dart';
import 'forest_button.dart';
import 'network_photo.dart';
import 'status_pill.dart';

/// Scheduled-service card used on Bookings and the provider dashboard.
class BookingCard extends StatelessWidget {
  const BookingCard({
    super.key,
    required this.booking,
    this.onTap,
    this.onPrimaryAction,
    this.primaryActionLabel,
    this.onSecondaryAction,
    this.secondaryActionLabel,
  });

  final BookingSummary booking;
  final VoidCallback? onTap;
  final VoidCallback? onPrimaryAction;
  final String? primaryActionLabel;
  final VoidCallback? onSecondaryAction;
  final String? secondaryActionLabel;

  @override
  Widget build(BuildContext context) {
    final text = Theme.of(context).textTheme;
    final hasActions = primaryActionLabel != null || secondaryActionLabel != null;

    return Material(
      color: ForestColors.cardWhite,
      borderRadius: ForestRadii.brCard,
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        onTap: onTap,
        child: Container(
          decoration: BoxDecoration(
            borderRadius: ForestRadii.brCard,
            border: Border.all(color: ForestColors.borderStrongAlpha),
          ),
          padding: const EdgeInsets.all(ForestSpacing.lg),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisSize: MainAxisSize.min,
            children: [
              Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  NetworkPhoto(
                    url: booking.providerAvatar,
                    width: 48,
                    height: 48,
                    borderRadius:
                        BorderRadius.circular(ForestRadii.icon),
                  ),
                  const SizedBox(width: ForestSpacing.md),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Text(
                          booking.serviceName,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: text.titleMedium,
                        ),
                        Text(
                          booking.providerName,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: text.bodySmall,
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(width: ForestSpacing.sm),
                  StatusPill(status: booking.status),
                ],
              ),
              const SizedBox(height: ForestSpacing.md),
              const Divider(),
              const SizedBox(height: ForestSpacing.md),
              Row(
                children: [
                  const Icon(Icons.event_rounded,
                      size: 15, color: ForestColors.textSecondary),
                  const SizedBox(width: ForestSpacing.xs),
                  Expanded(
                    child: Text(
                      booking.scheduledFor,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: text.bodyMedium,
                    ),
                  ),
                  Text(
                    booking.amount,
                    style: text.titleMedium
                        ?.copyWith(color: ForestColors.textPrimary),
                  ),
                ],
              ),
              if (booking.address != null) ...[
                const SizedBox(height: ForestSpacing.xs),
                Row(
                  children: [
                    const Icon(Icons.place_outlined,
                        size: 15, color: ForestColors.textSecondary),
                    const SizedBox(width: ForestSpacing.xs),
                    Expanded(
                      child: Text(
                        booking.address!,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: text.bodyMedium,
                      ),
                    ),
                  ],
                ),
              ],
              if (hasActions) ...[
                const SizedBox(height: ForestSpacing.lg),
                Row(
                  children: [
                    if (secondaryActionLabel != null)
                      Expanded(
                        child: ForestButton(
                          label: secondaryActionLabel!,
                          variant: ForestButtonVariant.secondary,
                          size: ForestButtonSize.small,
                          onPressed: onSecondaryAction,
                        ),
                      ),
                    if (secondaryActionLabel != null &&
                        primaryActionLabel != null)
                      const SizedBox(width: ForestSpacing.sm),
                    if (primaryActionLabel != null)
                      Expanded(
                        child: ForestButton(
                          label: primaryActionLabel!,
                          size: ForestButtonSize.small,
                          onPressed: onPrimaryAction,
                        ),
                      ),
                  ],
                ),
              ],
            ],
          ),
        ),
      ),
    );
  }
}
