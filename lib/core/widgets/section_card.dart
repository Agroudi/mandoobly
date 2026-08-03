import 'package:flutter/material.dart';

import '../../theme/forest_theme.dart';

/// A titled white container that groups related rows.
///
/// Used heavily across the account module to segment settings and details.
class SectionCard extends StatelessWidget {
  const SectionCard({
    super.key,
    required this.children,
    this.title,
    this.action,
    this.padding = const EdgeInsets.all(ForestSpacing.gutter),
    this.dividers = false,
  });

  final List<Widget> children;
  final String? title;
  final Widget? action;
  final EdgeInsetsGeometry padding;

  /// Insert hairline separators between children.
  final bool dividers;

  @override
  Widget build(BuildContext context) {
    final rows = <Widget>[];
    for (var i = 0; i < children.length; i++) {
      rows.add(children[i]);
      if (dividers && i != children.length - 1) {
        rows.add(const Divider(height: 1, indent: 0, endIndent: 0));
      }
    }

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisSize: MainAxisSize.min,
      children: [
        if (title != null) ...[
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Expanded(
                child: Text(
                  title!,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: Theme.of(context).textTheme.headlineSmall,
                ),
              ),
              ?action,
            ],
          ),
          const SizedBox(height: ForestSpacing.lg),
        ],
        Container(
          width: double.infinity,
          padding: padding,
          decoration: BoxDecoration(
            color: ForestColors.cardWhite,
            borderRadius: ForestRadii.brCard,
            border: Border.all(color: ForestColors.borderStrongAlpha),
            boxShadow: const [
              BoxShadow(
                color: Color(0x0D000000),
                blurRadius: 20,
                offset: Offset(0, 4),
              ),
            ],
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisSize: MainAxisSize.min,
            children: rows,
          ),
        ),
      ],
    );
  }
}

/// Section heading with an optional trailing "View All" affordance.
class SectionHeader extends StatelessWidget {
  const SectionHeader({
    super.key,
    required this.title,
    this.actionLabel,
    this.onAction,
    this.large = false,
  });

  final String title;
  final String? actionLabel;
  final VoidCallback? onAction;

  /// Uses the 24/600 heading instead of 20/600.
  final bool large;

  @override
  Widget build(BuildContext context) {
    final text = Theme.of(context).textTheme;

    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        Expanded(
          child: Text(
            title,
            style: large ? text.headlineMedium : text.headlineSmall,
          ),
        ),
        if (actionLabel != null)
          TextButton(
            onPressed: onAction,
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(actionLabel!),
                const SizedBox(width: ForestSpacing.xs),
                const Icon(Icons.arrow_forward_rounded,
                    size: 14, color: ForestColors.forestMid),
              ],
            ),
          ),
      ],
    );
  }
}
