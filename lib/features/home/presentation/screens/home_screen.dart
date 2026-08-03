import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

import '../../../../core/data/mock_data.dart';
import '../../../../core/models/listing.dart';
import '../../../../core/state/view_state.dart';
import '../../../../core/widgets/widgets.dart';
import '../../../../routing/app_routes.dart';
import '../../../../theme/forest_theme.dart';
import '../cubit/home_cubit.dart';
import '../widgets/home_header.dart';

enum _ViewMode { grid, list, compact }

/// Marketplace home — the app's default destination.
class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => HomeCubit()..load(),
      child: const _HomeView(),
    );
  }
}

class _HomeView extends StatefulWidget {
  const _HomeView();

  @override
  State<_HomeView> createState() => _HomeViewState();
}

class _HomeViewState extends State<_HomeView> {
  _ViewMode _mode = _ViewMode.grid;
  int _promoPage = 0;
  int _selectedCategory = -1;

  @override
  Widget build(BuildContext context) {
    final user = MockData.currentUser;

    return Scaffold(
      backgroundColor: ForestColors.background,
      extendBodyBehindAppBar: true,
      appBar: HomeHeader(
        userName: user.fullName.split(' ').first,
        location: user.location,
        avatarUrl: user.avatarUrl,
        unreadCount: 2,
        onAvatarTap: () => context.push(AppRoutes.profile),
        onNotificationsTap: () => context.push(AppRoutes.notifications),
      ),
      body: BlocBuilder<HomeCubit, ViewState<HomeFeed>>(
        builder: (context, state) {
          return RefreshIndicator(
            color: ForestColors.forestAccent,
            onRefresh: () => context.read<HomeCubit>().load(),
            child: CustomScrollView(
              slivers: [
                const SliverToBoxAdapter(child: SizedBox(height: 16)),
                SliverPadding(
                  padding: ForestSpacing.gutterH,
                  sliver: SliverList.list(
                    children: [
                      AISearchBar(
                        onSubmitted: (q) => context.push(AppRoutes.search),
                        onTap: () {},
                      ),
                      const SizedBox(height: ForestSpacing.section),
                      _PromoSlider(
                        page: _promoPage,
                        onPageChanged: (p) => setState(() => _promoPage = p),
                      ),
                      const SizedBox(height: ForestSpacing.section),
                      SectionHeader(
                        title: 'Browse Categories',
                        actionLabel: 'View All',
                        onAction: () => context.push(AppRoutes.search),
                      ),
                      const SizedBox(height: ForestSpacing.lg),
                      _CategoryRail(
                        selected: _selectedCategory,
                        onSelected: (i) => setState(
                          () => _selectedCategory = _selectedCategory == i ? -1 : i,
                        ),
                      ),
                      const SizedBox(height: ForestSpacing.section),
                      const _PartnerBanner(),
                      const SizedBox(height: ForestSpacing.section),
                      _ResultsHeader(
                        mode: _mode,
                        onModeChanged: (m) => setState(() => _mode = m),
                      ),
                      const SizedBox(height: ForestSpacing.lg),
                    ],
                  ),
                ),
                _ResultsSliver(state: state, mode: _mode),
                // Clear the floating navigation bar.
                const SliverToBoxAdapter(child: SizedBox(height: 120)),
              ],
            ),
          );
        },
      ),
    );
  }
}

class _PromoSlider extends StatefulWidget {
  const _PromoSlider({required this.page, required this.onPageChanged});

  final int page;
  final ValueChanged<int> onPageChanged;

  @override
  State<_PromoSlider> createState() => _PromoSliderState();
}

class _PromoSliderState extends State<_PromoSlider> {
  final _controller = PageController();

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 192,
      child: PageView.builder(
        controller: _controller,
        onPageChanged: widget.onPageChanged,
        itemCount: MockData.promoSlides.length,
        itemBuilder: (context, i) {
          final slide = MockData.promoSlides[i];
          return PromoHeroCard(
            eyebrow: slide.eyebrow,
            title: slide.title,
            body: slide.body,
            pageCount: MockData.promoSlides.length,
            currentPage: widget.page,
            onTap: () {},
          );
        },
      ),
    );
  }
}

class _CategoryRail extends StatelessWidget {
  const _CategoryRail({required this.selected, required this.onSelected});

  final int selected;
  final ValueChanged<int> onSelected;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 96,
      child: ListView.separated(
        scrollDirection: Axis.horizontal,
        padding: EdgeInsets.zero,
        itemCount: MockData.homeCategories.length,
        separatorBuilder: (_, _) => const SizedBox(width: ForestSpacing.lg),
        itemBuilder: (context, i) {
          final category = MockData.homeCategories[i];
          return CategoryIconTile(
            icon: category.icon,
            label: category.label,
            selected: selected == i,
            onTap: () => onSelected(i),
          );
        },
      ),
    );
  }
}

/// "Certified Premium Partners" advertisement strip.
class _PartnerBanner extends StatelessWidget {
  const _PartnerBanner();

  @override
  Widget build(BuildContext context) {
    final text = Theme.of(context).textTheme;

    return Container(
      height: 96,
      padding: const EdgeInsets.symmetric(horizontal: ForestSpacing.xl),
      decoration: BoxDecoration(
        color: ForestColors.surfaceBanner,
        borderRadius: BorderRadius.circular(ForestRadii.banner),
        border: Border.all(color: ForestColors.borderStrongAlpha),
      ),
      child: Row(
        children: [
          Container(
            width: 40,
            height: 48,
            decoration: BoxDecoration(
              color: ForestColors.forestAccent,
              borderRadius: BorderRadius.circular(ForestRadii.chip),
            ),
            child: const Icon(Icons.workspace_premium_rounded,
                size: 22, color: Colors.white),
          ),
          const SizedBox(width: ForestSpacing.lg),
          Expanded(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text('Certified Premium Partners', style: text.titleSmall),
                const SizedBox(height: 2),
                Text(
                  'Get verified inspections on every luxury vehicle listing.',
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                  style: text.bodySmall?.copyWith(letterSpacing: 0),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _ResultsHeader extends StatelessWidget {
  const _ResultsHeader({required this.mode, required this.onModeChanged});

  final _ViewMode mode;
  final ValueChanged<_ViewMode> onModeChanged;

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Expanded(
          child: Text(
            'Featured Deals',
            style: Theme.of(context).textTheme.headlineSmall,
          ),
        ),
        Container(
          padding: const EdgeInsets.all(4),
          decoration: BoxDecoration(
            color: ForestColors.surfaceBanner,
            borderRadius: ForestRadii.brPill,
            border: Border.all(color: ForestColors.borderSubtle),
          ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              _ModeButton(
                icon: Icons.grid_view_rounded,
                label: 'Grid view',
                selected: mode == _ViewMode.grid,
                onTap: () => onModeChanged(_ViewMode.grid),
              ),
              _ModeButton(
                icon: Icons.view_agenda_outlined,
                label: 'List view',
                selected: mode == _ViewMode.list,
                onTap: () => onModeChanged(_ViewMode.list),
              ),
              _ModeButton(
                icon: Icons.view_list_rounded,
                label: 'Compact view',
                selected: mode == _ViewMode.compact,
                onTap: () => onModeChanged(_ViewMode.compact),
              ),
            ],
          ),
        ),
      ],
    );
  }
}

class _ModeButton extends StatelessWidget {
  const _ModeButton({
    required this.icon,
    required this.label,
    required this.selected,
    required this.onTap,
  });

  final IconData icon;
  final String label;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Semantics(
      button: true,
      selected: selected,
      label: label,
      excludeSemantics: true,
      child: InkWell(
        onTap: onTap,
        customBorder: const CircleBorder(),
        child: AnimatedContainer(
          duration: ForestMotion.fast,
          width: 36,
          height: 36,
          decoration: BoxDecoration(
            color: selected ? ForestColors.primary : Colors.transparent,
            shape: BoxShape.circle,
            boxShadow: selected ? ForestShadows.card : null,
          ),
          child: Icon(
            icon,
            size: 14,
            color: selected ? Colors.white : ForestColors.textSecondary,
          ),
        ),
      ),
    );
  }
}

/// Renders the feed in the selected layout, including skeleton and error states.
class _ResultsSliver extends StatelessWidget {
  const _ResultsSliver({required this.state, required this.mode});

  final ViewState<HomeFeed> state;
  final _ViewMode mode;

  @override
  Widget build(BuildContext context) {
    if (state.isFailure) {
      return SliverToBoxAdapter(
        child: EmptyState.error(
          onAction: () => context.read<HomeCubit>().load(),
        ),
      );
    }

    if (state.isLoading) {
      return SliverPadding(
        padding: ForestSpacing.gutterH,
        sliver: SliverGrid.builder(
          gridDelegate: const SliverGridDelegateWithMaxCrossAxisExtent(
            maxCrossAxisExtent: 220,
            mainAxisSpacing: ForestSpacing.lg,
            crossAxisSpacing: ForestSpacing.lg,
            childAspectRatio: 0.53,
          ),
          itemCount: 4,
          itemBuilder: (_, _) => const ListingCardSkeleton(),
        ),
      );
    }

    final feed = state.data!;
    if (feed.listings.isEmpty) {
      return const SliverToBoxAdapter(
        child: EmptyState(
          icon: Icons.storefront_outlined,
          title: 'No deals right now',
          message: 'Check back shortly — new listings are curated daily.',
        ),
      );
    }

    Widget cardFor(Listing listing) => ListingCard(
          listing: listing.copyWith(
            isSaved: feed.savedIds.contains(listing.id),
          ),
          onTap: () => context.push(AppRoutes.listingDetail(listing.id)),
          onSaveToggled: () =>
              context.read<HomeCubit>().toggleSaved(listing.id),
        );

    if (mode == _ViewMode.grid) {
      return SliverPadding(
        padding: ForestSpacing.gutterH,
        sliver: SliverGrid.builder(
          gridDelegate: const SliverGridDelegateWithMaxCrossAxisExtent(
            maxCrossAxisExtent: 220,
            mainAxisSpacing: ForestSpacing.lg,
            crossAxisSpacing: ForestSpacing.lg,
            childAspectRatio: 0.53,
          ),
          itemCount: feed.listings.length,
          itemBuilder: (context, i) => cardFor(feed.listings[i]),
        ),
      );
    }

    return SliverPadding(
      padding: ForestSpacing.gutterH,
      sliver: SliverList.separated(
        itemCount: feed.listings.length,
        separatorBuilder: (_, _) => const SizedBox(height: ForestSpacing.lg),
        itemBuilder: (context, i) {
          final listing = feed.listings[i];
          if (mode == _ViewMode.compact) {
            return _CompactRow(
              listing: listing,
              onTap: () => context.push(AppRoutes.listingDetail(listing.id)),
            );
          }
          return SizedBox(height: 380, child: cardFor(listing));
        },
      ),
    );
  }
}

class _CompactRow extends StatelessWidget {
  const _CompactRow({required this.listing, this.onTap});

  final Listing listing;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final text = Theme.of(context).textTheme;

    return Material(
      color: ForestColors.cardWhite,
      borderRadius: ForestRadii.brTile,
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        onTap: onTap,
        child: Container(
          decoration: BoxDecoration(
            borderRadius: ForestRadii.brTile,
            border: Border.all(color: ForestColors.borderHairline),
          ),
          padding: const EdgeInsets.all(ForestSpacing.md),
          child: Row(
            children: [
              NetworkPhoto(
                url: listing.imageUrl,
                width: 72,
                height: 72,
                borderRadius: BorderRadius.circular(ForestRadii.icon),
              ),
              const SizedBox(width: ForestSpacing.md),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text(listing.category.toUpperCase(),
                        style: text.labelSmall),
                    Text(
                      listing.title,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: text.bodyLarge
                          ?.copyWith(color: ForestColors.textStrong),
                    ),
                    PriceTag(price: listing.price, size: 16),
                  ],
                ),
              ),
              const Icon(Icons.arrow_forward_ios_rounded,
                  size: 14, color: ForestColors.mutedGrey),
            ],
          ),
        ),
      ),
    );
  }
}
