import 'dart:ui';

import 'package:flutter/material.dart';

import '../../theme/forest_theme.dart';

/// A frosted-glass surface.
///
/// The Figma file uses background blur extensively — the app header, the
/// bottom navigation bar, favourite buttons and rating chips over photography
/// are all translucent fills sitting on a backdrop blur.
class GlassPanel extends StatelessWidget {
  const GlassPanel({
    super.key,
    required this.child,
    this.blur = 12,
    this.color = ForestColors.glassWhite,
    this.borderRadius = ForestRadii.brPill,
    this.border,
    this.padding = EdgeInsets.zero,
    this.boxShadow,
  });

  final Widget child;
  final double blur;
  final Color color;
  final BorderRadius borderRadius;
  final BoxBorder? border;
  final EdgeInsetsGeometry padding;
  final List<BoxShadow>? boxShadow;

  @override
  Widget build(BuildContext context) {
    return DecoratedBox(
      decoration: BoxDecoration(
        borderRadius: borderRadius,
        boxShadow: boxShadow,
      ),
      child: ClipRRect(
        borderRadius: borderRadius,
        child: BackdropFilter(
          filter: ImageFilter.blur(sigmaX: blur, sigmaY: blur),
          child: Container(
            padding: padding,
            decoration: BoxDecoration(
              color: color,
              borderRadius: borderRadius,
              border: border,
            ),
            child: child,
          ),
        ),
      ),
    );
  }
}
