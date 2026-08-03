import 'dart:async';

import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../../../core/widgets/widgets.dart';
import '../../../../routing/app_routes.dart';
import '../../../../theme/forest_theme.dart';

/// Six-digit verification step with a resend countdown.
class OtpScreen extends StatefulWidget {
  const OtpScreen({super.key, this.destination = 'alex.sterling@mandobly.com'});

  final String destination;

  @override
  State<OtpScreen> createState() => _OtpScreenState();
}

class _OtpScreenState extends State<OtpScreen> {
  static const _resendSeconds = 45;

  Timer? _timer;
  int _secondsLeft = _resendSeconds;
  String _code = '';
  bool _hasError = false;
  bool _submitting = false;

  @override
  void initState() {
    super.initState();
    _startCountdown();
  }

  void _startCountdown() {
    _timer?.cancel();
    setState(() => _secondsLeft = _resendSeconds);
    _timer = Timer.periodic(const Duration(seconds: 1), (timer) {
      if (!mounted) return;
      if (_secondsLeft <= 1) {
        timer.cancel();
        setState(() => _secondsLeft = 0);
      } else {
        setState(() => _secondsLeft--);
      }
    });
  }

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }

  Future<void> _verify() async {
    if (_code.length < 6) {
      setState(() => _hasError = true);
      return;
    }

    setState(() {
      _hasError = false;
      _submitting = true;
    });
    await Future<void>.delayed(const Duration(milliseconds: 700));
    if (!mounted) return;
    setState(() => _submitting = false);
    context.go(AppRoutes.home);
  }

  @override
  Widget build(BuildContext context) {
    final text = Theme.of(context).textTheme;

    return AppScaffold(
      title: '',
      body: ListView(
        children: [
          const SizedBox(height: ForestSpacing.sm),
          Container(
            width: 64,
            height: 64,
            decoration: BoxDecoration(
              color: ForestColors.mint,
              borderRadius: BorderRadius.circular(ForestRadii.tile),
            ),
            child: const Icon(Icons.mark_email_read_outlined,
                size: 28, color: ForestColors.forestAccent),
          ),
          const SizedBox(height: ForestSpacing.xl),
          Text('Verify your email', style: text.displayLarge),
          const SizedBox(height: ForestSpacing.sm),
          Text.rich(
            TextSpan(
              style: text.bodyLarge?.copyWith(
                color: ForestColors.textSecondary,
              ),
              children: [
                const TextSpan(text: 'We sent a six-digit code to '),
                TextSpan(
                  text: widget.destination,
                  style: text.bodyLarge?.copyWith(
                    fontWeight: FontWeight.w700,
                    color: ForestColors.textPrimary,
                  ),
                ),
                const TextSpan(text: '.'),
              ],
            ),
          ),
          const SizedBox(height: ForestSpacing.section),
          OTPInputRow(
            hasError: _hasError,
            onChanged: (code) => setState(() {
              _code = code;
              _hasError = false;
            }),
            onCompleted: (_) => _verify(),
          ),
          if (_hasError) ...[
            const SizedBox(height: ForestSpacing.md),
            Row(
              children: [
                const Icon(Icons.error_outline_rounded,
                    size: 16, color: ForestColors.danger),
                const SizedBox(width: ForestSpacing.sm),
                Text(
                  'Enter all six digits to continue.',
                  style: text.bodyMedium?.copyWith(color: ForestColors.danger),
                ),
              ],
            ),
          ],
          const SizedBox(height: ForestSpacing.section),
          ForestButton(
            label: 'Verify',
            loading: _submitting,
            onPressed: _verify,
          ),
          const SizedBox(height: ForestSpacing.lg),
          Center(
            child: _secondsLeft > 0
                ? Text(
                    'Resend code in ${_secondsLeft}s',
                    style: text.bodyMedium,
                  )
                : TextButton(
                    onPressed: _startCountdown,
                    child: const Text('Resend code'),
                  ),
          ),
        ],
      ),
    );
  }
}
