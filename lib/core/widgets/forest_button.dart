import 'package:flutter/material.dart';

import '../../theme/forest_theme.dart';

enum ForestButtonVariant { primary, secondary, mint, ghost, danger }

enum ForestButtonSize { small, medium, large }

/// The primary action control of the design system.
///
/// Buttons are fully-rounded pills in the Figma file; [ForestButtonVariant]
/// covers the fills that appear across the screens.
class ForestButton extends StatelessWidget {
  const ForestButton({
    super.key,
    required this.label,
    this.onPressed,
    this.variant = ForestButtonVariant.primary,
    this.size = ForestButtonSize.large,
    this.icon,
    this.trailingIcon,
    this.expanded = true,
    this.loading = false,
  });

  final String label;
  final VoidCallback? onPressed;
  final ForestButtonVariant variant;
  final ForestButtonSize size;
  final IconData? icon;
  final IconData? trailingIcon;
  final bool expanded;
  final bool loading;

  double get _height => switch (size) {
        ForestButtonSize.small => 40,
        ForestButtonSize.medium => 48,
        ForestButtonSize.large => 56,
      };

  double get _fontSize => switch (size) {
        ForestButtonSize.small => 14,
        ForestButtonSize.medium => 15,
        ForestButtonSize.large => 16,
      };

  EdgeInsets get _padding => switch (size) {
        ForestButtonSize.small => const EdgeInsets.symmetric(horizontal: 16),
        ForestButtonSize.medium => const EdgeInsets.symmetric(horizontal: 20),
        ForestButtonSize.large => const EdgeInsets.symmetric(horizontal: 24),
      };

  ({Color background, Color foreground, Color? border}) get _palette =>
      switch (variant) {
        ForestButtonVariant.primary => (
            background: ForestColors.primary,
            foreground: Colors.white,
            border: null,
          ),
        ForestButtonVariant.secondary => (
            background: Colors.transparent,
            foreground: ForestColors.primary,
            border: ForestColors.border,
          ),
        ForestButtonVariant.mint => (
            background: ForestColors.mint,
            foreground: ForestColors.primary,
            border: null,
          ),
        ForestButtonVariant.ghost => (
            background: Colors.transparent,
            foreground: ForestColors.forestMid,
            border: null,
          ),
        ForestButtonVariant.danger => (
            background: ForestColors.danger,
            foreground: Colors.white,
            border: null,
          ),
      };

  @override
  Widget build(BuildContext context) {
    final palette = _palette;
    final disabled = onPressed == null || loading;

    final content = loading
        ? SizedBox(
            height: _fontSize + 2,
            width: _fontSize + 2,
            child: CircularProgressIndicator(
              strokeWidth: 2,
              valueColor: AlwaysStoppedAnimation(palette.foreground),
            ),
          )
        : Row(
            mainAxisSize: expanded ? MainAxisSize.max : MainAxisSize.min,
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              if (icon != null) ...[
                Icon(icon, size: _fontSize + 2, color: palette.foreground),
                const SizedBox(width: ForestSpacing.sm),
              ],
              Flexible(
                child: Text(
                  label,
                  overflow: TextOverflow.ellipsis,
                  style: Theme.of(context).textTheme.labelLarge?.copyWith(
                        fontSize: _fontSize,
                        color: palette.foreground,
                        fontWeight: FontWeight.w600,
                      ),
                ),
              ),
              if (trailingIcon != null) ...[
                const SizedBox(width: ForestSpacing.sm),
                Icon(trailingIcon,
                    size: _fontSize + 2, color: palette.foreground),
              ],
            ],
          );

    return Semantics(
      button: true,
      enabled: !disabled,
      label: label,
      child: Opacity(
        opacity: disabled && !loading ? 0.45 : 1,
        child: Material(
          color: palette.background,
          shape: StadiumBorder(
            side: palette.border == null
                ? BorderSide.none
                : BorderSide(color: palette.border!),
          ),
          clipBehavior: Clip.antiAlias,
          child: InkWell(
            onTap: disabled ? null : onPressed,
            child: ConstrainedBox(
              constraints: BoxConstraints(
                minHeight: _height,
                minWidth: expanded ? double.infinity : ForestA11y.minTapTarget,
              ),
              child: Padding(padding: _padding, child: Center(child: content)),
            ),
          ),
        ),
      ),
    );
  }
}
