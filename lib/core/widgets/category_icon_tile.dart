import 'package:flutter/material.dart';

import '../../theme/forest_theme.dart';

/// A 64pt rounded icon tile with a caption, used in the category rails.
class CategoryIconTile extends StatelessWidget {
  const CategoryIconTile({
    super.key,
    required this.icon,
    required this.label,
    this.onTap,
    this.selected = false,
  });

  final IconData icon;
  final String label;
  final VoidCallback? onTap;
  final bool selected;

  @override
  Widget build(BuildContext context) {
    return Semantics(
      button: true,
      selected: selected,
      label: label,
      excludeSemantics: true,
      child: InkWell(
        onTap: onTap,
        borderRadius: ForestRadii.brTile,
        child: SizedBox(
          width: 64,
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              AnimatedContainer(
                duration: ForestMotion.standard,
                curve: ForestMotion.curve,
                width: 64,
                height: 64,
                decoration: BoxDecoration(
                  color: selected
                      ? ForestColors.primary
                      : ForestColors.surfaceTile,
                  borderRadius: ForestRadii.brTile,
                ),
                child: Icon(
                  icon,
                  size: 22,
                  color:
                      selected ? ForestColors.mint : ForestColors.textStrong,
                ),
              ),
              const SizedBox(height: ForestSpacing.sm),
              Text(
                label,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                textAlign: TextAlign.center,
                style: Theme.of(context).textTheme.labelMedium?.copyWith(
                      color: ForestColors.textStrong,
                      letterSpacing: 0,
                    ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
