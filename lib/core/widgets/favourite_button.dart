import 'package:flutter/material.dart';

import '../../theme/forest_theme.dart';
import 'glass_panel.dart';

/// Frosted circular save/bookmark control that sits over listing imagery.
class FavouriteButton extends StatelessWidget {
  const FavouriteButton({
    super.key,
    required this.isSaved,
    this.onTap,
    this.size = 32,
  });

  final bool isSaved;
  final VoidCallback? onTap;
  final double size;

  @override
  Widget build(BuildContext context) {
    return Semantics(
      button: true,
      toggled: isSaved,
      label: isSaved ? 'Remove from saved' : 'Save',
      child: GlassPanel(
        border: Border.all(color: Colors.white.withValues(alpha: 0.30)),
        child: InkWell(
          onTap: onTap,
          customBorder: const CircleBorder(),
          child: SizedBox(
            width: size,
            height: size,
            child: AnimatedSwitcher(
              duration: ForestMotion.fast,
              transitionBuilder: (child, animation) =>
                  ScaleTransition(scale: animation, child: child),
              child: Icon(
                isSaved ? Icons.favorite_rounded : Icons.favorite_border_rounded,
                key: ValueKey(isSaved),
                size: size * 0.5,
                color: isSaved ? ForestColors.danger : ForestColors.primary,
              ),
            ),
          ),
        ),
      ),
    );
  }
}
