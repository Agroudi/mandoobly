import 'package:flutter/material.dart';

import '../../theme/forest_theme.dart';

/// Price display with an optional cadence suffix and struck-through original.
class PriceTag extends StatelessWidget {
  const PriceTag({
    super.key,
    required this.price,
    this.period,
    this.originalPrice,
    this.size = 18,
    this.color = ForestColors.textPrimary,
  });

  final String price;

  /// e.g. `/night`, `/hr`, `/month`.
  final String? period;
  final String? originalPrice;
  final double size;
  final Color color;

  @override
  Widget build(BuildContext context) {
    final text = Theme.of(context).textTheme;

    return Row(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.baseline,
      textBaseline: TextBaseline.alphabetic,
      children: [
        Flexible(
          child: Text(
            price,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: text.titleLarge?.copyWith(
              fontSize: size,
              fontWeight: FontWeight.w400,
              color: color,
            ),
          ),
        ),
        if (period != null)
          Text(
            period!,
            style: text.bodySmall?.copyWith(
              color: ForestColors.textSecondary,
              letterSpacing: 0,
            ),
          ),
        if (originalPrice != null) ...[
          const SizedBox(width: ForestSpacing.sm),
          Text(
            originalPrice!,
            style: text.bodySmall?.copyWith(
              color: ForestColors.mutedGrey,
              decoration: TextDecoration.lineThrough,
              letterSpacing: 0,
            ),
          ),
        ],
      ],
    );
  }
}
