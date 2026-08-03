import 'package:flutter/material.dart';

import '../../theme/forest_theme.dart';

/// Settings-style row: tinted icon well, title, optional subtitle, trailing.
class ForestListTile extends StatelessWidget {
  const ForestListTile({
    super.key,
    required this.icon,
    required this.title,
    this.subtitle,
    this.trailing,
    this.onTap,
    this.iconColor,
    this.iconBackground,
    this.showChevron = true,
    this.destructive = false,
    this.badgeCount,
  });

  final IconData icon;
  final String title;
  final String? subtitle;
  final Widget? trailing;
  final VoidCallback? onTap;
  final Color? iconColor;
  final Color? iconBackground;
  final bool showChevron;
  final bool destructive;
  final int? badgeCount;

  @override
  Widget build(BuildContext context) {
    final text = Theme.of(context).textTheme;
    final tint = destructive
        ? ForestColors.danger
        : (iconColor ?? ForestColors.forestMid);

    return Semantics(
      button: onTap != null,
      label: subtitle == null ? title : '$title. $subtitle',
      excludeSemantics: true,
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(ForestRadii.banner),
        child: ConstrainedBox(
          constraints:
              const BoxConstraints(minHeight: ForestA11y.minTapTarget),
          child: Padding(
            padding: const EdgeInsets.symmetric(vertical: 10),
            child: Row(
              children: [
                Container(
                  width: 40,
                  height: 40,
                  decoration: BoxDecoration(
                    color: iconBackground ?? tint.withValues(alpha: 0.10),
                    borderRadius:
                        BorderRadius.circular(ForestRadii.icon),
                  ),
                  child: Icon(icon, size: 20, color: tint),
                ),
                const SizedBox(width: ForestSpacing.md),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Text(
                        title,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: text.bodyLarge?.copyWith(
                          fontWeight: FontWeight.w500,
                          color: destructive
                              ? ForestColors.danger
                              : ForestColors.textPrimary,
                        ),
                      ),
                      if (subtitle != null)
                        Text(
                          subtitle!,
                          maxLines: 2,
                          overflow: TextOverflow.ellipsis,
                          style: text.bodySmall,
                        ),
                    ],
                  ),
                ),
                if (badgeCount != null && badgeCount! > 0) ...[
                  Container(
                    padding: const EdgeInsets.symmetric(
                        horizontal: 8, vertical: 2),
                    decoration: const BoxDecoration(
                      color: ForestColors.danger,
                      borderRadius: ForestRadii.brPill,
                    ),
                    child: Text(
                      '$badgeCount',
                      style: text.labelSmall
                          ?.copyWith(color: Colors.white, letterSpacing: 0),
                    ),
                  ),
                  const SizedBox(width: ForestSpacing.sm),
                ],
                if (trailing != null)
                  trailing!
                else if (showChevron && onTap != null)
                  const Icon(
                    Icons.arrow_forward_ios_rounded,
                    size: 14,
                    color: ForestColors.mutedGrey,
                  ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
