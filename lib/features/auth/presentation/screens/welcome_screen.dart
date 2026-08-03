import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../../../core/widgets/widgets.dart';
import '../../../../routing/app_routes.dart';
import '../../../../theme/forest_theme.dart';

/// Entry point offering sign in, sign up, or browsing as a guest.
class WelcomeScreen extends StatelessWidget {
  const WelcomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final text = Theme.of(context).textTheme;

    return Scaffold(
      backgroundColor: ForestColors.primary,
      body: Stack(
        fit: StackFit.expand,
        children: [
          const NetworkPhoto(url: 'assets/images/onboarding_discover_01.png'),
          DecoratedBox(
            decoration: BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
                colors: [
                  ForestColors.primary.withValues(alpha: 0.35),
                  ForestColors.primary.withValues(alpha: 0.95),
                ],
              ),
            ),
          ),
          SafeArea(
            child: Padding(
              padding: const EdgeInsets.all(ForestSpacing.gutter),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Spacer(),
                  const MintPillBadge(
                    label: 'Powered by AI',
                    tone: MintPillTone.glass,
                    uppercase: true,
                    icon: Icons.auto_awesome_rounded,
                  ),
                  const SizedBox(height: ForestSpacing.lg),
                  Text(
                    'Mandobly',
                    style: text.displayLarge?.copyWith(
                      color: Colors.white,
                      fontSize: 44,
                    ),
                  ),
                  const SizedBox(height: ForestSpacing.md),
                  Text(
                    'A curated marketplace for premium property, motoring, '
                    'design and the professionals who care for them.',
                    style: text.bodyLarge?.copyWith(
                      color: Colors.white.withValues(alpha: 0.85),
                    ),
                  ),
                  const SizedBox(height: ForestSpacing.section),
                  ForestButton(
                    label: 'Create an account',
                    variant: ForestButtonVariant.mint,
                    onPressed: () => context.push(AppRoutes.signUp),
                  ),
                  const SizedBox(height: ForestSpacing.md),
                  ForestButton(
                    label: 'Sign in',
                    variant: ForestButtonVariant.secondary,
                    onPressed: () => context.push(AppRoutes.signIn),
                  ),
                  const SizedBox(height: ForestSpacing.md),
                  Center(
                    child: TextButton(
                      onPressed: () => context.go(AppRoutes.home),
                      child: Text(
                        'Browse as a guest',
                        style: text.titleSmall?.copyWith(
                          color: Colors.white.withValues(alpha: 0.85),
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
