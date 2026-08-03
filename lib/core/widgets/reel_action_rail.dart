import 'package:flutter/material.dart';

import '../../theme/forest_theme.dart';

/// Vertical like / comment / share / save rail overlaid on a reel.
///
/// Each action is a 48×68 column — glyph over a 12pt caption — matching the
/// Figma reels frame.
class ReelActionRail extends StatelessWidget {
  const ReelActionRail({
    super.key,
    required this.likes,
    required this.comments,
    required this.shares,
    this.isLiked = false,
    this.isSaved = false,
    this.onLike,
    this.onComment,
    this.onShare,
    this.onSave,
  });

  final String likes;
  final String comments;
  final String shares;
  final bool isLiked;
  final bool isSaved;
  final VoidCallback? onLike;
  final VoidCallback? onComment;
  final VoidCallback? onShare;
  final VoidCallback? onSave;

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        _RailAction(
          icon: isLiked ? Icons.favorite_rounded : Icons.favorite_border_rounded,
          label: likes,
          tint: isLiked ? ForestColors.danger : Colors.white,
          semanticLabel: isLiked ? 'Unlike' : 'Like',
          onTap: onLike,
        ),
        const SizedBox(height: ForestSpacing.xl),
        _RailAction(
          icon: Icons.mode_comment_outlined,
          label: comments,
          semanticLabel: 'Comments',
          onTap: onComment,
        ),
        const SizedBox(height: ForestSpacing.xl),
        _RailAction(
          icon: Icons.reply_rounded,
          label: shares,
          semanticLabel: 'Share',
          onTap: onShare,
        ),
        const SizedBox(height: ForestSpacing.xl),
        _RailAction(
          icon: isSaved ? Icons.bookmark_rounded : Icons.bookmark_border_rounded,
          label: 'Save',
          tint: isSaved ? ForestColors.mint : Colors.white,
          semanticLabel: isSaved ? 'Remove from saved' : 'Save',
          onTap: onSave,
        ),
      ],
    );
  }
}

class _RailAction extends StatelessWidget {
  const _RailAction({
    required this.icon,
    required this.label,
    required this.semanticLabel,
    this.tint = Colors.white,
    this.onTap,
  });

  final IconData icon;
  final String label;
  final String semanticLabel;
  final Color tint;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    return Semantics(
      button: true,
      label: '$semanticLabel, $label',
      excludeSemantics: true,
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(ForestRadii.banner),
        child: SizedBox(
          width: 48,
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              // Soft drop shadow keeps glyphs legible over bright video.
              Icon(
                icon,
                size: 28,
                color: tint,
                shadows: const [
                  Shadow(color: Color(0x66000000), blurRadius: 8),
                ],
              ),
              const SizedBox(height: ForestSpacing.xs),
              Text(
                label,
                style: Theme.of(context).textTheme.bodySmall?.copyWith(
                      color: Colors.white,
                      shadows: const [
                        Shadow(color: Color(0x66000000), blurRadius: 8),
                      ],
                    ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
