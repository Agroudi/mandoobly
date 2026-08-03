import 'package:flutter/material.dart';
import 'package:shimmer/shimmer.dart';

import '../../theme/forest_theme.dart';

/// Shimmering placeholder block used while content loads.
class SkeletonShimmer extends StatelessWidget {
  const SkeletonShimmer({
    super.key,
    this.width,
    this.height = 16,
    this.radius = ForestRadii.small,
  });

  /// Convenience for a full-width text line.
  const SkeletonShimmer.line({super.key, this.width, this.height = 12})
      : radius = 4;

  /// Convenience for a card-shaped block.
  const SkeletonShimmer.block({super.key, this.width, required this.height})
      : radius = ForestRadii.card;

  final double? width;
  final double height;
  final double radius;

  @override
  Widget build(BuildContext context) {
    return Shimmer.fromColors(
      baseColor: ForestColors.surfaceTile,
      highlightColor: ForestColors.surfaceMuted,
      child: Container(
        width: width,
        height: height,
        decoration: BoxDecoration(
          color: ForestColors.surfaceTile,
          borderRadius: BorderRadius.circular(radius),
        ),
      ),
    );
  }
}

/// Skeleton stand-in matching the proportions of a [ListingCard].
class ListingCardSkeleton extends StatelessWidget {
  const ListingCardSkeleton({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: ForestColors.cardWhite,
        borderRadius: ForestRadii.brCard,
        border: Border.all(color: ForestColors.borderHairline),
      ),
      clipBehavior: Clip.antiAlias,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const SkeletonShimmer(height: 176, radius: 0),
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 22, 16, 16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: const [
                SkeletonShimmer.line(width: 48, height: 10),
                SizedBox(height: ForestSpacing.sm),
                SkeletonShimmer.line(width: 120),
                SizedBox(height: ForestSpacing.sm),
                SkeletonShimmer(width: 80, height: 20, radius: 6),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
