import 'package:flutter/material.dart';

import '../../theme/forest_theme.dart';
import 'network_photo.dart';

/// Circular avatar with an optional camera affordance and verification tick.
class AvatarWithEdit extends StatelessWidget {
  const AvatarWithEdit({
    super.key,
    required this.imageUrl,
    this.size = 96,
    this.onEdit,
    this.isVerified = false,
    this.ringColor = ForestColors.forestAccent,
  });

  final String imageUrl;
  final double size;
  final VoidCallback? onEdit;
  final bool isVerified;
  final Color ringColor;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: size,
      height: size,
      child: Stack(
        clipBehavior: Clip.none,
        children: [
          Container(
            width: size,
            height: size,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              border: Border.all(color: ringColor, width: 2),
            ),
            padding: const EdgeInsets.all(2),
            child: ClipOval(
              child: NetworkPhoto(url: imageUrl, width: size, height: size),
            ),
          ),
          if (onEdit != null)
            Positioned(
              right: 0,
              bottom: 0,
              child: Semantics(
                button: true,
                label: 'Change photo',
                child: Material(
                  color: ForestColors.primary,
                  shape: CircleBorder(
                    side: BorderSide(
                      color: ForestColors.background,
                      width: 2,
                    ),
                  ),
                  clipBehavior: Clip.antiAlias,
                  child: InkWell(
                    onTap: onEdit,
                    child: SizedBox(
                      width: size * 0.32,
                      height: size * 0.32,
                      child: Icon(
                        Icons.photo_camera_rounded,
                        size: size * 0.16,
                        color: Colors.white,
                      ),
                    ),
                  ),
                ),
              ),
            )
          else if (isVerified)
            Positioned(
              right: 0,
              bottom: 4,
              child: Container(
                padding: const EdgeInsets.all(2),
                decoration: BoxDecoration(
                  color: ForestColors.background,
                  shape: BoxShape.circle,
                ),
                child: Icon(
                  Icons.verified_rounded,
                  size: size * 0.24,
                  color: ForestColors.verified,
                ),
              ),
            ),
        ],
      ),
    );
  }
}

/// Overlapping avatar row with a "+N" overflow chip.
class AvatarStack extends StatelessWidget {
  const AvatarStack({
    super.key,
    required this.imageUrls,
    this.size = 32,
    this.maxVisible = 4,
    this.label,
  });

  final List<String> imageUrls;
  final double size;
  final int maxVisible;
  final String? label;

  @override
  Widget build(BuildContext context) {
    final visible = imageUrls.take(maxVisible).toList();
    final overflow = imageUrls.length - visible.length;
    final overlap = size * 0.32;

    return Semantics(
      label: label ?? '${imageUrls.length} people',
      excludeSemantics: true,
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          SizedBox(
            height: size,
            width: visible.isEmpty
                ? 0
                : size + (visible.length - 1) * (size - overlap),
            child: Stack(
              children: [
                for (var i = 0; i < visible.length; i++)
                  Positioned(
                    left: i * (size - overlap),
                    child: Container(
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        border: Border.all(
                          color: ForestColors.background,
                          width: 2,
                        ),
                      ),
                      child: ClipOval(
                        child: NetworkPhoto(
                          url: visible[i],
                          width: size,
                          height: size,
                        ),
                      ),
                    ),
                  ),
              ],
            ),
          ),
          if (overflow > 0) ...[
            const SizedBox(width: ForestSpacing.sm),
            Text(
              '+$overflow',
              style: Theme.of(context).textTheme.labelMedium,
            ),
          ],
          if (label != null) ...[
            const SizedBox(width: ForestSpacing.sm),
            Flexible(
              child: Text(
                label!,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: Theme.of(context).textTheme.bodySmall,
              ),
            ),
          ],
        ],
      ),
    );
  }
}
