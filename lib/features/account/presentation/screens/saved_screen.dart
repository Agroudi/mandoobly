import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../../../core/data/mock_data.dart';
import '../../../../core/widgets/widgets.dart';
import '../../../../routing/app_routes.dart';
import '../../../../theme/forest_theme.dart';

/// Saved marketplace items and properties.
class SavedScreen extends StatefulWidget {
  const SavedScreen({super.key});

  @override
  State<SavedScreen> createState() => _SavedScreenState();
}

class _SavedScreenState extends State<SavedScreen> {
  // Everything starts saved on this screen; unsaving removes the entry.
  late final Set<String> _savedListings = {
    for (final l in MockData.featuredListings) l.id,
  };
  late final Set<String> _savedProperties = {
    for (final p in MockData.latestListings) p.id,
  };

  @override
  Widget build(BuildContext context) {
    final listings = MockData.featuredListings
        .where((l) => _savedListings.contains(l.id))
        .toList();
    final properties = MockData.latestListings
        .where((p) => _savedProperties.contains(p.id))
        .toList();
    final isEmpty = listings.isEmpty && properties.isEmpty;

    return AppScaffold(
      title: 'Saved',
      padded: false,
      body: isEmpty
          ? EmptyState(
              icon: Icons.favorite_border_rounded,
              title: 'Nothing saved yet',
              message:
                  'Tap the heart on any listing to keep it here for later.',
              actionLabel: 'Browse the marketplace',
              onAction: () => context.go(AppRoutes.home),
            )
          : ListView(
              padding: const EdgeInsets.fromLTRB(
                ForestSpacing.gutter,
                0,
                ForestSpacing.gutter,
                ForestSpacing.section,
              ),
              children: [
                if (properties.isNotEmpty) ...[
                  Text(
                    'Properties',
                    style: Theme.of(context).textTheme.headlineSmall,
                  ),
                  const SizedBox(height: ForestSpacing.lg),
                  for (final property in properties) ...[
                    PropertyCard(
                      property: property.copyWith(isSaved: true),
                      onTap: () =>
                          context.push(AppRoutes.propertyDetail(property.id)),
                      onSaveToggled: () =>
                          setState(() => _savedProperties.remove(property.id)),
                    ),
                    const SizedBox(height: ForestSpacing.xl),
                  ],
                ],
                if (listings.isNotEmpty) ...[
                  Text(
                    'Marketplace',
                    style: Theme.of(context).textTheme.headlineSmall,
                  ),
                  const SizedBox(height: ForestSpacing.lg),
                  GridView.builder(
                    shrinkWrap: true,
                    physics: const NeverScrollableScrollPhysics(),
                    gridDelegate:
                        const SliverGridDelegateWithMaxCrossAxisExtent(
                      maxCrossAxisExtent: 220,
                      mainAxisSpacing: ForestSpacing.lg,
                      crossAxisSpacing: ForestSpacing.lg,
                      childAspectRatio: 0.53,
                    ),
                    itemCount: listings.length,
                    itemBuilder: (context, i) {
                      final listing = listings[i];
                      return ListingCard(
                        listing: listing.copyWith(isSaved: true),
                        onTap: () =>
                            context.push(AppRoutes.listingDetail(listing.id)),
                        onSaveToggled: () =>
                            setState(() => _savedListings.remove(listing.id)),
                      );
                    },
                  ),
                ],
              ],
            ),
    );
  }
}
