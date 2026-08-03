import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../../../core/data/mock_data.dart';
import '../../../../core/models/listing.dart';
import '../../../../core/widgets/widgets.dart';
import '../../../../routing/app_routes.dart';
import '../../../../theme/forest_theme.dart';

/// AI search across the marketplace.
class SearchScreen extends StatefulWidget {
  const SearchScreen({super.key});

  @override
  State<SearchScreen> createState() => _SearchScreenState();
}

class _SearchScreenState extends State<SearchScreen> {
  final _controller = TextEditingController();
  bool _searching = false;
  bool _hasSearched = false;

  static const _suggestions = <String>[
    'Waterfront villa with a pool',
    'Electric grand tourer under \$200k',
    'Mid-century walnut dining table',
    'Verified electrician near Aspen',
  ];

  List<Listing> get _results {
    final query = _controller.text.trim().toLowerCase();
    if (query.isEmpty) return MockData.featuredListings;
    return MockData.featuredListings
        .where((l) =>
            l.title.toLowerCase().contains(query) ||
            l.category.toLowerCase().contains(query) ||
            (l.location?.toLowerCase().contains(query) ?? false))
        .toList();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  Future<void> _run(String query) async {
    _controller.text = query;
    setState(() {
      _searching = true;
      _hasSearched = true;
    });
    await Future<void>.delayed(const Duration(milliseconds: 500));
    if (mounted) setState(() => _searching = false);
  }

  @override
  Widget build(BuildContext context) {
    final text = Theme.of(context).textTheme;
    final results = _results;

    return AppScaffold(
      title: 'Search',
      padded: false,
      body: Column(
        children: [
          Padding(
            padding: ForestSpacing.gutterH,
            child: AISearchBar(
              controller: _controller,
              autofocus: true,
              onSubmitted: _run,
            ),
          ),
          const SizedBox(height: ForestSpacing.gutter),
          Expanded(
            child: !_hasSearched
                ? ListView(
                    padding: ForestSpacing.gutterH,
                    children: [
                      Text('Try asking for', style: text.headlineSmall),
                      const SizedBox(height: ForestSpacing.lg),
                      for (final suggestion in _suggestions) ...[
                        ForestListTile(
                          icon: Icons.auto_awesome_rounded,
                          title: suggestion,
                          onTap: () => _run(suggestion),
                        ),
                        const SizedBox(height: ForestSpacing.xs),
                      ],
                    ],
                  )
                : _searching
                    ? GridView.builder(
                        padding: const EdgeInsets.all(ForestSpacing.gutter),
                        gridDelegate:
                            const SliverGridDelegateWithMaxCrossAxisExtent(
                          maxCrossAxisExtent: 220,
                          mainAxisSpacing: ForestSpacing.lg,
                          crossAxisSpacing: ForestSpacing.lg,
                          childAspectRatio: 0.53,
                        ),
                        itemCount: 4,
                        itemBuilder: (_, _) => const ListingCardSkeleton(),
                      )
                    : results.isEmpty
                        ? EmptyState(
                            icon: Icons.search_off_rounded,
                            title: 'No matches',
                            message:
                                'Try describing what you want in plain language '
                                '— our AI reads intent, not just keywords.',
                            actionLabel: 'Clear search',
                            onAction: () => setState(() {
                              _controller.clear();
                              _hasSearched = false;
                            }),
                          )
                        : GridView.builder(
                            padding:
                                const EdgeInsets.all(ForestSpacing.gutter),
                            gridDelegate:
                                const SliverGridDelegateWithMaxCrossAxisExtent(
                              maxCrossAxisExtent: 220,
                              mainAxisSpacing: ForestSpacing.lg,
                              crossAxisSpacing: ForestSpacing.lg,
                              childAspectRatio: 0.53,
                            ),
                            itemCount: results.length,
                            itemBuilder: (context, i) {
                              final listing = results[i];
                              return ListingCard(
                                listing: listing,
                                onTap: () => context.push(
                                    AppRoutes.listingDetail(listing.id)),
                              );
                            },
                          ),
          ),
        ],
      ),
    );
  }
}
