import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

import '../../../../core/widgets/widgets.dart';
import '../../../../routing/app_routes.dart';
import '../../../../theme/forest_theme.dart';
import '../cubit/create_ad_cubit.dart';

/// Step 4 — publication confirmation.
class CreateAdSuccessScreen extends StatelessWidget {
  const CreateAdSuccessScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final text = Theme.of(context).textTheme;
    final draft = context.watch<CreateAdCubit>().state;

    return AppScaffold(
      showBackButton: false,
      padded: false,
      body: Column(
        children: [
          Expanded(
            child: SingleChildScrollView(
              padding: const EdgeInsets.symmetric(
                horizontal: ForestSpacing.gutter,
                vertical: ForestSpacing.section,
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  Container(
                    width: 88,
                    height: 88,
                    decoration: BoxDecoration(
                      color: ForestColors.mint,
                      borderRadius: BorderRadius.circular(28),
                    ),
                    child: const Icon(Icons.check_rounded,
                        size: 40, color: ForestColors.forestAccent),
                  ),
                  const SizedBox(height: ForestSpacing.xl),
                  Text(
                    'Your listing is live',
                    textAlign: TextAlign.center,
                    style: text.displayMedium,
                  ),
                  const SizedBox(height: ForestSpacing.sm),
                  Text(
                    'It is now visible to verified buyers. We will notify you '
                    'the moment someone enquires.',
                    textAlign: TextAlign.center,
                    style: text.bodyLarge
                        ?.copyWith(color: ForestColors.textSecondary),
                  ),
                  const SizedBox(height: ForestSpacing.section),
                  _PreviewCard(draft: draft),
                  const SizedBox(height: ForestSpacing.xl),
                  Row(
                    children: [
                      Expanded(
                        child: StatCard(
                          label: 'Est. weekly views',
                          value: '1.4k',
                          icon: Icons.visibility_outlined,
                          trend: '+12%',
                        ),
                      ),
                      const SizedBox(width: ForestSpacing.md),
                      const Expanded(
                        child: StatCard(
                          label: 'Matched buyers',
                          value: '38',
                          icon: Icons.people_alt_outlined,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
          SafeArea(
            child: Padding(
              padding: const EdgeInsets.all(ForestSpacing.gutter),
              child: Column(
                children: [
                  ForestButton(
                    label: 'View my listings',
                    onPressed: () => context.go(AppRoutes.myListings),
                  ),
                  const SizedBox(height: ForestSpacing.md),
                  ForestButton(
                    label: 'Back to home',
                    variant: ForestButtonVariant.ghost,
                    onPressed: () => context.go(AppRoutes.home),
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

class _PreviewCard extends StatelessWidget {
  const _PreviewCard({required this.draft});

  final AdDraft draft;

  @override
  Widget build(BuildContext context) {
    final text = Theme.of(context).textTheme;

    return Container(
      decoration: BoxDecoration(
        color: ForestColors.cardWhite,
        borderRadius: ForestRadii.brCard,
        border: Border.all(color: ForestColors.borderStrongAlpha),
        boxShadow: ForestShadows.card,
      ),
      clipBehavior: Clip.antiAlias,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Stack(
            children: [
              NetworkPhoto(
                url: draft.photoPath ??
                    'assets/images/create_ad_success_01.png',
                height: 219,
                width: double.infinity,
              ),
              const Positioned(
                top: 12,
                left: 12,
                child: MintPillBadge(
                  label: 'Live',
                  tone: MintPillTone.forest,
                  dense: true,
                ),
              ),
            ],
          ),
          Padding(
            padding: const EdgeInsets.all(ForestSpacing.gutter),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  draft.category?.label.toUpperCase() ?? 'LISTING',
                  style: text.labelSmall,
                ),
                const SizedBox(height: ForestSpacing.xs),
                Text(
                  draft.title.isEmpty ? 'Untitled listing' : draft.title,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: text.titleLarge,
                ),
                const SizedBox(height: ForestSpacing.xs),
                if (draft.location.isNotEmpty)
                  Row(
                    children: [
                      const Icon(Icons.place_outlined,
                          size: 14, color: ForestColors.textSecondary),
                      const SizedBox(width: ForestSpacing.xs),
                      Expanded(
                        child: Text(
                          draft.location,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: text.bodyMedium,
                        ),
                      ),
                    ],
                  ),
                const SizedBox(height: ForestSpacing.sm),
                PriceTag(price: draft.price.isEmpty ? '—' : draft.price),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
