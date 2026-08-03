import 'package:flutter/material.dart';

import '../../../../core/widgets/widgets.dart';
import '../../../../theme/forest_theme.dart';

/// Gallery of completed work shown on the provider's public profile.
class ProviderPortfolioScreen extends StatelessWidget {
  const ProviderPortfolioScreen({super.key});

  static const _work = <({String image, String title, String detail})>[
    (
      image: 'assets/images/real_estate_hub_02.png',
      title: 'Aspen Heights — full rewire',
      detail: 'Completed May 2026 · 3 weeks',
    ),
    (
      image: 'assets/images/real_estate_hub_06.png',
      title: 'Oak & Iron — smart lighting',
      detail: 'Completed March 2026 · 6 days',
    ),
    (
      image: 'assets/images/create_ad_ai_scan_02.png',
      title: 'Cedar Enclave — generator install',
      detail: 'Completed January 2026 · 2 weeks',
    ),
    (
      image: 'assets/images/create_ad_ai_scan_03.png',
      title: 'Mist Ridge — pool plant room',
      detail: 'Completed November 2025 · 9 days',
    ),
  ];

  @override
  Widget build(BuildContext context) {
    final text = Theme.of(context).textTheme;

    return AppScaffold(
      title: 'Portfolio',
      actions: [
        IconButton(
          icon: const Icon(Icons.add_photo_alternate_outlined),
          tooltip: 'Add work',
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
          Text(
            'Buyers are three times more likely to book a provider with a '
            'photographed portfolio.',
            style: text.bodyMedium,
          ),
          const SizedBox(height: ForestSpacing.gutter),
          for (final item in _work) ...[
            _PortfolioCard(
              image: item.image,
              title: item.title,
              detail: item.detail,
            ),
            const SizedBox(height: ForestSpacing.lg),
          ],
          ForestButton(
            label: 'Add a project',
            icon: Icons.add_rounded,
            variant: ForestButtonVariant.secondary,
            onPressed: () {},
          ),
        ],
      ),
    );
  }
}

class _PortfolioCard extends StatelessWidget {
  const _PortfolioCard({
    required this.image,
    required this.title,
    required this.detail,
  });

  final String image;
  final String title;
  final String detail;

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
          NetworkPhoto(url: image, height: 180, width: double.infinity),
          Padding(
            padding: const EdgeInsets.all(ForestSpacing.lg),
            child: Row(
              children: [
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Text(
                        title,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: text.titleMedium,
                      ),
                      Text(detail, style: text.bodySmall),
                    ],
                  ),
                ),
                IconButton(
                  icon: const Icon(Icons.more_horiz_rounded),
                  tooltip: 'Project options',
                  onPressed: () {},
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
