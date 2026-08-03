import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../../../core/widgets/widgets.dart';
import '../../../../routing/app_routes.dart';
import '../../../../theme/forest_theme.dart';
import '../widgets/auth_footer.dart';

class SignInScreen extends StatefulWidget {
  const SignInScreen({super.key});

  @override
  State<SignInScreen> createState() => _SignInScreenState();
}

class _SignInScreenState extends State<SignInScreen> {
  final _formKey = GlobalKey<FormState>();
  final _email = TextEditingController();
  final _password = TextEditingController();
  bool _remember = true;
  bool _submitting = false;

  @override
  void dispose() {
    _email.dispose();
    _password.dispose();
    super.dispose();
  }

  Future<void> _submit() async {
    if (!_formKey.currentState!.validate()) return;

    setState(() => _submitting = true);
    await Future<void>.delayed(const Duration(milliseconds: 800));
    if (!mounted) return;
    setState(() => _submitting = false);
    context.go(AppRoutes.home);
  }

  @override
  Widget build(BuildContext context) {
    final text = Theme.of(context).textTheme;

    return AppScaffold(
      title: '',
      body: Form(
        key: _formKey,
        child: ListView(
          children: [
            const SizedBox(height: ForestSpacing.sm),
            Text('Welcome back', style: text.displayLarge),
            const SizedBox(height: ForestSpacing.sm),
            Text(
              'Sign in to pick up where you left off.',
              style: text.bodyLarge?.copyWith(color: ForestColors.textSecondary),
            ),
            const SizedBox(height: ForestSpacing.section),
            ForestInput(
              label: 'Email address',
              hintText: 'you@example.com',
              controller: _email,
              prefixIcon: Icons.mail_outline_rounded,
              keyboardType: TextInputType.emailAddress,
              textInputAction: TextInputAction.next,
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
            const SizedBox(height: ForestSpacing.lg),
            ForestInput(
              label: 'Password',
              hintText: 'Your password',
              controller: _password,
              prefixIcon: Icons.lock_outline_rounded,
              obscureText: true,
              textInputAction: TextInputAction.done,
              autofillHints: const [AutofillHints.password],
              validator: (v) => (v == null || v.length < 8)
                  ? 'Passwords are at least 8 characters'
                  : null,
            ),
            const SizedBox(height: ForestSpacing.sm),
            Row(
              children: [
                Expanded(
                  child: MintCheckbox(
                    value: _remember,
                    title: 'Keep me signed in',
                    onChanged: (v) => setState(() => _remember = v ?? false),
                  ),
                ),
                TextButton(
                  onPressed: () => context.push(AppRoutes.forgotPassword),
                  child: const Text('Forgot?'),
                ),
              ],
            ),
            const SizedBox(height: ForestSpacing.lg),
            ForestButton(
              label: 'Sign in',
              loading: _submitting,
              onPressed: _submit,
            ),
            const SizedBox(height: ForestSpacing.xl),
            const AuthDivider(),
            const SizedBox(height: ForestSpacing.xl),
            const SocialAuthRow(),
            const SizedBox(height: ForestSpacing.section),
            AuthFooter(
              prompt: 'New to Mandobly?',
              actionLabel: 'Create an account',
              onAction: () => context.push(AppRoutes.signUp),
            ),
            const SizedBox(height: ForestSpacing.xl),
          ],
        ),
      ),
    );
  }
}
