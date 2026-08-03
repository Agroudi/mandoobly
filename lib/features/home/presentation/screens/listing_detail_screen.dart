import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../../../core/data/mock_data.dart';
import '../../../../core/widgets/widgets.dart';
import '../../../../routing/app_routes.dart';
import '../../../../theme/forest_theme.dart';

class ListingDetailScreen extends StatelessWidget {
  const ListingDetailScreen({super.key, required this.listingId});

  final String listingId;

  @override
  Widget build(BuildContext context) {
    final text = Theme.of(context).textTheme;
    final listing =
        MockData.featuredListings.where((l) => l.id == listingId).firstOrNull;

    if (listing == null) {
      return AppScaffold(
        title: 'Listing',
        body: EmptyState(
          icon: Icons.search_off_rounded,
          title: 'Listing unavailable',
          message: 'This item may have sold or been withdrawn.',
          actionLabel: 'Back to home',
          onAction: () => context.go(AppRoutes.home),
        ),
      );
    }

    return Scaffold(
      backgroundColor: ForestColors.background,
      body: CustomScrollView(
        slivers: [
          SliverAppBar(
            expandedHeight: 340,
            pinned: true,
            backgroundColor: ForestColors.background,
            leading: const _GlassBackButton(),
            actions: const [
              _GlassAction(icon: Icons.share_outlined, tooltip: 'Share'),
              SizedBox(width: ForestSpacing.sm),
              _GlassAction(
                  icon: Icons.favorite_border_rounded, tooltip: 'Save'),
              SizedBox(width: ForestSpacing.md),
            ],
            flexibleSpace: FlexibleSpaceBar(
              background: Hero(
                tag: 'listing-${listing.id}',
                child: NetworkPhoto(url: listing.imageUrl),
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
                    Text(listing.category.toUpperCase(),
                        style: text.labelSmall),
                    const Spacer(),
                    if (listing.rating != null)
                      RatingChip(rating: listing.rating!, reviewCount: 128),
                  ],
                ),
                const SizedBox(height: ForestSpacing.sm),
                Text(listing.title, style: text.displayMedium),
                const SizedBox(height: ForestSpacing.xs),
                if (listing.location != null)
                  Row(
                    children: [
                      const Icon(Icons.place_outlined,
                          size: 15, color: ForestColors.textSecondary),
                      const SizedBox(width: ForestSpacing.xs),
                      Text(listing.location!, style: text.bodyMedium),
                    ],
                  ),
                const SizedBox(height: ForestSpacing.lg),
                PriceTag(price: listing.price, size: 32),
                const SizedBox(height: ForestSpacing.section),

                if (listing.specs.isNotEmpty) ...[
                  SectionCard(
                    title: 'Specification',
                    children: [
                      for (final spec in listing.specs.entries)
                        Padding(
                          padding: const EdgeInsets.symmetric(vertical: 6),
                          child: Row(
                            children: [
                              Expanded(
                                child: Text(
                                  spec.key[0].toUpperCase() +
                                      spec.key.substring(1),
                                  style: text.bodyMedium,
                                ),
                              ),
                              Text(spec.value, style: text.titleSmall),
                            ],
                          ),
                        ),
                    ],
                  ),
                  const SizedBox(height: ForestSpacing.gutter),
                ],

                SectionCard(
                  title: 'About this item',
                  children: [
                    Text(
                      'Presented in exceptional order and inspected by our '
                      'certified partners. Every detail — from provenance to '
                      'condition — is documented before a listing goes live, '
                      'so you know exactly what you are buying.',
                      style: text.bodyLarge,
                    ),
                  ],
                ),
                const SizedBox(height: ForestSpacing.gutter),

                SectionCard(
                  title: 'Seller',
                  children: [
                    ForestListTile(
                      icon: Icons.storefront_rounded,
                      title: 'Mandobly Verified Partner',
                      subtitle: 'Member since 2019 · 4.9 rating',
                      onTap: () => context
                          .push(AppRoutes.publicProfile(MockData.currentUser.id)),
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
                        label: 'Make an offer',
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

class _GlassBackButton extends StatelessWidget {
  const _GlassBackButton();

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(ForestSpacing.sm),
      child: GlassPanel(
        child: InkWell(
          onTap: () => context.pop(),
          customBorder: const CircleBorder(),
          child: const SizedBox(
            width: 40,
            height: 40,
            child: Icon(Icons.arrow_back_ios_new_rounded,
                size: 17, color: ForestColors.primary),
          ),
        ),
      ),
    );
  }
}

class _GlassAction extends StatelessWidget {
  const _GlassAction({required this.icon, required this.tooltip});

  final IconData icon;
  final String tooltip;

  @override
  Widget build(BuildContext context) {
    return Semantics(
      button: true,
      label: tooltip,
      child: GlassPanel(
        child: InkWell(
          onTap: () {},
          customBorder: const CircleBorder(),
          child: SizedBox(
            width: 40,
            height: 40,
            child: Icon(icon, size: 18, color: ForestColors.primary),
          ),
        ),
      ),
    );
  }
}
