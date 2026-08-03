import 'package:flutter/material.dart';

import '../../theme/forest_theme.dart';

/// Labelled switch row.
class MintSwitch extends StatelessWidget {
  const MintSwitch({
    super.key,
    required this.value,
    required this.onChanged,
    this.title,
    this.subtitle,
  });

  final bool value;
  final ValueChanged<bool>? onChanged;
  final String? title;
  final String? subtitle;

  @override
  Widget build(BuildContext context) {
    final control = Switch(value: value, onChanged: onChanged);
    if (title == null) return control;

    final text = Theme.of(context).textTheme;

    return Semantics(
      toggled: value,
      label: title,
      excludeSemantics: true,
      child: InkWell(
        onTap: onChanged == null ? null : () => onChanged!(!value),
        borderRadius: BorderRadius.circular(ForestRadii.banner),
        child: ConstrainedBox(
          constraints:
              const BoxConstraints(minHeight: ForestA11y.minTapTarget),
          child: Padding(
            padding: const EdgeInsets.symmetric(vertical: 6),
            child: Row(
              children: [
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Text(
                        title!,
                        style: text.bodyLarge
                            ?.copyWith(fontWeight: FontWeight.w500),
                      ),
                      if (subtitle != null)
                        Text(subtitle!, style: text.bodySmall),
                    ],
                  ),
                ),
                const SizedBox(width: ForestSpacing.md),
                control,
              ],
            ),
          ),
        ),
      ),
    );
  }
}

/// Labelled checkbox row.
class MintCheckbox extends StatelessWidget {
  const MintCheckbox({
    super.key,
    required this.value,
    required this.onChanged,
    this.title,
    this.subtitle,
  });

  final bool value;
  final ValueChanged<bool?>? onChanged;
  final String? title;
  final String? subtitle;

  @override
  Widget build(BuildContext context) {
    final control = Checkbox(value: value, onChanged: onChanged);
    if (title == null) return control;

    final text = Theme.of(context).textTheme;

    return Semantics(
      checked: value,
      label: title,
      excludeSemantics: true,
      child: InkWell(
        onTap: onChanged == null ? null : () => onChanged!(!value),
        borderRadius: BorderRadius.circular(ForestRadii.banner),
        child: ConstrainedBox(
          constraints:
              const BoxConstraints(minHeight: ForestA11y.minTapTarget),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              control,
              const SizedBox(width: ForestSpacing.sm),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text(title!, style: text.bodyMedium),
                    if (subtitle != null)
                      Text(subtitle!, style: text.bodySmall),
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

/// Labelled radio row for single-choice groups.
class MintRadio<T> extends StatelessWidget {
  const MintRadio({
    super.key,
    required this.value,
    required this.groupValue,
    required this.onChanged,
    required this.title,
    this.subtitle,
    this.trailing,
  });

  final T value;
  final T? groupValue;
  final ValueChanged<T?>? onChanged;
  final String title;
  final String? subtitle;
  final Widget? trailing;

  @override
  Widget build(BuildContext context) {
    final text = Theme.of(context).textTheme;
    final selected = value == groupValue;

    return Semantics(
      inMutuallyExclusiveGroup: true,
      checked: selected,
      label: title,
      excludeSemantics: true,
      child: InkWell(
        onTap: onChanged == null ? null : () => onChanged!(value),
        borderRadius: BorderRadius.circular(ForestRadii.banner),
        child: ConstrainedBox(
          constraints:
              const BoxConstraints(minHeight: ForestA11y.minTapTarget),
          child: Padding(
            padding: const EdgeInsets.symmetric(vertical: 4),
            child: Row(
              children: [
                // Custom indicator — Radio's own group API is deprecated in
                // favour of RadioGroup, and this keeps the visual on-token.
                AnimatedContainer(
                  duration: ForestMotion.fast,
                  width: 22,
                  height: 22,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    border: Border.all(
                      color: selected
                          ? ForestColors.forestAccent
                          : ForestColors.border,
                      width: selected ? 6 : 1.5,
                    ),
                  ),
                ),
                const SizedBox(width: ForestSpacing.md),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Text(
                        title,
                        style: text.bodyLarge
                            ?.copyWith(fontWeight: FontWeight.w500),
                      ),
                      if (subtitle != null)
                        Text(subtitle!, style: text.bodySmall),
                    ],
                  ),
                ),
                ?trailing,
              ],
            ),
          ),
        ),
      ),
    );
  }
}
