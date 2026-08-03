import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../../theme/forest_theme.dart';

/// Row of single-character boxes for one-time-passcode entry.
///
/// Focus advances on input and retreats on backspace; pasting a full code
/// fills every box.
class OTPInputRow extends StatefulWidget {
  const OTPInputRow({
    super.key,
    this.length = 6,
    this.onCompleted,
    this.onChanged,
    this.hasError = false,
  });

  final int length;
  final ValueChanged<String>? onCompleted;
  final ValueChanged<String>? onChanged;
  final bool hasError;

  @override
  State<OTPInputRow> createState() => _OTPInputRowState();
}

class _OTPInputRowState extends State<OTPInputRow> {
  late final List<TextEditingController> _controllers = List.generate(
    widget.length,
    (_) => TextEditingController(),
  );
  late final List<FocusNode> _nodes = List.generate(
    widget.length,
    (_) => FocusNode(),
  );

  @override
  void dispose() {
    for (final c in _controllers) {
      c.dispose();
    }
    for (final n in _nodes) {
      n.dispose();
    }
    super.dispose();
  }

  String get _code => _controllers.map((c) => c.text).join();

  void _onChanged(int index, String value) {
    // Handle a pasted code arriving in a single field.
    if (value.length > 1) {
      final digits = value.replaceAll(RegExp(r'\D'), '');
      for (var i = 0; i < widget.length; i++) {
        _controllers[i].text = i < digits.length ? digits[i] : '';
      }
      final next = digits.length.clamp(0, widget.length - 1);
      _nodes[next].requestFocus();
    } else if (value.isNotEmpty && index < widget.length - 1) {
      _nodes[index + 1].requestFocus();
    }

    setState(() {});
    widget.onChanged?.call(_code);
    if (_code.length == widget.length) {
      _nodes[index].unfocus();
      widget.onCompleted?.call(_code);
    }
  }

  KeyEventResult _onKey(int index, KeyEvent event) {
    if (event is KeyDownEvent &&
        event.logicalKey == LogicalKeyboardKey.backspace &&
        _controllers[index].text.isEmpty &&
        index > 0) {
      _controllers[index - 1].clear();
      _nodes[index - 1].requestFocus();
      setState(() {});
      return KeyEventResult.handled;
    }
    return KeyEventResult.ignored;
  }

  @override
  Widget build(BuildContext context) {
    return Semantics(
      label: 'Verification code, ${widget.length} digits',
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: List.generate(widget.length, (i) {
          final filled = _controllers[i].text.isNotEmpty;
          final focused = _nodes[i].hasFocus;

          return Flexible(
            child: Padding(
              padding: EdgeInsets.only(right: i == widget.length - 1 ? 0 : 10),
              child: AspectRatio(
                aspectRatio: 0.82,
                child: Focus(
                  onKeyEvent: (_, event) => _onKey(i, event),
                  child: AnimatedContainer(
                    duration: ForestMotion.fast,
                    decoration: BoxDecoration(
                      color: filled
                          ? ForestColors.mint.withValues(alpha: 0.35)
                          : ForestColors.surfaceMuted,
                      borderRadius:
                          BorderRadius.circular(ForestRadii.banner),
                      border: Border.all(
                        color: widget.hasError
                            ? ForestColors.danger
                            : focused
                                ? ForestColors.forestAccent
                                : ForestColors.border,
                        width: focused || widget.hasError ? 2 : 1,
                      ),
                    ),
                    child: TextField(
                      controller: _controllers[i],
                      focusNode: _nodes[i],
                      onChanged: (v) => _onChanged(i, v),
                      keyboardType: TextInputType.number,
                      textAlign: TextAlign.center,
                      maxLength: 1,
                      showCursor: false,
                      style: Theme.of(context).textTheme.headlineLarge,
                      decoration: const InputDecoration(
                        counterText: '',
                        filled: false,
                        border: InputBorder.none,
                        enabledBorder: InputBorder.none,
                        focusedBorder: InputBorder.none,
                        contentPadding: EdgeInsets.zero,
                      ),
                    ),
                  ),
                ),
              ),
            ),
          );
        }),
      ),
    );
  }
}
