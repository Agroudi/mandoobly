import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../../../core/widgets/widgets.dart';
import '../../../../routing/app_routes.dart';
import '../../../../theme/forest_theme.dart';
import '../widgets/auth_footer.dart';

class SignUpScreen extends StatefulWidget {
  const SignUpScreen({super.key});

  @override
  State<SignUpScreen> createState() => _SignUpScreenState();
}

class _SignUpScreenState extends State<SignUpScreen> {
  final _formKey = GlobalKey<FormState>();
  final _name = TextEditingController();
  final _email = TextEditingController();
  final _password = TextEditingController();
  bool _acceptedTerms = false;
  bool _submitting = false;

  @override
  void dispose() {
    _name.dispose();
    _email.dispose();
    _password.dispose();
    super.dispose();
  }

  Future<void> _submit() async {
    if (!_formKey.currentState!.validate()) return;
    if (!_acceptedTerms) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Please accept the terms to continue.'),
        ),
      );
      return;
    }

    setState(() => _submitting = true);
    await Future<void>.delayed(const Duration(milliseconds: 800));
    if (!mounted) return;
    setState(() => _submitting = false);
    context.push(AppRoutes.otp);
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
            Text('Create your account', style: text.displayLarge),
            const SizedBox(height: ForestSpacing.sm),
            Text(
              'Join a members-only marketplace for premium listings.',
              style: text.bodyLarge?.copyWith(color: ForestColors.textSecondary),
            ),
            const SizedBox(height: ForestSpacing.section),
            ForestInput(
              label: 'Full name',
              hintText: 'Alex Sterling',
              controller: _name,
              prefixIcon: Icons.person_outline_rounded,
              textInputAction: TextInputAction.next,
              autofillHints: const [AutofillHints.name],
              validator: (v) =>
                  (v == null || v.trim().isEmpty) ? 'Enter your name' : null,
            ),
            const SizedBox(height: ForestSpacing.lg),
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
              hintText: 'At least 8 characters',
              controller: _password,
              prefixIcon: Icons.lock_outline_rounded,
              obscureText: true,
              helperText: 'Use 8 or more characters with a number.',
              autofillHints: const [AutofillHints.newPassword],
              validator: (v) => (v == null || v.length < 8)
                  ? 'Passwords are at least 8 characters'
                  : null,
            ),
            const SizedBox(height: ForestSpacing.lg),
            MintCheckbox(
              value: _acceptedTerms,
              title: 'I agree to the Terms of Service and Privacy Policy',
              onChanged: (v) => setState(() => _acceptedTerms = v ?? false),
            ),
            const SizedBox(height: ForestSpacing.lg),
            ForestButton(
              label: 'Create account',
              loading: _submitting,
              onPressed: _submit,
            ),
            const SizedBox(height: ForestSpacing.xl),
            const AuthDivider(),
            const SizedBox(height: ForestSpacing.xl),
            const SocialAuthRow(),
            const SizedBox(height: ForestSpacing.section),
            AuthFooter(
              prompt: 'Already a member?',
              actionLabel: 'Sign in',
              onAction: () => context.pushReplacement(AppRoutes.signIn),
            ),
            const SizedBox(height: ForestSpacing.xl),
          ],
        ),
      ),
    );
  }
}
