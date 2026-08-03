import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../../../core/data/mock_data.dart';
import '../../../../core/models/provider_profile.dart';
import '../../../../core/widgets/widgets.dart';
import '../../../../routing/app_routes.dart';
import '../../../../theme/forest_theme.dart';

/// Professional Services hub — category bento, search, provider list.
class ServicesScreen extends StatefulWidget {
  const ServicesScreen({super.key});

  @override
  State<ServicesScreen> createState() => _ServicesScreenState();
}

class _ServicesScreenState extends State<ServicesScreen> {
  final _searchController = TextEditingController();
  int _selectedCategory = -1;

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  /// Providers are filtered by the free-text field; category selection acts as
  /// an additional visual filter on the rail above.
  List<ProviderProfile> get _visibleProviders {
    final query = _searchController.text.trim().toLowerCase();
    if (query.isEmpty) return MockData.providers;
    return MockData.providers
        .where((p) =>
            p.name.toLowerCase().contains(query) ||
            p.profession.toLowerCase().contains(query))
        .toList();
  }

  @override
  Widget build(BuildContext context) {
    final text = Theme.of(context).textTheme;
    final providers = _visibleProviders;

    return Scaffold(
      backgroundColor: ForestColors.background,
      floatingActionButton: Padding(
        // Lift clear of the floating navigation bar.
        padding: const EdgeInsets.only(bottom: 96),
        child: FloatingActionButton.extended(
          onPressed: () => context.push(AppRoutes.createAd),
          backgroundColor: ForestColors.primary,
          foregroundColor: Colors.white,
          icon: const Icon(Icons.add_rounded),
          label: Text('Request a pro', style: text.labelLarge?.copyWith(
                color: Colors.white,
              )),
        ),
      ),
      body: CustomScrollView(
        slivers: [
          SliverToBoxAdapter(
            child: SafeArea(
              bottom: false,
              child: Padding(
                padding: const EdgeInsets.fromLTRB(
                  ForestSpacing.gutter,
                  ForestSpacing.section,
                  ForestSpacing.gutter,
                  0,
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text('Professional Services',
                        style: text.displayMedium),
                    const SizedBox(height: ForestSpacing.sm),
                    Text(
                      "Expert care for your luxury residence. Select a "
                      "category to find verified professionals tailored to "
                      "your estate's needs.",
                      style: text.bodyLarge
                          ?.copyWith(color: ForestColors.textSecondary),
                    ),
                  ],
                ),
              ),
            ),
          ),
          const SliverToBoxAdapter(
              child: SizedBox(height: ForestSpacing.section)),

          // Bento category rail
          SliverToBoxAdapter(
            child: SizedBox(
              height: 224,
              child: ListView.separated(
                scrollDirection: Axis.horizontal,
                padding: ForestSpacing.gutterH,
                itemCount: MockData.serviceCategories.length,
                separatorBuilder: (_, _) =>
                    const SizedBox(width: ForestSpacing.lg),
                itemBuilder: (context, i) {
                  final category = MockData.serviceCategories[i];
                  return ServiceCategoryCard(
                    icon: category.icon,
                    title: category.title,
                    proCount: category.count,
                    tone: ServiceTone.values[i % ServiceTone.values.length],
                    onTap: () => setState(
                      () => _selectedCategory = _selectedCategory == i ? -1 : i,
                    ),
                  );
                },
              ),
            ),
          ),

          const SliverToBoxAdapter(
              child: SizedBox(height: ForestSpacing.section)),
          SliverPadding(
            padding: ForestSpacing.gutterH,
            sliver: SliverToBoxAdapter(
              child: Column(
                children: [
                  _SearchField(
                    controller: _searchController,
                    onChanged: (_) => setState(() {}),
                  ),
                  const SizedBox(height: ForestSpacing.lg),
                  ForestButton(
                    label: 'Filters',
                    icon: Icons.tune_rounded,
                    variant: ForestButtonVariant.ghost,
                    size: ForestButtonSize.medium,
                    expanded: false,
                    onPressed: () => _showFilters(context),
                  ),
                ],
              ),
            ),
          ),

          const SliverToBoxAdapter(
              child: SizedBox(height: ForestSpacing.section)),
          SliverPadding(
            padding: ForestSpacing.gutterH,
            sliver: SliverToBoxAdapter(
              child: SectionHeader(
                title: 'Top Rated Providers',
                large: true,
                actionLabel: 'VIEW ALL',
                onAction: () {},
              ),
            ),
          ),
          const SliverToBoxAdapter(child: SizedBox(height: ForestSpacing.xl)),

          if (providers.isEmpty)
            const SliverToBoxAdapter(
              child: EmptyState(
                icon: Icons.person_search_outlined,
                title: 'No matching professionals',
                message:
                    'Try a different service name, or clear the search to see '
                    'every verified provider.',
              ),
            )
          else
            SliverPadding(
              padding: ForestSpacing.gutterH,
              sliver: SliverList.separated(
                itemCount: providers.length,
                separatorBuilder: (_, _) =>
                    const SizedBox(height: ForestSpacing.xl),
                itemBuilder: (context, i) {
                  final provider = providers[i];
                  return ProviderCard(
                    provider: provider,
                    onTap: () =>
                        context.push(AppRoutes.providerDetail(provider.id)),
                  );
                },
              ),
            ),
          const SliverToBoxAdapter(child: SizedBox(height: 160)),
        ],
      ),
    );
  }

  void _showFilters(BuildContext context) {
    BottomSheetSelector.show<String>(
      context,
      title: 'Sort providers by',
      initialValue: 'rating',
      options: const [
        SelectorOption(value: 'rating', label: 'Highest rated'),
        SelectorOption(value: 'price_low', label: 'Lowest hourly rate'),
        SelectorOption(value: 'jobs', label: 'Most jobs completed'),
        SelectorOption(value: 'response', label: 'Fastest response'),
      ],
    );
  }
}

class _SearchField extends StatelessWidget {
  const _SearchField({required this.controller, this.onChanged});

  final TextEditingController controller;
  final ValueChanged<String>? onChanged;

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 50,
      padding: const EdgeInsets.symmetric(horizontal: ForestSpacing.lg),
      decoration: BoxDecoration(
        color: ForestColors.surfaceMuted,
        borderRadius: ForestRadii.brPill,
        border: Border.all(color: ForestColors.border),
      ),
      child: Row(
        children: [
          const Icon(Icons.search_rounded,
              size: 18, color: ForestColors.textTertiary),
          const SizedBox(width: ForestSpacing.md),
          Expanded(
            child: TextField(
              controller: controller,
              onChanged: onChanged,
              textInputAction: TextInputAction.search,
              style: Theme.of(context).textTheme.bodyLarge,
              decoration: InputDecoration(
                hintText: 'Search for a specific service or name...',
                hintStyle: Theme.of(context)
                    .textTheme
                    .bodyLarge
                    ?.copyWith(color: const Color(0xFF6B7280)),
                border: InputBorder.none,
                enabledBorder: InputBorder.none,
                focusedBorder: InputBorder.none,
                filled: false,
                isDense: true,
                contentPadding: EdgeInsets.zero,
              ),
            ),
          ),
          if (controller.text.isNotEmpty)
            IconButton(
              icon: const Icon(Icons.close_rounded, size: 18),
              tooltip: 'Clear search',
              onPressed: () {
                controller.clear();
                onChanged?.call('');
              },
            ),
        ],
      ),
    );
  }
}
