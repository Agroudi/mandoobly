import 'package:flutter/material.dart';

import '../../theme/forest_theme.dart';
import '../models/listing.dart';
import 'favourite_button.dart';
import 'network_photo.dart';
import 'price_tag.dart';
import 'rating_chip.dart';

/// Marketplace product card.
///
/// Matches the Figma "Card 1: Villa" geometry — 24-radius white card, 176pt
/// image, a 22pt content inset, and a hairline-separated specification row.
class ListingCard extends StatelessWidget {
  const ListingCard({
    super.key,
    required this.listing,
    this.onTap,
    this.onSaveToggled,
  });

  final Listing listing;
  final VoidCallback? onTap;
  final VoidCallback? onSaveToggled;

  @override
  Widget build(BuildContext context) {
    final text = Theme.of(context).textTheme;

    return Semantics(
      button: true,
      label: '${listing.title}, ${listing.price}',
      child: Material(
        color: ForestColors.cardWhite,
        borderRadius: ForestRadii.brCard,
        clipBehavior: Clip.antiAlias,
        child: InkWell(
          onTap: onTap,
          child: DecoratedBox(
            decoration: BoxDecoration(
              borderRadius: ForestRadii.brCard,
              border: Border.all(color: ForestColors.borderHairline),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // The media fills whatever height the grid cell leaves after
                // the text block, so the card adapts to any aspect ratio
                // instead of overflowing at a fixed image height.
                Expanded(
                  child: _Media(
                    listing: listing,
                    onSaveToggled: onSaveToggled,
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.fromLTRB(16, 22, 16, 16),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Text(
                        listing.category.toUpperCase(),
                        style: text.labelSmall,
                      ),
                      const SizedBox(height: ForestSpacing.xs),
                      Text(
                        listing.title,
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                        style: text.bodyMedium
                            ?.copyWith(color: ForestColors.textStrong),
                      ),
                      const SizedBox(height: ForestSpacing.xs),
                      PriceTag(price: listing.price),
                      if (listing.specs.isNotEmpty) ...[
                        const SizedBox(height: ForestSpacing.xs),
                        _SpecRow(specs: listing.specs),
                      ],
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _Media extends StatelessWidget {
  const _Media({required this.listing, this.onSaveToggled});

  final Listing listing;
  final VoidCallback? onSaveToggled;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: double.infinity,
      child: Stack(
        fit: StackFit.expand,
        children: [
          Hero(
            tag: 'listing-${listing.id}',
            child: NetworkPhoto(url: listing.imageUrl),
          ),
          Positioned(
            top: 12,
            right: 12,
            child: FavouriteButton(
              isSaved: listing.isSaved,
              onTap: onSaveToggled,
            ),
          ),
          if (listing.badge != null)
            Positioned(
              top: 12,
              left: 12,
              child: Container(
                padding:
                    const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                decoration: BoxDecoration(
                  color: ForestColors.primary,
                  borderRadius: BorderRadius.circular(ForestRadii.small),
                ),
                child: Text(
                  listing.badge!,
                  style: Theme.of(context).textTheme.labelSmall?.copyWith(
                        color: Colors.white,
                        letterSpacing: 0,
                      ),
                ),
              ),
            ),
          if (listing.rating != null)
            Positioned(
              bottom: 12,
              left: 12,
              child: RatingChip.glass(rating: listing.rating!),
            ),
        ],
      ),
    );
  }
}

/// Hairline-topped row of compact key/value specs (`4 beds`, `210mph`, …).
class _SpecRow extends StatelessWidget {
  const _SpecRow({required this.specs});

  final Map<String, String> specs;

  static const _icons = <String, IconData>{
    'beds': Icons.bed_outlined,
    'baths': Icons.bathtub_outlined,
    'area': Icons.square_foot_rounded,
    'pool': Icons.pool_outlined,
    'fuel': Icons.bolt_rounded,
    'speed': Icons.speed_rounded,
    'audio': Icons.headphones_rounded,
    'made': Icons.handyman_outlined,
  };

  @override
  Widget build(BuildContext context) {
    final style = Theme.of(context).textTheme.labelSmall?.copyWith(
          color: ForestColors.textSecondary,
          fontWeight: FontWeight.w400,
          letterSpacing: 0,
        );

    return Container(
      padding: const EdgeInsets.only(top: 4),
      decoration: const BoxDecoration(
        border: Border(top: BorderSide(color: ForestColors.borderSubtle)),
      ),
      child: Wrap(
        spacing: ForestSpacing.sm,
        runSpacing: 2,
        children: [
          for (final entry in specs.entries)
            Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                if (_icons[entry.key] != null) ...[
                  Icon(_icons[entry.key],
                      size: 12, color: ForestColors.textSecondary),
                  const SizedBox(width: ForestSpacing.xs),
                ],
                Flexible(
                  child: Text(
                    entry.value,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: style,
                  ),
                ),
              ],
            ),
        ],
      ),
    );
  }
}
