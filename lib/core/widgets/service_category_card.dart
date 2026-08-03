import 'package:flutter/material.dart';

import '../../theme/forest_theme.dart';

/// Bento-style category card used on the Services hub.
///
/// 176×224 with a 48pt tinted icon well; [tone] cycles the mint / forest /
/// neutral fills the design alternates between.
enum ServiceTone { mint, forest, neutral }

class ServiceCategoryCard extends StatelessWidget {
  const ServiceCategoryCard({
    super.key,
    required this.icon,
    required this.title,
    required this.proCount,
    this.tone = ServiceTone.mint,
    this.onTap,
  });

  final IconData icon;
  final String title;
  final int proCount;
  final ServiceTone tone;
  final VoidCallback? onTap;

  ({Color background, Color foreground}) get _iconPalette => switch (tone) {
        ServiceTone.mint => (
            background: ForestColors.mint,
            foreground: ForestColors.forestMid,
          ),
        ServiceTone.forest => (
            background: ForestColors.forestAccent,
            foreground: ForestColors.navActive,
          ),
        ServiceTone.neutral => (
            background: const Color(0xFFE2E2E2),
            foreground: ForestColors.textStrong,
          ),
      };

  @override
  Widget build(BuildContext context) {
    final text = Theme.of(context).textTheme;
    final palette = _iconPalette;

    return Semantics(
      button: true,
      label: '$title, $proCount professionals',
      excludeSemantics: true,
      child: Container(
        width: 176,
        height: 224,
        decoration: BoxDecoration(
          color: ForestColors.cardWhite,
          borderRadius: ForestRadii.brCard,
          border: Border.all(color: ForestColors.borderStrongAlpha),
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
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Container(
                  width: 48,
                  height: 48,
                  decoration: BoxDecoration(
                    color: palette.background,
                    borderRadius:
                        BorderRadius.circular(ForestRadii.banner),
                  ),
                  child: Icon(icon, size: 22, color: palette.foreground),
                ),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text(
                      title,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: text.headlineSmall,
                    ),
                    const SizedBox(height: ForestSpacing.xs),
                    Text('$proCount Pros', style: text.bodySmall),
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
