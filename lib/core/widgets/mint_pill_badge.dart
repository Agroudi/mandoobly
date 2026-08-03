import 'package:flutter/material.dart';

import '../../theme/forest_theme.dart';
import 'glass_panel.dart';

enum MintPillTone { mint, forest, glass, outline, gold }

/// Small rounded label — "AI POWERED", "EXCLUSIVE OFFER", "New", category tags.
class MintPillBadge extends StatelessWidget {
  const MintPillBadge({
    super.key,
    required this.label,
    this.icon,
    this.tone = MintPillTone.mint,
    this.uppercase = false,
    this.dense = false,
  });

  final String label;
  final IconData? icon;
  final MintPillTone tone;
  final bool uppercase;
  final bool dense;

  @override
  Widget build(BuildContext context) {
    final text = uppercase ? label.toUpperCase() : label;
    final style = Theme.of(context).textTheme.labelMedium?.copyWith(
          fontSize: dense ? 10 : 12,
          fontWeight: FontWeight.w600,
          letterSpacing: uppercase ? 1.2 : 0.24,
          color: _foreground,
        );

    final padding = EdgeInsets.symmetric(
      horizontal: dense ? 8 : 12,
      vertical: dense ? 2 : 4,
    );

    final content = Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        if (icon != null) ...[
          Icon(icon, size: dense ? 11 : 13, color: _foreground),
          const SizedBox(width: ForestSpacing.xs),
        ],
        Flexible(
          child: Text(
            text,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: style,
          ),
        ),
      ],
    );

    if (tone == MintPillTone.glass) {
      return GlassPanel(
        color: Colors.white.withValues(alpha: 0.10),
        padding: padding,
        border: Border.all(color: Colors.white.withValues(alpha: 0.20)),
        child: content,
      );
    }

    return Container(
      padding: padding,
      decoration: BoxDecoration(
        color: _background,
        borderRadius: ForestRadii.brPill,
        border: tone == MintPillTone.outline
            ? Border.all(color: ForestColors.border)
            : null,
      ),
      child: content,
    );
  }

  Color get _background => switch (tone) {
        MintPillTone.mint => ForestColors.mint,
        MintPillTone.forest => ForestColors.primary,
        MintPillTone.gold => ForestColors.gold.withValues(alpha: 0.15),
        MintPillTone.outline || MintPillTone.glass => Colors.transparent,
      };

  Color get _foreground => switch (tone) {
        MintPillTone.mint => ForestColors.forestAccent,
        MintPillTone.forest => Colors.white,
        MintPillTone.gold => ForestColors.gold,
        MintPillTone.outline => ForestColors.textSecondary,
        MintPillTone.glass => Colors.white,
      };
}
