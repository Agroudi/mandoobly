import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

import '../../../../core/widgets/widgets.dart';
import '../../../../routing/app_routes.dart';
import '../../../../theme/forest_theme.dart';
import '../cubit/create_ad_cubit.dart';

/// Step 3 — review and edit the AI-generated listing.
class CreateAdPreviewScreen extends StatefulWidget {
  const CreateAdPreviewScreen({super.key});

  @override
  State<CreateAdPreviewScreen> createState() => _CreateAdPreviewScreenState();
}

class _CreateAdPreviewScreenState extends State<CreateAdPreviewScreen> {
  late final TextEditingController _title;
  late final TextEditingController _price;
  late final TextEditingController _description;

  @override
  void initState() {
    super.initState();
    final draft = context.read<CreateAdCubit>().state;
    _title = TextEditingController(text: draft.title);
    _price = TextEditingController(text: draft.price);
    _description = TextEditingController(text: draft.description);
  }

  @override
  void dispose() {
    _title.dispose();
    _price.dispose();
    _description.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final text = Theme.of(context).textTheme;
    final draft = context.watch<CreateAdCubit>().state;

    return AppScaffold(
      title: 'AI Preview',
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
                    label: 'Generated in 1.8s',
                    icon: Icons.auto_awesome_rounded,
                  ),
                  const SizedBox(height: ForestSpacing.lg),
                  Text('Review your listing', style: text.displayMedium),
                  const SizedBox(height: ForestSpacing.sm),
                  Text(
                    'Everything below is editable. Changes are saved as you '
                    'type.',
                    style: text.bodyLarge
                        ?.copyWith(color: ForestColors.textSecondary),
                  ),
                  const SizedBox(height: ForestSpacing.xl),

                  if (draft.photoPath != null)
                    NetworkPhoto(
                      url: draft.photoPath!,
                      height: 197,
                      width: double.infinity,
                      borderRadius: ForestRadii.brCard,
                    ),
                  const SizedBox(height: ForestSpacing.xl),

                  ForestInput(
                    label: 'Title',
                    controller: _title,
                    onChanged: context.read<CreateAdCubit>().updateTitle,
                  ),
                  const SizedBox(height: ForestSpacing.lg),
                  ForestInput(
                    label: 'Asking price',
                    controller: _price,
                    keyboardType: TextInputType.text,
                    onChanged: context.read<CreateAdCubit>().updatePrice,
                  ),
                  const SizedBox(height: ForestSpacing.lg),
                  ForestInput(
                    label: 'Description',
                    controller: _description,
                    maxLines: 6,
                    minLines: 4,
                    onChanged: context.read<CreateAdCubit>().updateDescription,
                  ),
                  const SizedBox(height: ForestSpacing.xl),

                  if (draft.highlights.isNotEmpty) ...[
                    SectionCard(
                      title: 'AI highlights',
                      children: [
                        for (final highlight in draft.highlights)
                          Padding(
                            padding: const EdgeInsets.symmetric(vertical: 6),
                            child: Row(
                              children: [
                                const Icon(Icons.check_circle_rounded,
                                    size: 16,
                                    color: ForestColors.verified),
                                const SizedBox(width: ForestSpacing.sm),
                                Expanded(
                                  child: Text(highlight,
                                      style: text.bodyMedium),
                                ),
                              ],
                            ),
                          ),
                      ],
                    ),
                    const SizedBox(height: ForestSpacing.xl),
                  ],

                  const _NeighbourhoodInsights(),
                  const SizedBox(height: ForestSpacing.xl),
                ],
              ),
            ),
          ),
          SafeArea(
            child: Padding(
              padding: const EdgeInsets.all(ForestSpacing.gutter),
              child: Row(
                children: [
                  Expanded(
                    child: ForestButton(
                      label: 'Rescan',
                      variant: ForestButtonVariant.secondary,
                      onPressed: () => context.pop(),
                    ),
                  ),
                  const SizedBox(width: ForestSpacing.md),
                  Expanded(
                    flex: 2,
                    child: ForestButton(
                      label: 'Publish listing',
                      onPressed: () => context.push(AppRoutes.createAdSuccess),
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

/// Contextual market panel shown beneath the generated copy.
class _NeighbourhoodInsights extends StatelessWidget {
  const _NeighbourhoodInsights();

  @override
  Widget build(BuildContext context) {
    final text = Theme.of(context).textTheme;

    return Container(
      decoration: BoxDecoration(
        color: ForestColors.cardWhite,
        borderRadius: ForestRadii.brCard,
        border: Border.all(color: ForestColors.borderStrongAlpha),
      ),
      clipBehavior: Clip.antiAlias,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const NetworkPhoto(
            url: 'assets/images/create_ad_ai_preview_02.png',
            height: 140,
            width: double.infinity,
          ),
          Padding(
            padding: const EdgeInsets.all(ForestSpacing.gutter),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text('Neighbourhood insights', style: text.titleLarge),
                const SizedBox(height: ForestSpacing.xs),
                Text(
                  'Comparable listings nearby sold within 34 days on average.',
                  style: text.bodyMedium,
                ),
                const SizedBox(height: ForestSpacing.lg),
                Row(
                  children: [
                    Expanded(
                      child: StatCard(
                        label: 'Median price',
                        value: r'$3.1M',
                        icon: Icons.trending_up_rounded,
                        trend: '+4.2%',
                      ),
                    ),
                    const SizedBox(width: ForestSpacing.md),
                    const Expanded(
                      child: StatCard(
                        label: 'Days on market',
                        value: '34',
                        icon: Icons.schedule_rounded,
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
