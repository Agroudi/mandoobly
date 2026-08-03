import 'package:flutter/material.dart';

import '../../theme/forest_theme.dart';
import '../models/property.dart';
import 'favourite_button.dart';
import 'network_photo.dart';

/// Full-width real-estate listing card.
///
/// Matches the Figma "Listing Card 1" on the Real Estate Hub: 28-radius, a
/// 256pt photo, a verified pill, and a hairline-separated beds / baths / area
/// specification strip.
class PropertyCard extends StatelessWidget {
  const PropertyCard({
    super.key,
    required this.property,
    this.onTap,
    this.onSaveToggled,
  });

  final Property property;
  final VoidCallback? onTap;
  final VoidCallback? onSaveToggled;

  @override
  Widget build(BuildContext context) {
    final text = Theme.of(context).textTheme;

    return Semantics(
      button: true,
      label: '${property.title}, ${property.location}, ${property.price}',
      excludeSemantics: true,
      child: Material(
        color: ForestColors.cardWhite,
        borderRadius: BorderRadius.circular(28),
        clipBehavior: Clip.antiAlias,
        child: InkWell(
          onTap: onTap,
          child: DecoratedBox(
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(28),
              boxShadow: ForestShadows.card,
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisSize: MainAxisSize.min,
              children: [
                SizedBox(
                  height: 256,
                  width: double.infinity,
                  child: Stack(
                    fit: StackFit.expand,
                    children: [
                      Hero(
                        tag: 'property-${property.id}',
                        child: NetworkPhoto(url: property.imageUrl),
                      ),
                      Positioned(
                        top: 16,
                        right: 16,
                        child: FavouriteButton(
                          isSaved: property.isSaved,
                          onTap: onSaveToggled,
                          size: 36,
                        ),
                      ),
                      if (property.badge != null)
                        Positioned(
                          top: 16,
                          left: 16,
                          child: Container(
                            padding: const EdgeInsets.symmetric(
                                horizontal: 12, vertical: 6),
                            decoration: BoxDecoration(
                              color: ForestColors.primary,
                              borderRadius: ForestRadii.brPill,
                            ),
                            child: Text(
                              property.badge!,
                              style: text.labelSmall
                                  ?.copyWith(color: Colors.white),
                            ),
                          ),
                        ),
                    ],
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.all(ForestSpacing.xl),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Row(
                        children: [
                          if (property.isLuxury) ...[
                            _VerifiedPill(),
                            const SizedBox(width: ForestSpacing.sm),
                          ],
                          Expanded(
                            child: Text(
                              property.status,
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                              style: text.bodyLarge?.copyWith(
                                color: ForestColors.textSecondary,
                              ),
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: ForestSpacing.xs),
                      Text(
                        property.title,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: text.headlineSmall,
                      ),
                      const SizedBox(height: ForestSpacing.xs),
                      Row(
                        children: [
                          const Icon(Icons.place_outlined,
                              size: 15, color: ForestColors.textSecondary),
                          const SizedBox(width: ForestSpacing.xs),
                          Expanded(
                            child: Text(
                              property.location,
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                              style: text.bodyLarge?.copyWith(
                                color: ForestColors.textSecondary,
                              ),
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: ForestSpacing.lg),
                      Container(
                        padding: const EdgeInsets.only(top: ForestSpacing.lg),
                        decoration: const BoxDecoration(
                          border: Border(
                            top: BorderSide(color: ForestColors.borderSubtle),
                          ),
                        ),
                        // Wrap rather than Row so the three specs reflow on
                        // narrow devices instead of overflowing.
                        child: Wrap(
                          spacing: ForestSpacing.xl,
                          runSpacing: ForestSpacing.sm,
                          children: [
                            _Spec(
                              icon: Icons.bed_outlined,
                              value: '${property.bedrooms}',
                              label: 'BEDS',
                            ),
                            _Spec(
                              icon: Icons.bathtub_outlined,
                              value: '${property.bathrooms}',
                              label: 'BATHS',
                            ),
                            _Spec(
                              icon: Icons.square_foot_rounded,
                              value: _formatArea(property.areaSqFt),
                              label: 'SQFT',
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(height: ForestSpacing.lg),
                      Text(
                        property.price,
                        style: text.headlineLarge,
                      ),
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

  static String _formatArea(int sqft) {
    if (sqft < 1000) return '$sqft';
    final thousands = sqft / 1000;
    return '${thousands.toStringAsFixed(thousands.truncateToDouble() == thousands ? 0 : 1)}k';
  }
}

class _VerifiedPill extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
      decoration: BoxDecoration(
        color: ForestColors.forestAccent.withValues(alpha: 0.10),
        borderRadius: ForestRadii.brPill,
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          const Icon(Icons.verified_rounded,
              size: 12, color: ForestColors.forestAccent),
          const SizedBox(width: ForestSpacing.xs),
          Text(
            'VERIFIED',
            style: Theme.of(context).textTheme.labelSmall?.copyWith(
                  color: ForestColors.forestAccent,
                  letterSpacing: 0,
                ),
          ),
        ],
      ),
    );
  }
}

class _Spec extends StatelessWidget {
  const _Spec({required this.icon, required this.value, required this.label});

  final IconData icon;
  final String value;
  final String label;

  @override
  Widget build(BuildContext context) {
    final text = Theme.of(context).textTheme;

    return Semantics(
      label: '$value $label',
      excludeSemantics: true,
      child: Row(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Icon(icon, size: 16, color: ForestColors.textSecondary),
          const SizedBox(width: ForestSpacing.xs),
          Text(value, style: text.titleMedium),
          const SizedBox(width: ForestSpacing.xs),
          Text(
            label,
            style: text.bodySmall?.copyWith(letterSpacing: 0.6),
          ),
        ],
      ),
    );
  }
}
