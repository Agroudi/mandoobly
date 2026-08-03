import 'package:flutter/material.dart';

import '../../theme/forest_theme.dart';

/// The AI-assisted search field.
///
/// Geometry follows the Figma "Section - AI Search Bar" frame: a 74pt tall
/// 24-radius field on `#F3F3F3` with a hairline border, a 22pt leading glyph
/// and a 34pt circular submit button.
class AISearchBar extends StatefulWidget {
  const AISearchBar({
    super.key,
    this.hintText = 'I need a villa with pool',
    this.controller,
    this.onSubmitted,
    this.onTap,
    this.readOnly = false,
    this.autofocus = false,
    this.leadingIcon = Icons.auto_awesome_rounded,
  });

  final String hintText;
  final TextEditingController? controller;
  final ValueChanged<String>? onSubmitted;
  final VoidCallback? onTap;

  /// When true the bar behaves as a button — used on screens that push a
  /// dedicated search experience instead of editing in place.
  final bool readOnly;
  final bool autofocus;
  final IconData leadingIcon;

  @override
  State<AISearchBar> createState() => _AISearchBarState();
}

class _AISearchBarState extends State<AISearchBar> {
  late final TextEditingController _controller =
      widget.controller ?? TextEditingController();
  bool _ownsController = false;

  @override
  void initState() {
    super.initState();
    _ownsController = widget.controller == null;
  }

  @override
  void dispose() {
    if (_ownsController) _controller.dispose();
    super.dispose();
  }

  void _submit() => widget.onSubmitted?.call(_controller.text);

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 74,
      decoration: BoxDecoration(
        color: ForestColors.surfaceMuted,
        borderRadius: ForestRadii.brInput,
        border: Border.all(color: ForestColors.border),
        boxShadow: ForestShadows.card,
      ),
      padding: const EdgeInsets.symmetric(horizontal: ForestSpacing.xl),
      child: Row(
        children: [
          Icon(widget.leadingIcon, size: 22, color: ForestColors.primary),
          const SizedBox(width: ForestSpacing.lg),
          Expanded(
            child: TextField(
              controller: _controller,
              readOnly: widget.readOnly,
              autofocus: widget.autofocus,
              onTap: widget.onTap,
              onSubmitted: (_) => _submit(),
              textInputAction: TextInputAction.search,
              style: Theme.of(context).textTheme.bodyLarge,
              decoration: InputDecoration(
                hintText: widget.hintText,
                hintStyle: Theme.of(context).textTheme.bodyLarge?.copyWith(
                      color:
                          ForestColors.textSecondary.withValues(alpha: 0.60),
                    ),
                border: InputBorder.none,
                enabledBorder: InputBorder.none,
                focusedBorder: InputBorder.none,
                filled: false,
                isDense: true,
                contentPadding: EdgeInsets.zero,
              ),
            ),
          ),
          const SizedBox(width: ForestSpacing.sm),
          Semantics(
            button: true,
            label: 'Search with AI',
            child: Material(
              color: ForestColors.primary,
              shape: const CircleBorder(),
              clipBehavior: Clip.antiAlias,
              child: InkWell(
                onTap: _submit,
                child: const SizedBox(
                  width: 34,
                  height: 34,
                  child: Icon(Icons.arrow_forward_rounded,
                      size: 18, color: Colors.white),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
