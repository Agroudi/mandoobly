import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../../../core/data/mock_data.dart';
import '../../../../core/models/listing.dart';
import '../../../../core/widgets/widgets.dart';
import '../../../../routing/app_routes.dart';
import '../../../../theme/forest_theme.dart';

/// The member's own listings, split by lifecycle state.
class MyListingsScreen extends StatelessWidget {
  const MyListingsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 3,
      child: AppScaffold(
        title: 'My Listings',
        actions: [
          IconButton(
            icon: const Icon(Icons.add_rounded),
            tooltip: 'Create a listing',
            onPressed: () => context.push(AppRoutes.createAd),
          ),
        ],
        padded: false,
        body: Column(
          children: [
            const _Tabs(),
            Expanded(
              child: TabBarView(
                children: [
                  _ListingGrid(listings: MockData.featuredListings),
                  const _NoListings(
                    title: 'Nothing in draft',
                    message:
                        'Listings you start but do not publish appear here.',
                  ),
                  const _NoListings(
                    title: 'No sold items yet',
                    message:
                        'Once a listing sells it moves here with its final price.',
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _Tabs extends StatelessWidget {
  const _Tabs();

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: ForestSpacing.gutterH,
      child: Container(
        padding: const EdgeInsets.all(4),
        decoration: BoxDecoration(
          color: ForestColors.surfaceBanner,
          borderRadius: ForestRadii.brPill,
        ),
        child: TabBar(
          dividerColor: Colors.transparent,
          indicatorSize: TabBarIndicatorSize.tab,
          indicator: const BoxDecoration(
            color: ForestColors.primary,
            borderRadius: ForestRadii.brPill,
          ),
          labelColor: Colors.white,
          unselectedLabelColor: ForestColors.textSecondary,
          labelStyle: Theme.of(context).textTheme.titleSmall,
          tabs: const [
            Tab(text: 'Active'),
            Tab(text: 'Drafts'),
            Tab(text: 'Sold'),
          ],
        ),
      ),
    );
  }
}

class _ListingGrid extends StatelessWidget {
  const _ListingGrid({required this.listings});

  final List<Listing> listings;

  @override
  Widget build(BuildContext context) {
    return GridView.builder(
      padding: const EdgeInsets.all(ForestSpacing.gutter),
      gridDelegate: const SliverGridDelegateWithMaxCrossAxisExtent(
        maxCrossAxisExtent: 220,
        mainAxisSpacing: ForestSpacing.lg,
        crossAxisSpacing: ForestSpacing.lg,
        childAspectRatio: 0.53,
      ),
      itemCount: listings.length,
      itemBuilder: (context, i) {
        final listing = listings[i];
        return ListingCard(
          listing: listing,
          onTap: () => context.push(AppRoutes.listingDetail(listing.id)),
        );
      },
    );
  }
}

class _NoListings extends StatelessWidget {
  const _NoListings({required this.title, required this.message});

  final String title;
  final String message;

  @override
  Widget build(BuildContext context) {
    return EmptyState(
      icon: Icons.inventory_2_outlined,
      title: title,
      message: message,
      actionLabel: 'Create a listing',
      onAction: () => context.push(AppRoutes.createAd),
    );
  }
}
