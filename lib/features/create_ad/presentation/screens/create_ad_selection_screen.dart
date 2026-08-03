import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

import '../../../../core/widgets/widgets.dart';
import '../../../../routing/app_routes.dart';
import '../../../../theme/forest_theme.dart';
import '../cubit/create_ad_cubit.dart';

/// Step 1 — choose what is being listed.
class CreateAdSelectionScreen extends StatelessWidget {
  const CreateAdSelectionScreen({super.key});

  static const _options = <({AdCategory category, IconData icon, String hint})>[
    (
      category: AdCategory.property,
      icon: Icons.apartment_rounded,
      hint: 'Homes, land and rentals'
    ),
    (
      category: AdCategory.vehicle,
      icon: Icons.directions_car_filled_rounded,
      hint: 'Cars, boats and aircraft'
    ),
    (
      category: AdCategory.furniture,
      icon: Icons.chair_rounded,
      hint: 'Designer and bespoke pieces'
    ),
    (
      category: AdCategory.tech,
      icon: Icons.devices_rounded,
      hint: 'Audio, computing and smart home'
    ),
    (
      category: AdCategory.watch,
      icon: Icons.watch_rounded,
      hint: 'Timepieces and jewellery'
    ),
    (
      category: AdCategory.collectible,
      icon: Icons.diamond_rounded,
      hint: 'Art, wine and rarities'
    ),
  ];

  @override
  Widget build(BuildContext context) {
    final text = Theme.of(context).textTheme;

    return BlocBuilder<CreateAdCubit, AdDraft>(
      builder: (context, draft) {
        return AppScaffold(
          title: 'Create a listing',
          padded: false,
          body: Column(
            children: [
              Expanded(
                child: SingleChildScrollView(
                  padding: ForestSpacing.gutterH,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const MintPillBadge(
                        label: 'Powered by AI',
                        uppercase: true,
                        icon: Icons.auto_awesome_rounded,
                      ),
                      const SizedBox(height: ForestSpacing.lg),
                      Text('What are you listing?',
                          style: text.displayMedium),
                      const SizedBox(height: ForestSpacing.sm),
                      Text(
                        'Pick a category and our AI drafts the title, '
                        'description and pricing guidance for you.',
                        style: text.bodyLarge
                            ?.copyWith(color: ForestColors.textSecondary),
                      ),
                      const SizedBox(height: ForestSpacing.xl),
                      GridView.builder(
                        shrinkWrap: true,
                        physics: const NeverScrollableScrollPhysics(),
                        gridDelegate:
                            const SliverGridDelegateWithMaxCrossAxisExtent(
                          maxCrossAxisExtent: 220,
                          mainAxisSpacing: ForestSpacing.lg,
                          crossAxisSpacing: ForestSpacing.lg,
                          // Tall enough for the icon well plus a two-line hint
                          // at the smallest supported width.
                          childAspectRatio: 0.86,
                        ),
                        itemCount: _options.length,
                        itemBuilder: (context, i) {
                          final option = _options[i];
                          return _CategoryChoice(
                            icon: option.icon,
                            label: option.category.label,
                            hint: option.hint,
                            selected: draft.category == option.category,
                            onTap: () => context
                                .read<CreateAdCubit>()
                                .selectCategory(option.category),
                          );
                        },
                      ),
                      const SizedBox(height: ForestSpacing.xl),
                    ],
                  ),
                ),
              ),
              SafeArea(
                child: Padding(
                  padding: const EdgeInsets.all(ForestSpacing.gutter),
                  child: ForestButton(
                    label: 'Continue',
                    trailingIcon: Icons.arrow_forward_rounded,
                    onPressed: draft.category == null
                        ? null
                        : () => context.push(AppRoutes.createAdScan),
                  ),
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}

class _CategoryChoice extends StatelessWidget {
  const _CategoryChoice({
    required this.icon,
    required this.label,
    required this.hint,
    required this.selected,
    required this.onTap,
  });

  final IconData icon;
  final String label;
  final String hint;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final text = Theme.of(context).textTheme;

    return Semantics(
      button: true,
      selected: selected,
      label: '$label. $hint',
      excludeSemantics: true,
      child: Material(
        color: selected ? ForestColors.forestAccent : ForestColors.cardWhite,
        borderRadius: ForestRadii.brCard,
        clipBehavior: Clip.antiAlias,
        child: InkWell(
          onTap: onTap,
          child: AnimatedContainer(
            duration: ForestMotion.fast,
            padding: const EdgeInsets.all(ForestSpacing.lg),
            decoration: BoxDecoration(
              borderRadius: ForestRadii.brCard,
              border: Border.all(
                color: selected
                    ? ForestColors.forestAccent
                    : ForestColors.borderStrongAlpha,
              ),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Container(
                  width: 44,
                  height: 44,
                  decoration: BoxDecoration(
                    color: selected
                        ? Colors.white.withValues(alpha: 0.15)
                        : ForestColors.mint,
                    borderRadius: BorderRadius.circular(ForestRadii.banner),
                  ),
                  child: Icon(
                    icon,
                    size: 20,
                    color: selected ? Colors.white : ForestColors.forestMid,
                  ),
                ),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text(
                      label,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: text.titleMedium?.copyWith(
                        color: selected ? Colors.white : null,
                      ),
                    ),
                    Text(
                      hint,
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                      style: text.bodySmall?.copyWith(
                        color: selected
                            ? ForestColors.mint
                            : ForestColors.textSecondary,
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
