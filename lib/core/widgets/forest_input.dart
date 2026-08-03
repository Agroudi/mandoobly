import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../../theme/forest_theme.dart';

/// Labelled text field following the design system's 24-radius input style.
class ForestInput extends StatefulWidget {
  const ForestInput({
    super.key,
    this.label,
    this.hintText,
    this.controller,
    this.prefixIcon,
    this.suffixIcon,
    this.onSuffixTap,
    this.obscureText = false,
    this.keyboardType,
    this.textInputAction,
    this.maxLines = 1,
    this.minLines,
    this.validator,
    this.enabled = true,
    this.helperText,
    this.inputFormatters,
    this.onChanged,
    this.autofillHints,
  });

  final String? label;
  final String? hintText;
  final TextEditingController? controller;
  final IconData? prefixIcon;
  final IconData? suffixIcon;
  final VoidCallback? onSuffixTap;
  final bool obscureText;
  final TextInputType? keyboardType;
  final TextInputAction? textInputAction;
  final int maxLines;
  final int? minLines;
  final String? Function(String?)? validator;
  final bool enabled;
  final String? helperText;
  final List<TextInputFormatter>? inputFormatters;
  final ValueChanged<String>? onChanged;
  final Iterable<String>? autofillHints;

  @override
  State<ForestInput> createState() => _ForestInputState();
}

class _ForestInputState extends State<ForestInput> {
  late bool _obscured = widget.obscureText;

  @override
  Widget build(BuildContext context) {
    final text = Theme.of(context).textTheme;

    // A password field owns its own visibility toggle.
    final Widget? suffix;
    if (widget.obscureText) {
      suffix = IconButton(
        icon: Icon(
          _obscured
              ? Icons.visibility_outlined
              : Icons.visibility_off_outlined,
          size: 20,
          color: ForestColors.textSecondary,
        ),
        tooltip: _obscured ? 'Show password' : 'Hide password',
        onPressed: () => setState(() => _obscured = !_obscured),
      );
    } else if (widget.suffixIcon != null) {
      suffix = IconButton(
        icon: Icon(widget.suffixIcon,
            size: 20, color: ForestColors.textSecondary),
        onPressed: widget.onSuffixTap,
      );
    } else {
      suffix = null;
    }

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        if (widget.label != null) ...[
          Text(
            widget.label!,
            style: text.titleSmall?.copyWith(color: ForestColors.textSecondary),
          ),
          const SizedBox(height: ForestSpacing.sm),
        ],
        TextFormField(
          controller: widget.controller,
          obscureText: _obscured,
          enabled: widget.enabled,
          keyboardType: widget.keyboardType,
          textInputAction: widget.textInputAction,
          maxLines: _obscured ? 1 : widget.maxLines,
          minLines: widget.minLines,
          validator: widget.validator,
          inputFormatters: widget.inputFormatters,
          onChanged: widget.onChanged,
          autofillHints: widget.autofillHints,
          style: text.bodyLarge,
          decoration: InputDecoration(
            hintText: widget.hintText,
            helperText: widget.helperText,
            prefixIcon: widget.prefixIcon == null
                ? null
                : Padding(
                    padding: const EdgeInsets.only(left: 20, right: 12),
                    child: Icon(widget.prefixIcon,
                        size: 20, color: ForestColors.textSecondary),
                  ),
            prefixIconConstraints:
                const BoxConstraints(minWidth: 0, minHeight: 0),
            suffixIcon: suffix,
            // Multi-line fields read better with a softer radius.
            border: widget.maxLines > 1
                ? OutlineInputBorder(
                    borderRadius: BorderRadius.circular(ForestRadii.tile),
                    borderSide: const BorderSide(color: ForestColors.border),
                  )
                : null,
          ),
        ),
      ],
    );
  }
}
