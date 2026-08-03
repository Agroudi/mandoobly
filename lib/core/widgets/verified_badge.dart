import 'package:flutter/material.dart';

import '../../theme/forest_theme.dart';

/// Trust marker shown beside provider and listing names.
class VerifiedBadge extends StatelessWidget {
  const VerifiedBadge({
    super.key,
    this.label = 'Verified',
    this.compact = false,
  });

  /// Icon-only variant for tight card headers.
  const VerifiedBadge.icon({super.key})
      : label = 'Verified',
        compact = true;

  final String label;
  final bool compact;

  @override
  Widget build(BuildContext context) {
    if (compact) {
      return Semantics(
        label: 'Verified',
        child: Container(
          width: 18,
          height: 18,
          decoration: const BoxDecoration(
            color: ForestColors.verified,
            shape: BoxShape.circle,
          ),
          child: const Icon(Icons.check_rounded, size: 12, color: Colors.white),
        ),
      );
    }

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
      decoration: BoxDecoration(
        color: ForestColors.verified.withValues(alpha: 0.10),
        borderRadius: ForestRadii.brPill,
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          const Icon(Icons.verified_rounded,
              size: 13, color: ForestColors.verified),
          const SizedBox(width: ForestSpacing.xs),
          Text(
            label,
            style: Theme.of(context).textTheme.labelMedium?.copyWith(
                  color: ForestColors.verified,
                  fontWeight: FontWeight.w700,
                ),
          ),
        ],
      ),
    );
  }
}
