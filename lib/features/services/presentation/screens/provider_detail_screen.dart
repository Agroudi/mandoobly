import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../../../core/data/mock_data.dart';
import '../../../../core/widgets/widgets.dart';
import '../../../../routing/app_routes.dart';
import '../../../../theme/forest_theme.dart';

class ProviderDetailScreen extends StatelessWidget {
  const ProviderDetailScreen({super.key, required this.providerId});

  final String providerId;

  @override
  Widget build(BuildContext context) {
    final text = Theme.of(context).textTheme;
    final provider =
        MockData.providers.where((p) => p.id == providerId).firstOrNull;

    if (provider == null) {
      return AppScaffold(
        title: 'Provider',
        body: EmptyState(
          icon: Icons.person_off_outlined,
          title: 'Provider unavailable',
          message: 'This professional is no longer taking bookings.',
          actionLabel: 'Browse services',
          onAction: () => context.go(AppRoutes.services),
        ),
      );
    }

    return AppScaffold(
      title: provider.name,
      padded: false,
      body: Column(
        children: [
          Expanded(
            child: ListView(
              padding: const EdgeInsets.fromLTRB(
                ForestSpacing.gutter,
                0,
                ForestSpacing.gutter,
                ForestSpacing.gutter,
              ),
              children: [
                Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Hero(
                      tag: 'provider-${provider.id}',
                      child: NetworkPhoto(
                        url: provider.avatarUrl,
                        width: 96,
                        height: 96,
                        borderRadius:
                            BorderRadius.circular(ForestRadii.tile),
                      ),
                    ),
                    const SizedBox(width: ForestSpacing.lg),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Text(provider.name, style: text.headlineMedium),
                          Text(provider.profession, style: text.bodyMedium),
                          const SizedBox(height: ForestSpacing.sm),
                          Wrap(
                            spacing: ForestSpacing.sm,
                            runSpacing: ForestSpacing.xs,
                            children: [
                              if (provider.isVerified) const VerifiedBadge(),
                              if (provider.isAvailableNow)
                                const MintPillBadge(
                                  label: 'Available now',
                                  dense: true,
                                ),
                            ],
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: ForestSpacing.section),

                Row(
                  children: [
                    Expanded(
                      child: StatCard(
                        label: 'Rating',
                        value: provider.rating.toStringAsFixed(1),
                        icon: Icons.star_border_rounded,
                      ),
                    ),
                    const SizedBox(width: ForestSpacing.md),
                    Expanded(
                      child: StatCard(
                        label: 'Jobs done',
                        value: '${provider.jobsCompleted ?? 0}',
                        icon: Icons.task_alt_rounded,
                      ),
                    ),
                    const SizedBox(width: ForestSpacing.md),
                    Expanded(
                      child: StatCard(
                        label: 'Reviews',
                        value: '${provider.reviewCount}',
                        icon: Icons.reviews_outlined,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: ForestSpacing.section),

                if (provider.bio != null) ...[
                  SectionCard(
                    title: 'About',
                    children: [Text(provider.bio!, style: text.bodyLarge)],
                  ),
                  const SizedBox(height: ForestSpacing.gutter),
                ],

                if (provider.skills.isNotEmpty) ...[
                  SectionCard(
                    title: 'Specialisms',
                    children: [
                      Wrap(
                        spacing: ForestSpacing.sm,
                        runSpacing: ForestSpacing.sm,
                        children: [
                          for (final skill in provider.skills)
                            MintPillBadge(label: skill),
                        ],
                      ),
                    ],
                  ),
                  const SizedBox(height: ForestSpacing.gutter),
                ],

                SectionCard(
                  title: 'Details',
                  dividers: true,
                  children: [
                    ForestListTile(
                      icon: Icons.place_outlined,
                      title: 'Service area',
                      subtitle: provider.location ?? 'Not specified',
                      showChevron: false,
                    ),
                    ForestListTile(
                      icon: Icons.bolt_rounded,
                      title: 'Response time',
                      subtitle: provider.responseTime ?? 'Usually within a day',
                      showChevron: false,
                    ),
                    ForestListTile(
                      icon: Icons.attach_money_rounded,
                      title: 'Hourly rate',
                      subtitle: '${provider.hourlyRate} per hour',
                      showChevron: false,
                    ),
                  ],
                ),
              ],
            ),
          ),
          SafeArea(
            child: Padding(
              padding: const EdgeInsets.all(ForestSpacing.gutter),
              child: Row(
                children: [
                  Expanded(
                    child: ForestButton(
                      label: 'Message',
                      variant: ForestButtonVariant.secondary,
                      onPressed: () => context.go(AppRoutes.chat),
                    ),
                  ),
                  const SizedBox(width: ForestSpacing.md),
                  Expanded(
                    flex: 2,
                    child: ForestButton(
                      label: 'Book ${provider.hourlyRate}/hr',
                      onPressed: () {},
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
