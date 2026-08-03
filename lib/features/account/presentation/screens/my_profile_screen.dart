import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../../../core/data/mock_data.dart';
import '../../../../core/widgets/widgets.dart';
import '../../../../routing/app_routes.dart';
import '../../../../theme/forest_theme.dart';

/// Account hub — the destination the Profile entry point opens.
class MyProfileScreen extends StatelessWidget {
  const MyProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final user = MockData.currentUser;
    final text = Theme.of(context).textTheme;

    return AppScaffold(
      title: 'My Profile',
      actions: [
        IconButton(
          icon: const Icon(Icons.settings_outlined),
          tooltip: 'Settings',
          onPressed: () => context.push(AppRoutes.settings),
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
          // Identity
          Center(
            child: Column(
              children: [
                AvatarWithEdit(
                  imageUrl: user.avatarUrl,
                  isVerified: user.isVerified,
                  size: 104,
                ),
                const SizedBox(height: ForestSpacing.lg),
                Text(user.fullName, style: text.displayMedium),
                const SizedBox(height: ForestSpacing.xs),
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    const Icon(Icons.place_outlined,
                        size: 14, color: ForestColors.textSecondary),
                    const SizedBox(width: ForestSpacing.xs),
                    Text(user.location, style: text.bodyMedium),
                  ],
                ),
                const SizedBox(height: ForestSpacing.md),
                Wrap(
                  spacing: ForestSpacing.sm,
                  children: [
                    if (user.isVerified) const VerifiedBadge(),
                    MintPillBadge(
                      label: 'Member since ${user.memberSince}',
                      tone: MintPillTone.outline,
                    ),
                  ],
                ),
                const SizedBox(height: ForestSpacing.lg),
                ForestButton(
                  label: 'Edit profile',
                  icon: Icons.edit_outlined,
                  variant: ForestButtonVariant.secondary,
                  size: ForestButtonSize.medium,
                  expanded: false,
                  onPressed: () => context.push(AppRoutes.editProfile),
                ),
              ],
            ),
          ),
          const SizedBox(height: ForestSpacing.section),

          // Key metrics
          Row(
            children: [
              Expanded(
                child: StatCard(
                  label: 'Listings',
                  value: '${user.listingCount}',
                  icon: Icons.sell_outlined,
                  onTap: () => context.push(AppRoutes.myListings),
                ),
              ),
              const SizedBox(width: ForestSpacing.md),
              Expanded(
                child: StatCard(
                  label: 'Saved',
                  value: '${user.savedCount}',
                  icon: Icons.favorite_border_rounded,
                  onTap: () => context.push(AppRoutes.saved),
                ),
              ),
              const SizedBox(width: ForestSpacing.md),
              Expanded(
                child: StatCard(
                  label: 'Rating',
                  value: user.rating.toStringAsFixed(1),
                  icon: Icons.star_border_rounded,
                  emphasised: true,
                ),
              ),
            ],
          ),
          const SizedBox(height: ForestSpacing.section),

          SectionCard(
            title: 'Selling',
            children: [
              ForestListTile(
                icon: Icons.sell_outlined,
                title: 'My listings',
                subtitle: '${user.listingCount} active',
                onTap: () => context.push(AppRoutes.myListings),
              ),
              ForestListTile(
                icon: Icons.favorite_border_rounded,
                title: 'Saved items',
                subtitle: '${user.savedCount} saved',
                onTap: () => context.push(AppRoutes.saved),
              ),
              ForestListTile(
                icon: Icons.visibility_outlined,
                title: 'View public profile',
                subtitle: 'See what buyers see',
                onTap: () => context.push(AppRoutes.publicProfile(user.id)),
              ),
            ],
          ),
          const SizedBox(height: ForestSpacing.gutter),

          SectionCard(
            title: 'Activity',
            children: [
              ForestListTile(
                icon: Icons.receipt_long_outlined,
                title: 'Orders',
                subtitle: '${MockData.orders.length} in the last 90 days',
                onTap: () => context.push(AppRoutes.orders),
              ),
              ForestListTile(
                icon: Icons.event_available_outlined,
                title: 'Bookings',
                subtitle: 'Upcoming and past services',
                onTap: () => context.push(AppRoutes.bookings),
              ),
              ForestListTile(
                icon: Icons.account_balance_wallet_outlined,
                title: 'Wallet',
                subtitle: r'$4,812.40 available',
                onTap: () => context.push(AppRoutes.wallet),
              ),
            ],
          ),
          const SizedBox(height: ForestSpacing.gutter),

          SectionCard(
            title: 'Providing services',
            children: [
              if (user.isProvider) ...[
                ForestListTile(
                  icon: Icons.dashboard_outlined,
                  title: 'Provider dashboard',
                  subtitle: 'Earnings, jobs and performance',
                  onTap: () => context.push(AppRoutes.providerDashboard),
                ),
                ForestListTile(
                  icon: Icons.calendar_month_outlined,
                  title: 'Availability',
                  subtitle: 'Set the hours you accept work',
                  onTap: () => context.push(AppRoutes.providerAvailability),
                ),
                ForestListTile(
                  icon: Icons.photo_library_outlined,
                  title: 'Portfolio',
                  subtitle: 'Showcase completed work',
                  onTap: () => context.push(AppRoutes.providerPortfolio),
                ),
              ] else
                ForestListTile(
                  icon: Icons.workspace_premium_outlined,
                  title: 'Become a provider',
                  subtitle: 'Offer services to verified members',
                  onTap: () => context.push(AppRoutes.becomeProvider),
                ),
            ],
          ),
          const SizedBox(height: ForestSpacing.gutter),

          SectionCard(
            title: 'Preferences',
            children: [
              ForestListTile(
                icon: Icons.settings_outlined,
                title: 'Settings',
                onTap: () => context.push(AppRoutes.settings),
              ),
              ForestListTile(
                icon: Icons.help_outline_rounded,
                title: 'Help & support',
                onTap: () => context.push(AppRoutes.helpSupport),
              ),
              ForestListTile(
                icon: Icons.logout_rounded,
                title: 'Sign out',
                destructive: true,
                showChevron: false,
                onTap: () => _confirmSignOut(context),
              ),
            ],
          ),
        ],
      ),
    );
  }

  void _confirmSignOut(BuildContext context) {
    showDialog<void>(
      context: context,
      builder: (dialogContext) => AlertDialog(
        title: const Text('Sign out?'),
        content: const Text(
          'You will need to sign in again to manage your listings and bookings.',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(dialogContext).pop(),
            child: const Text('Cancel'),
          ),
          TextButton(
            onPressed: () {
              Navigator.of(dialogContext).pop();
              context.go(AppRoutes.welcome);
            },
            style: TextButton.styleFrom(foregroundColor: ForestColors.danger),
            child: const Text('Sign out'),
          ),
        ],
      ),
    );
  }
}
