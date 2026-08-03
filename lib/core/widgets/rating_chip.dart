import 'package:flutter/material.dart';

import '../../theme/forest_theme.dart';
import 'glass_panel.dart';

/// Star + score chip.
///
/// Over photography the design uses a frosted white chip ([RatingChip.glass]);
/// on solid surfaces it is a plain tinted chip.
class RatingChip extends StatelessWidget {
  const RatingChip({
    super.key,
    required this.rating,
    this.reviewCount,
    this.glass = false,
  });

  const RatingChip.glass({super.key, required this.rating, this.reviewCount})
      : glass = true;

  final double rating;
  final int? reviewCount;
  final bool glass;

  @override
  Widget build(BuildContext context) {
    final label = rating.toStringAsFixed(1);
    final semantics = reviewCount == null
        ? 'Rated $label out of 5'
        : 'Rated $label out of 5 from $reviewCount reviews';

    final content = Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Icon(Icons.star_rounded, size: 12, color: _iconColor),
        const SizedBox(width: ForestSpacing.xs),
        Text(
          label,
          style: Theme.of(context).textTheme.labelSmall?.copyWith(
                color: ForestColors.textStrong,
                letterSpacing: 0,
              ),
        ),
        if (reviewCount != null) ...[
          const SizedBox(width: 2),
          Text(
            '($reviewCount)',
            style: Theme.of(context).textTheme.labelSmall?.copyWith(
                  color: ForestColors.textSecondary,
                  fontWeight: FontWeight.w400,
                  letterSpacing: 0,
                ),
          ),
        ],
      ],
    );

    const padding = EdgeInsets.symmetric(horizontal: 8, vertical: 4);

    return Semantics(
      label: semantics,
      excludeSemantics: true,
      child: glass
          ? GlassPanel(
              borderRadius: BorderRadius.circular(ForestRadii.small),
              border: Border.all(color: Colors.white.withValues(alpha: 0.30)),
              padding: padding,
              child: content,
            )
          : Container(
              padding: padding,
              decoration: BoxDecoration(
                color: ForestColors.surfaceBanner,
                borderRadius: BorderRadius.circular(ForestRadii.small),
              ),
              child: content,
            ),
    );
  }

  Color get _iconColor => ForestColors.gold;
}
