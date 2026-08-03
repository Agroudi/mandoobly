import 'package:flutter/material.dart';

import '../../theme/forest_theme.dart';

/// Compact metric tile — "Active Listings 12", "Rating 4.9", etc.
class StatCard extends StatelessWidget {
  const StatCard({
    super.key,
    required this.label,
    required this.value,
    this.icon,
    this.trend,
    this.trendUp = true,
    this.onTap,
    this.emphasised = false,
  });

  final String label;
  final String value;
  final IconData? icon;

  /// e.g. `+12%`.
  final String? trend;
  final bool trendUp;
  final VoidCallback? onTap;

  /// Inverts the tile to the deep forest fill.
  final bool emphasised;

  @override
  Widget build(BuildContext context) {
    final text = Theme.of(context).textTheme;
    final fg = emphasised ? Colors.white : ForestColors.textPrimary;
    final muted =
        emphasised ? ForestColors.mint : ForestColors.textSecondary;

    return Semantics(
      label: '$label: $value',
      excludeSemantics: true,
      child: Material(
        color: emphasised ? ForestColors.forestAccent : ForestColors.cardWhite,
        borderRadius: ForestRadii.brTile,
        clipBehavior: Clip.antiAlias,
        child: InkWell(
          onTap: onTap,
          child: Container(
            padding: const EdgeInsets.all(ForestSpacing.lg),
            decoration: BoxDecoration(
              borderRadius: ForestRadii.brTile,
              border: Border.all(
                color: emphasised
                    ? Colors.transparent
                    : ForestColors.borderStrongAlpha,
              ),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisSize: MainAxisSize.min,
              children: [
                if (icon != null) ...[
                  Icon(icon, size: 20, color: muted),
                  const SizedBox(height: ForestSpacing.md),
                ],
                Text(
                  value,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: text.headlineLarge
                      ?.copyWith(color: fg, letterSpacing: 0),
                ),
                const SizedBox(height: 2),
                Row(
                  children: [
                    Expanded(
                      child: Text(
                        label,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: text.bodySmall?.copyWith(color: muted),
                      ),
                    ),
                    if (trend != null)
                      Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Icon(
                            trendUp
                                ? Icons.trending_up_rounded
                                : Icons.trending_down_rounded,
                            size: 13,
                            color: trendUp
                                ? ForestColors.verified
                                : ForestColors.warning,
                          ),
                          const SizedBox(width: 2),
                          Text(
                            trend!,
                            style: text.labelSmall?.copyWith(
                              letterSpacing: 0,
                              color: trendUp
                                  ? ForestColors.verified
                                  : ForestColors.warning,
                            ),
                          ),
                        ],
                      ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
