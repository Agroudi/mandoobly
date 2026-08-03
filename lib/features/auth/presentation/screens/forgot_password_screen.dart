import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../../../core/widgets/widgets.dart';
import '../../../../routing/app_routes.dart';
import '../../../../theme/forest_theme.dart';

class ForgotPasswordScreen extends StatefulWidget {
  const ForgotPasswordScreen({super.key});

  @override
  State<ForgotPasswordScreen> createState() => _ForgotPasswordScreenState();
}

class _ForgotPasswordScreenState extends State<ForgotPasswordScreen> {
  final _formKey = GlobalKey<FormState>();
  final _email = TextEditingController();
  bool _submitting = false;
  bool _sent = false;

  @override
  void dispose() {
    _email.dispose();
    super.dispose();
  }

  Future<void> _submit() async {
    if (!_formKey.currentState!.validate()) return;

    setState(() => _submitting = true);
    await Future<void>.delayed(const Duration(milliseconds: 800));
    if (!mounted) return;
    setState(() {
      _submitting = false;
      _sent = true;
    });
  }

  @override
  Widget build(BuildContext context) {
    final text = Theme.of(context).textTheme;

    if (_sent) {
      return AppScaffold(
        title: '',
        body: EmptyState(
          icon: Icons.mark_email_read_outlined,
          title: 'Check your inbox',
          message: 'We sent reset instructions to ${_email.text.trim()}. '
              'The link expires in 30 minutes.',
          actionLabel: 'Back to sign in',
          onAction: () => context.go(AppRoutes.signIn),
        ),
      );
    }

    return AppScaffold(
      title: '',
      body: Form(
        key: _formKey,
        child: ListView(
          children: [
            const SizedBox(height: ForestSpacing.sm),
            Text('Reset your password', style: text.displayLarge),
            const SizedBox(height: ForestSpacing.sm),
            Text(
              'Enter the email on your account and we will send a secure '
              'reset link.',
              style: text.bodyLarge?.copyWith(color: ForestColors.textSecondary),
            ),
            const SizedBox(height: ForestSpacing.section),
            ForestInput(
              label: 'Email address',
              hintText: 'you@example.com',
              controller: _email,
              prefixIcon: Icons.mail_outline_rounded,
              keyboardType: TextInputType.emailAddress,
              autofillHints: const [AutofillHints.email],
              validator: (v) {
                if (v == null || v.trim().isEmpty) {
                  return 'Enter your email address';
                }
                if (!v.contains('@') || !v.contains('.')) {
                  return 'Enter a valid email address';
                }
                return null;
              },
            ),
            const SizedBox(height: ForestSpacing.xl),
            ForestButton(
              label: 'Send reset link',
              loading: _submitting,
              onPressed: _submit,
            ),
            const SizedBox(height: ForestSpacing.lg),
            Center(
              child: TextButton(
                onPressed: () => context.pop(),
                child: const Text('Back to sign in'),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
