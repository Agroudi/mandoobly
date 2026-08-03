import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../../../core/data/mock_data.dart';
import '../../../../core/models/property.dart';
import '../../../../core/widgets/widgets.dart';
import '../../../../routing/app_routes.dart';
import '../../../../theme/forest_theme.dart';

class PropertyDetailScreen extends StatelessWidget {
  const PropertyDetailScreen({super.key, required this.propertyId});

  final String propertyId;

  Property? get _property {
    final all = [...MockData.luxuryCollection, ...MockData.latestListings];
    return all.where((p) => p.id == propertyId).firstOrNull;
  }

  @override
  Widget build(BuildContext context) {
    final text = Theme.of(context).textTheme;
    final property = _property;

    if (property == null) {
      return AppScaffold(
        title: 'Property',
        body: EmptyState(
          icon: Icons.search_off_rounded,
          title: 'Property unavailable',
          message: 'This listing may have been sold or withdrawn.',
          actionLabel: 'Back to Real Estate',
          onAction: () => context.go(AppRoutes.realEstate),
        ),
      );
    }

    return Scaffold(
      backgroundColor: ForestColors.background,
      body: CustomScrollView(
        slivers: [
          SliverAppBar(
            expandedHeight: 360,
            pinned: true,
            backgroundColor: ForestColors.background,
            flexibleSpace: FlexibleSpaceBar(
              background: Hero(
                tag: 'property-${property.id}',
                child: NetworkPhoto(url: property.imageUrl),
              ),
            ),
          ),
          SliverPadding(
            padding: const EdgeInsets.fromLTRB(
              ForestSpacing.gutter,
              ForestSpacing.gutter,
              ForestSpacing.gutter,
              ForestSpacing.section,
            ),
            sliver: SliverList.list(
              children: [
                Row(
                  children: [
                    if (property.isLuxury)
                      const MintPillBadge(
                        label: 'Verified',
                        icon: Icons.verified_rounded,
                        dense: true,
                      ),
                    const Spacer(),
                    if (property.rating != null)
                      RatingChip(rating: property.rating!),
                  ],
                ),
                const SizedBox(height: ForestSpacing.md),
                Text(property.title, style: text.displayMedium),
                const SizedBox(height: ForestSpacing.xs),
                Row(
                  children: [
                    const Icon(Icons.place_outlined,
                        size: 15, color: ForestColors.textSecondary),
                    const SizedBox(width: ForestSpacing.xs),
                    Expanded(
                      child: Text(property.location, style: text.bodyMedium),
                    ),
                  ],
                ),
                const SizedBox(height: ForestSpacing.lg),
                Text(property.price, style: text.displayLarge),
                const SizedBox(height: ForestSpacing.section),

                Row(
                  children: [
                    Expanded(
                      child: StatCard(
                        label: 'Bedrooms',
                        value: '${property.bedrooms}',
                        icon: Icons.bed_outlined,
                      ),
                    ),
                    const SizedBox(width: ForestSpacing.md),
                    Expanded(
                      child: StatCard(
                        label: 'Bathrooms',
                        value: '${property.bathrooms}',
                        icon: Icons.bathtub_outlined,
                      ),
                    ),
                    const SizedBox(width: ForestSpacing.md),
                    Expanded(
                      child: StatCard(
                        label: 'Sq ft',
                        value: '${property.areaSqFt}',
                        icon: Icons.square_foot_rounded,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: ForestSpacing.section),

                if (property.amenities.isNotEmpty) ...[
                  SectionCard(
                    title: 'Amenities',
                    children: [
                      Wrap(
                        spacing: ForestSpacing.sm,
                        runSpacing: ForestSpacing.sm,
                        children: [
                          for (final amenity in property.amenities)
                            MintPillBadge(
                              label: amenity,
                              tone: MintPillTone.outline,
                            ),
                        ],
                      ),
                    ],
                  ),
                  const SizedBox(height: ForestSpacing.gutter),
                ],

                SectionCard(
                  title: 'About this property',
                  children: [
                    Text(
                      'Set within a protected forest reserve, this residence '
                      'balances architectural restraint with generous natural '
                      'light. Materials were selected for longevity — quarried '
                      'stone, untreated timber and hand-finished brass.',
                      style: text.bodyLarge,
                    ),
                  ],
                ),
                const SizedBox(height: ForestSpacing.gutter),

                if (property.agentName != null)
                  SectionCard(
                    title: 'Listing agent',
                    children: [
                      Row(
                        children: [
                          if (property.agentAvatar != null)
                            ClipOval(
                              child: NetworkPhoto(
                                url: property.agentAvatar!,
                                width: 48,
                                height: 48,
                              ),
                            ),
                          const SizedBox(width: ForestSpacing.md),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                Text(property.agentName!,
                                    style: text.titleMedium),
                                Text('Listing Agent', style: text.bodySmall),
                              ],
                            ),
                          ),
                          const VerifiedBadge(),
                        ],
                      ),
                    ],
                  ),
                const SizedBox(height: ForestSpacing.section),

                Row(
                  children: [
                    Expanded(
                      child: ForestButton(
                        label: 'Message',
                        icon: Icons.chat_bubble_outline_rounded,
                        variant: ForestButtonVariant.secondary,
                        onPressed: () => context.go(AppRoutes.chat),
                      ),
                    ),
                    const SizedBox(width: ForestSpacing.md),
                    Expanded(
                      flex: 2,
                      child: ForestButton(
                        label: 'Book a viewing',
                        onPressed: () {},
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
