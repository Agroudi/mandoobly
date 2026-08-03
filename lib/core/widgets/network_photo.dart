import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';

import '../../theme/forest_theme.dart';
import 'skeleton_shimmer.dart';

/// Image loader used everywhere in the app.
///
/// Accepts either a bundled asset path or a remote URL, so screens can be
/// written against a single API while the mock data ships the real design
/// exports from Figma. Remote images are cached; both share the same
/// shimmer placeholder and failure state.
class NetworkPhoto extends StatelessWidget {
  const NetworkPhoto({
    super.key,
    required this.url,
    this.width,
    this.height,
    this.fit = BoxFit.cover,
    this.borderRadius = BorderRadius.zero,
  });

  final String url;
  final double? width;
  final double? height;
  final BoxFit fit;
  final BorderRadius borderRadius;

  bool get _isRemote => url.startsWith('http');

  @override
  Widget build(BuildContext context) {
    final Widget image;

    if (_isRemote) {
      image = CachedNetworkImage(
        imageUrl: url,
        width: width,
        height: height,
        fit: fit,
        fadeInDuration: ForestMotion.standard,
        placeholder: (context, _) => _placeholder,
        errorWidget: (context, _, _) => _error,
      );
    } else {
      image = Image.asset(
        url,
        width: width,
        height: height,
        fit: fit,
        errorBuilder: (context, _, _) => _error,
      );
    }

    return ClipRRect(borderRadius: borderRadius, child: image);
  }

  Widget get _placeholder =>
      SkeletonShimmer(width: width, height: height ?? 120, radius: 0);

  Widget get _error => Container(
        width: width,
        height: height,
        color: ForestColors.surfaceTile,
        child: const Icon(
          Icons.image_not_supported_outlined,
          color: ForestColors.mutedGrey,
          size: 28,
        ),
      );
}
