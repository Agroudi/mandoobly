import 'package:flutter/material.dart';

import '../../theme/forest_theme.dart';
import '../models/provider_profile.dart';
import 'network_photo.dart';

/// Service-provider summary card.
///
/// Follows the Figma "Provider Card 1": 24-radius white card with a 20pt
/// inset, an 80pt rounded avatar carrying a verification tick, a mint rating
/// chip, and a circular action button.
class ProviderCard extends StatelessWidget {
  const ProviderCard({super.key, required this.provider, this.onTap});

  final ProviderProfile provider;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final text = Theme.of(context).textTheme;

    return Semantics(
      button: true,
      label: '${provider.name}, ${provider.profession}, '
          'rated ${provider.rating}, from ${provider.hourlyRate} per hour',
      excludeSemantics: true,
      child: Container(
        decoration: BoxDecoration(
          color: ForestColors.cardWhite,
          borderRadius: ForestRadii.brCard,
          boxShadow: const [
            BoxShadow(
              color: Color(0x0D000000),
              blurRadius: 20,
              offset: Offset(0, 4),
            ),
          ],
        ),
        clipBehavior: Clip.antiAlias,
        child: InkWell(
          onTap: onTap,
          child: Padding(
            padding: const EdgeInsets.all(ForestSpacing.gutter),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                _Avatar(provider: provider),
                const SizedBox(width: ForestSpacing.lg),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Row(
                        children: [
                          Expanded(
                            child: Text(
                              provider.name,
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                              style: text.headlineSmall,
                            ),
                          ),
                          const SizedBox(width: ForestSpacing.sm),
                          _MintRating(rating: provider.rating),
                        ],
                      ),
                      Text(
                        provider.profession,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: text.bodyLarge
                            ?.copyWith(color: ForestColors.textSecondary),
                      ),
                      const SizedBox(height: ForestSpacing.lg),
                      Row(
                        crossAxisAlignment: CrossAxisAlignment.end,
                        children: [
                          Expanded(child: _Rate(rate: provider.hourlyRate)),
                          _ActionButton(onTap: onTap),
                        ],
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _Avatar extends StatelessWidget {
  const _Avatar({required this.provider});

  final ProviderProfile provider;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 80,
      height: 80,
      child: Stack(
        clipBehavior: Clip.none,
        children: [
          Hero(
            tag: 'provider-${provider.id}',
            child: NetworkPhoto(
              url: provider.avatarUrl,
              width: 80,
              height: 80,
              borderRadius: BorderRadius.circular(ForestRadii.banner),
            ),
          ),
          if (provider.isVerified)
            Positioned(
              right: -6,
              top: 4,
              child: Container(
                padding:
                    const EdgeInsets.symmetric(horizontal: 3, vertical: 5),
                decoration: BoxDecoration(
                  color: ForestColors.primary,
                  borderRadius: ForestRadii.brPill,
                  border: Border.all(color: ForestColors.cardWhite, width: 2),
                ),
                child: const Icon(Icons.check_rounded,
                    size: 11, color: Colors.white),
              ),
            ),
        ],
      ),
    );
  }
}

class _MintRating extends StatelessWidget {
  const _MintRating({required this.rating});

  final double rating;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
      decoration: BoxDecoration(
        color: ForestColors.mint,
        borderRadius: BorderRadius.circular(ForestRadii.small),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          const Icon(Icons.star_rounded, size: 12, color: ForestColors.forestSoft),
          const SizedBox(width: ForestSpacing.xs),
          Text(
            rating.toStringAsFixed(1),
            style: Theme.of(context)
                .textTheme
                .bodyLarge
                ?.copyWith(color: ForestColors.forestSoft),
          ),
        ],
      ),
    );
  }
}

class _Rate extends StatelessWidget {
  const _Rate({required this.rate});

  final String rate;

  @override
  Widget build(BuildContext context) {
    final text = Theme.of(context).textTheme;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisSize: MainAxisSize.min,
      children: [
        Text(
          'Starting at',
          style: text.bodyLarge?.copyWith(color: ForestColors.textTertiary),
        ),
        Row(
          crossAxisAlignment: CrossAxisAlignment.baseline,
          textBaseline: TextBaseline.alphabetic,
          children: [
            Text(rate, style: text.headlineLarge?.copyWith(letterSpacing: 0)),
            Text(
              '/hr',
              style: text.bodySmall
                  ?.copyWith(color: ForestColors.textSecondary),
            ),
          ],
        ),
      ],
    );
  }
}

class _ActionButton extends StatelessWidget {
  const _ActionButton({this.onTap});

  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    return Semantics(
      button: true,
      label: 'View profile',
      child: Material(
        color: ForestColors.primary,
        shape: const CircleBorder(),
        clipBehavior: Clip.antiAlias,
        child: InkWell(
          onTap: onTap,
          child: const SizedBox(
            width: 40,
            height: 40,
            child: Icon(Icons.arrow_forward_ios_rounded,
                size: 14, color: Colors.white),
          ),
        ),
      ),
    );
  }
}
