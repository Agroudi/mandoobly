import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../../../core/data/mock_data.dart';
import '../../../../core/widgets/widgets.dart';
import '../../../../routing/app_routes.dart';
import '../../../../theme/forest_theme.dart';

/// Outward-facing profile as seen by other members.
class PublicProfileScreen extends StatelessWidget {
  const PublicProfileScreen({super.key, required this.userId});

  final String userId;

  @override
  Widget build(BuildContext context) {
    final user = MockData.currentUser;
    final text = Theme.of(context).textTheme;

    return AppScaffold(
      title: 'Public Profile',
      actions: [
        IconButton(
          icon: const Icon(Icons.share_outlined),
          tooltip: 'Share profile',
          onPressed: () {},
        ),
      ],
      padded: false,
      body: ListView(
        padding: const EdgeInsets.fromLTRB(
          ForestSpacing.gutter,
          0,
          ForestSpacing.gutter,
          ForestSpacing.section,
        ),
        children: [
          Container(
            padding: const EdgeInsets.all(ForestSpacing.gutter),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(ForestRadii.sheet),
              gradient: const LinearGradient(
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
                colors: [ForestColors.forestAccent, ForestColors.forestMid],
              ),
            ),
            child: Column(
              children: [
                AvatarWithEdit(
                  imageUrl: user.avatarUrl,
                  size: 88,
                  isVerified: user.isVerified,
                  ringColor: ForestColors.mint,
                ),
                const SizedBox(height: ForestSpacing.md),
                Text(
                  user.fullName,
                  style: text.headlineMedium?.copyWith(color: Colors.white),
                ),
                const SizedBox(height: ForestSpacing.xs),
                Text(
                  user.location,
                  style: text.bodyMedium?.copyWith(color: ForestColors.mint),
                ),
                const SizedBox(height: ForestSpacing.lg),
                Row(
                  children: [
                    Expanded(
                      child: _HeroStat(
                          value: '${user.listingCount}', label: 'Listings'),
                    ),
                    Expanded(
                      child: _HeroStat(
                          value: user.rating.toStringAsFixed(1),
                          label: 'Rating'),
                    ),
                    Expanded(
                      child: _HeroStat(
                          value: '${user.reviewCount}', label: 'Reviews'),
                    ),
                  ],
                ),
              ],
            ),
          ),
          const SizedBox(height: ForestSpacing.gutter),
          Row(
            children: [
              Expanded(
                child: ForestButton(
                  label: 'Message',
                  icon: Icons.chat_bubble_outline_rounded,
                  size: ForestButtonSize.medium,
                  onPressed: () => context.go(AppRoutes.chat),
                ),
              ),
              const SizedBox(width: ForestSpacing.md),
              Expanded(
                child: ForestButton(
                  label: 'Follow',
                  variant: ForestButtonVariant.secondary,
                  size: ForestButtonSize.medium,
                  onPressed: () {},
                ),
              ),
            ],
          ),
          const SizedBox(height: ForestSpacing.section),

          if (user.bio != null) ...[
            SectionCard(
              title: 'About',
              children: [Text(user.bio!, style: text.bodyLarge)],
            ),
            const SizedBox(height: ForestSpacing.gutter),
          ],

          SectionHeader(
            title: 'Active listings',
            actionLabel: 'View all',
            onAction: () => context.push(AppRoutes.myListings),
          ),
          const SizedBox(height: ForestSpacing.lg),
          GridView.builder(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            gridDelegate: const SliverGridDelegateWithMaxCrossAxisExtent(
              maxCrossAxisExtent: 220,
              mainAxisSpacing: ForestSpacing.lg,
              crossAxisSpacing: ForestSpacing.lg,
              childAspectRatio: 0.53,
            ),
            itemCount: MockData.featuredListings.length,
            itemBuilder: (context, i) {
              final listing = MockData.featuredListings[i];
              return ListingCard(
                listing: listing,
                onTap: () => context.push(AppRoutes.listingDetail(listing.id)),
              );
            },
          ),
        ],
      ),
    );
  }
}

class _HeroStat extends StatelessWidget {
  const _HeroStat({required this.value, required this.label});

  final String value;
  final String label;

  @override
  Widget build(BuildContext context) {
    final text = Theme.of(context).textTheme;

    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Text(
          value,
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
          style: text.headlineLarge?.copyWith(color: Colors.white),
        ),
        Text(
          label,
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
          style: text.bodySmall?.copyWith(color: ForestColors.mint),
        ),
      ],
    );
  }
}
