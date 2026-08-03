import 'package:flutter/material.dart';

import '../../theme/forest_theme.dart';
import 'forest_button.dart';
import 'mint_controls.dart';

class SelectorOption<T> {
  const SelectorOption({
    required this.value,
    required this.label,
    this.subtitle,
    this.trailing,
  });

  final T value;
  final String label;
  final String? subtitle;
  final Widget? trailing;
}

/// Modal single-choice picker.
///
/// Returns the chosen value, or `null` if the sheet was dismissed.
class BottomSheetSelector<T> extends StatefulWidget {
  const BottomSheetSelector({
    super.key,
    required this.title,
    required this.options,
    this.initialValue,
    this.confirmLabel = 'Apply',
  });

  final String title;
  final List<SelectorOption<T>> options;
  final T? initialValue;
  final String confirmLabel;

  static Future<T?> show<T>(
    BuildContext context, {
    required String title,
    required List<SelectorOption<T>> options,
    T? initialValue,
    String confirmLabel = 'Apply',
  }) {
    return showModalBottomSheet<T>(
      context: context,
      isScrollControlled: true,
      backgroundColor: ForestColors.cardWhite,
      builder: (_) => BottomSheetSelector<T>(
        title: title,
        options: options,
        initialValue: initialValue,
        confirmLabel: confirmLabel,
      ),
    );
  }

  @override
  State<BottomSheetSelector<T>> createState() => _BottomSheetSelectorState<T>();
}

class _BottomSheetSelectorState<T> extends State<BottomSheetSelector<T>> {
  late T? _selected = widget.initialValue;

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Padding(
        padding: const EdgeInsets.fromLTRB(
          ForestSpacing.gutter,
          0,
          ForestSpacing.gutter,
          ForestSpacing.gutter,
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(widget.title,
                style: Theme.of(context).textTheme.headlineSmall),
            const SizedBox(height: ForestSpacing.md),
            Flexible(
              child: SingleChildScrollView(
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    for (final option in widget.options)
                      MintRadio<T>(
                        value: option.value,
                        groupValue: _selected,
                        title: option.label,
                        subtitle: option.subtitle,
                        trailing: option.trailing,
                        onChanged: (v) => setState(() => _selected = v),
                      ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: ForestSpacing.lg),
            ForestButton(
              label: widget.confirmLabel,
              onPressed: () => Navigator.of(context).pop(_selected),
            ),
          ],
        ),
      ),
    );
  }
}
