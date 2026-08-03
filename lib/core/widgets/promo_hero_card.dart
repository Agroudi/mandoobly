import 'package:flutter/material.dart';

import '../../theme/forest_theme.dart';
import 'mint_pill_badge.dart';

/// Gradient promotional banner with paging indicators.
///
/// Mirrors the Figma "Section - Promotional Banner Slider": 192pt tall,
/// 32-radius, a forest gradient and a glass eyebrow pill.
class PromoHeroCard extends StatelessWidget {
  const PromoHeroCard({
    super.key,
    required this.eyebrow,
    required this.title,
    required this.body,
    this.pageCount = 3,
    this.currentPage = 0,
    this.onTap,
    this.trailing,
  });

  final String eyebrow;
  final String title;
  final String body;
  final int pageCount;
  final int currentPage;
  final VoidCallback? onTap;
  final Widget? trailing;

  @override
  Widget build(BuildContext context) {
    final text = Theme.of(context).textTheme;

    return Semantics(
      button: onTap != null,
      label: '$eyebrow. $title',
      child: GestureDetector(
        onTap: onTap,
        child: Container(
          height: 192,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(ForestRadii.sheet),
            boxShadow: ForestShadows.hero,
            gradient: const LinearGradient(
              begin: Alignment.centerLeft,
              end: Alignment.centerRight,
              colors: [
                ForestColors.forestAccent,
                ForestColors.forestAccent,
                ForestColors.forestMid,
              ],
            ),
          ),
          padding: const EdgeInsets.symmetric(horizontal: ForestSpacing.section),
          child: Row(
            children: [
              Expanded(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    MintPillBadge(
                      label: eyebrow,
                      tone: MintPillTone.glass,
                      uppercase: true,
                    ),
                    const SizedBox(height: ForestSpacing.sm),
                    Text(
                      title,
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                      style: text.bodyLarge?.copyWith(color: Colors.white),
                    ),
                    const SizedBox(height: ForestSpacing.sm),
                    Text(
                      body,
                      maxLines: 3,
                      overflow: TextOverflow.ellipsis,
                      style: text.bodyMedium?.copyWith(
                        color: Colors.white.withValues(alpha: 0.80),
                      ),
                    ),
                    const SizedBox(height: ForestSpacing.lg),
                    _Indicators(count: pageCount, current: currentPage),
                  ],
                ),
              ),
              ?trailing,
            ],
          ),
        ),
      ),
    );
  }
}

class _Indicators extends StatelessWidget {
  const _Indicators({required this.count, required this.current});

  final int count;
  final int current;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        for (var i = 0; i < count; i++)
          AnimatedContainer(
            duration: ForestMotion.standard,
            curve: ForestMotion.curve,
            margin: const EdgeInsets.only(right: 6),
            height: 6,
            width: i == current ? 32 : 6,
            decoration: BoxDecoration(
              color: i == current
                  ? Colors.white
                  : Colors.white.withValues(alpha: 0.40),
              borderRadius: ForestRadii.brPill,
            ),
          ),
      ],
    );
  }
}
