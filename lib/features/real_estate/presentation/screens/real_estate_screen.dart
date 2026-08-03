import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../../../core/data/mock_data.dart';
import '../../../../core/models/property.dart';
import '../../../../core/widgets/widgets.dart';
import '../../../../routing/app_routes.dart';
import '../../../../theme/forest_theme.dart';

/// Real Estate Hub — hero search, curated collection, map preview, listings.
class RealEstateScreen extends StatefulWidget {
  const RealEstateScreen({super.key});

  @override
  State<RealEstateScreen> createState() => _RealEstateScreenState();
}

class _RealEstateScreenState extends State<RealEstateScreen> {
  final _savedIds = <String>{};

  void _toggleSaved(String id) => setState(() {
        if (!_savedIds.remove(id)) _savedIds.add(id);
      });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: ForestColors.background,
      body: CustomScrollView(
        slivers: [
          SliverToBoxAdapter(
            child: SafeArea(
              bottom: false,
              child: Padding(
                padding: const EdgeInsets.fromLTRB(
                  ForestSpacing.gutter,
                  ForestSpacing.xl,
                  ForestSpacing.gutter,
                  0,
                ),
                child: const _Hero(),
              ),
            ),
          ),
          const SliverToBoxAdapter(child: SizedBox(height: ForestSpacing.section)),

          // Curated luxury collection
          SliverPadding(
            padding: ForestSpacing.gutterH,
            sliver: SliverToBoxAdapter(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('CURATED',
                      style: Theme.of(context).textTheme.labelSmall),
                  const SizedBox(height: ForestSpacing.xs),
                  SectionHeader(
                    title: 'Luxury Collection',
                    actionLabel: 'View All',
                    onAction: () => context.push(AppRoutes.search),
                  ),
                ],
              ),
            ),
          ),
          const SliverToBoxAdapter(child: SizedBox(height: ForestSpacing.lg)),
          SliverToBoxAdapter(
            child: SizedBox(
              height: 420,
              child: ListView.separated(
                scrollDirection: Axis.horizontal,
                padding: ForestSpacing.gutterH,
                itemCount: MockData.luxuryCollection.length,
                separatorBuilder: (_, _) =>
                    const SizedBox(width: ForestSpacing.lg),
                itemBuilder: (context, i) {
                  final property = MockData.luxuryCollection[i];
                  return _CollectionCard(
                    property: property,
                    onTap: () =>
                        context.push(AppRoutes.propertyDetail(property.id)),
                  );
                },
              ),
            ),
          ),

          const SliverToBoxAdapter(child: SizedBox(height: ForestSpacing.section)),
          SliverPadding(
            padding: ForestSpacing.gutterH,
            sliver: const SliverToBoxAdapter(child: _MapPreview()),
          ),

          const SliverToBoxAdapter(child: SizedBox(height: ForestSpacing.section)),
          SliverPadding(
            padding: ForestSpacing.gutterH,
            sliver: SliverToBoxAdapter(
              child: SectionHeader(
                title: 'Latest Listings',
                actionLabel: 'Show Map',
                onAction: () {},
              ),
            ),
          ),
          const SliverToBoxAdapter(child: SizedBox(height: ForestSpacing.lg)),
          SliverPadding(
            padding: ForestSpacing.gutterH,
            sliver: SliverList.separated(
              itemCount: MockData.latestListings.length,
              separatorBuilder: (_, _) =>
                  const SizedBox(height: ForestSpacing.xl),
              itemBuilder: (context, i) {
                final property = MockData.latestListings[i];
                return PropertyCard(
                  property: property.copyWith(
                    isSaved: _savedIds.contains(property.id),
                  ),
                  onTap: () =>
                      context.push(AppRoutes.propertyDetail(property.id)),
                  onSaveToggled: () => _toggleSaved(property.id),
                );
              },
            ),
          ),
          const SliverToBoxAdapter(child: SizedBox(height: 120)),
        ],
      ),
    );
  }
}

/// 480pt hero with an overlaid headline and search affordances.
class _Hero extends StatelessWidget {
  const _Hero();

  @override
  Widget build(BuildContext context) {
    final text = Theme.of(context).textTheme;

    return ClipRRect(
      borderRadius: BorderRadius.circular(ForestRadii.sheet),
      child: SizedBox(
        height: 480,
        child: Stack(
          fit: StackFit.expand,
          children: [
            const NetworkPhoto(url: 'assets/images/real_estate_hub_01.png'),
            // Scrim keeps the headline legible over photography.
            DecoratedBox(
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                  colors: [
                    ForestColors.primary.withValues(alpha: 0.15),
                    ForestColors.primary.withValues(alpha: 0.75),
                  ],
                ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(ForestSpacing.xl),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisAlignment: MainAxisAlignment.end,
                children: [
                  Text(
                    'Find your sanctuary in\nthe heart of nature.',
                    style: text.displayMedium?.copyWith(color: Colors.white),
                  ),
                  const SizedBox(height: ForestSpacing.gutter),
                  const _HeroSearch(),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _HeroSearch extends StatelessWidget {
  const _HeroSearch();

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Container(
          height: 50,
          padding: const EdgeInsets.symmetric(horizontal: ForestSpacing.lg),
          decoration: BoxDecoration(
            color: ForestColors.cardWhite,
            borderRadius: ForestRadii.brPill,
          ),
          child: Row(
            children: [
              const Icon(Icons.search_rounded,
                  size: 18, color: ForestColors.textTertiary),
              const SizedBox(width: ForestSpacing.md),
              Expanded(
                child: TextField(
                  decoration: InputDecoration(
                    hintText: 'Search city, neighborhood, or ZIP...',
                    hintStyle: Theme.of(context)
                        .textTheme
                        .bodyLarge
                        ?.copyWith(color: ForestColors.mutedGrey),
                    border: InputBorder.none,
                    enabledBorder: InputBorder.none,
                    focusedBorder: InputBorder.none,
                    filled: false,
                    isDense: true,
                    contentPadding: EdgeInsets.zero,
                  ),
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: ForestSpacing.md),
        Row(
          children: [
            Expanded(
              child: ForestButton(
                label: 'Filters',
                icon: Icons.tune_rounded,
                variant: ForestButtonVariant.mint,
                size: ForestButtonSize.medium,
                onPressed: () => _showFilters(context),
              ),
            ),
            const SizedBox(width: ForestSpacing.md),
            Expanded(
              child: ForestButton(
                label: 'Search',
                size: ForestButtonSize.medium,
                onPressed: () => context.push(AppRoutes.search),
              ),
            ),
          ],
        ),
      ],
    );
  }

  void _showFilters(BuildContext context) {
    BottomSheetSelector.show<String>(
      context,
      title: 'Property type',
      initialValue: 'any',
      options: const [
        SelectorOption(value: 'any', label: 'Any type'),
        SelectorOption(
            value: 'townhouse', label: 'Townhouse', subtitle: '18 available'),
        SelectorOption(
            value: 'detached', label: 'Detached', subtitle: '24 available'),
        SelectorOption(
            value: 'penthouse', label: 'Penthouse', subtitle: '7 available'),
      ],
    );
  }
}

/// Tall portrait card used in the horizontal luxury rail.
class _CollectionCard extends StatelessWidget {
  const _CollectionCard({required this.property, this.onTap});

  final Property property;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final text = Theme.of(context).textTheme;

    return Semantics(
      button: true,
      label: '${property.title}, ${property.price}',
      excludeSemantics: true,
      child: GestureDetector(
        onTap: onTap,
        child: SizedBox(
          width: 300,
          child: ClipRRect(
            borderRadius: ForestRadii.brCard,
            child: Stack(
              fit: StackFit.expand,
              children: [
                NetworkPhoto(url: property.imageUrl),
                DecoratedBox(
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      begin: Alignment.topCenter,
                      end: Alignment.bottomCenter,
                      colors: [
                        Colors.transparent,
                        ForestColors.primary.withValues(alpha: 0.85),
                      ],
                    ),
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.all(ForestSpacing.gutter),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      if (property.badge != null)
                        MintPillBadge(
                          label: property.badge!,
                          tone: MintPillTone.glass,
                          uppercase: true,
                          dense: true,
                        ),
                      const Spacer(),
                      Text(
                        property.title,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: text.headlineMedium?.copyWith(
                          color: Colors.white,
                        ),
                      ),
                      const SizedBox(height: ForestSpacing.xs),
                      Text(
                        property.location,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: text.bodyMedium?.copyWith(
                          color: Colors.white.withValues(alpha: 0.80),
                        ),
                      ),
                      const SizedBox(height: ForestSpacing.sm),
                      Text(
                        property.price,
                        style: text.headlineLarge?.copyWith(
                          color: Colors.white,
                        ),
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
}

/// "Explore by Location" panel with a static map still and area chips.
class _MapPreview extends StatelessWidget {
  const _MapPreview();

  @override
  Widget build(BuildContext context) {
    final text = Theme.of(context).textTheme;

    return Container(
      padding: const EdgeInsets.all(ForestSpacing.xl),
      decoration: BoxDecoration(
        color: ForestColors.background,
        borderRadius: BorderRadius.circular(ForestRadii.sheet),
        border: Border.all(color: ForestColors.borderStrongAlpha),
        boxShadow: ForestShadows.card,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text('Explore by Location', style: text.headlineSmall),
          const SizedBox(height: ForestSpacing.sm),
          Text(
            'Discover properties in the most prestigious neighborhoods near '
            'the forest reserve.',
            style: text.bodyMedium,
          ),
          const SizedBox(height: ForestSpacing.gutter),
          ClipRRect(
            borderRadius: ForestRadii.brTile,
            child: SizedBox(
              height: 200,
              width: double.infinity,
              child: Stack(
                fit: StackFit.expand,
                children: [
                  const NetworkPhoto(
                      url: 'assets/images/real_estate_hub_05.png'),
                  Center(
                    child: GlassPanel(
                      color: Colors.white.withValues(alpha: 0.85),
                      padding: const EdgeInsets.symmetric(
                          horizontal: 20, vertical: 10),
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          const Icon(Icons.open_in_full_rounded,
                              size: 15, color: ForestColors.primary),
                          const SizedBox(width: ForestSpacing.sm),
                          Text('Expand Map', style: text.titleSmall),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: ForestSpacing.gutter),
          Wrap(
            spacing: ForestSpacing.sm,
            runSpacing: ForestSpacing.sm,
            children: [
              for (final area in MockData.neighbourhoods)
                MintPillBadge(label: area, tone: MintPillTone.outline),
            ],
          ),
        ],
      ),
    );
  }
}
