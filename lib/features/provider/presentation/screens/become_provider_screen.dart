import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../../../core/widgets/widgets.dart';
import '../../../../routing/app_routes.dart';
import '../../../../theme/forest_theme.dart';

/// Marketing page inviting members to offer services.
class BecomeProviderScreen extends StatelessWidget {
  const BecomeProviderScreen({super.key});

  static const _benefits = <({IconData icon, String title, String body})>[
    (
      icon: Icons.verified_user_outlined,
      title: 'Verified badge',
      body: 'Pass our background check and stand out in every search result.',
    ),
    (
      icon: Icons.payments_outlined,
      title: 'Guaranteed payouts',
      body: 'Funds are held securely and released within 48 hours of a job.',
    ),
    (
      icon: Icons.calendar_month_outlined,
      title: 'You set the hours',
      body: 'Publish your availability and accept only the work you want.',
    ),
    (
      icon: Icons.insights_outlined,
      title: 'Performance insights',
      body: 'See how your response time and rating affect your ranking.',
    ),
  ];

  @override
  Widget build(BuildContext context) {
    final text = Theme.of(context).textTheme;

    return AppScaffold(
      title: 'Become a Provider',
      padded: false,
      body: Column(
        children: [
          Expanded(
            child: ListView(
              padding: const EdgeInsets.fromLTRB(
                ForestSpacing.gutter,
                0,
                ForestSpacing.gutter,
                ForestSpacing.gutter,
              ),
              children: [
                Container(
                  padding: const EdgeInsets.all(ForestSpacing.xl),
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(ForestRadii.sheet),
                    gradient: const LinearGradient(
                      begin: Alignment.topLeft,
                      end: Alignment.bottomRight,
                      colors: [
                        ForestColors.primary,
                        ForestColors.forestMid,
                      ],
                    ),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const MintPillBadge(
                        label: 'Applications open',
                        tone: MintPillTone.glass,
                        uppercase: true,
                      ),
                      const SizedBox(height: ForestSpacing.lg),
                      Text(
                        'Turn your craft into a\npremium practice',
                        style: text.displayMedium?.copyWith(
                          color: Colors.white,
                        ),
                      ),
                      const SizedBox(height: ForestSpacing.sm),
                      Text(
                        'Mandobly connects specialists with owners of some of '
                        'the most demanding properties in the country.',
                        style: text.bodyLarge?.copyWith(
                          color: Colors.white.withValues(alpha: 0.85),
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: ForestSpacing.section),
                Row(
                  children: [
                    const Expanded(
                      child: StatCard(
                        label: 'Avg. monthly earnings',
                        value: r'$6.2k',
                        icon: Icons.payments_outlined,
                      ),
                    ),
                    const SizedBox(width: ForestSpacing.md),
                    const Expanded(
                      child: StatCard(
                        label: 'Active clients',
                        value: '12k',
                        icon: Icons.people_alt_outlined,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: ForestSpacing.section),
                Text('Why join', style: text.headlineSmall),
                const SizedBox(height: ForestSpacing.lg),
                for (final benefit in _benefits) ...[
                  _Benefit(
                    icon: benefit.icon,
                    title: benefit.title,
                    body: benefit.body,
                  ),
                  const SizedBox(height: ForestSpacing.md),
                ],
              ],
            ),
          ),
          SafeArea(
            child: Padding(
              padding: const EdgeInsets.all(ForestSpacing.gutter),
              child: ForestButton(
                label: 'Start application',
                trailingIcon: Icons.arrow_forward_rounded,
                onPressed: () => context.push(AppRoutes.providerApplication),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _Benefit extends StatelessWidget {
  const _Benefit({
    required this.icon,
    required this.title,
    required this.body,
  });

  final IconData icon;
  final String title;
  final String body;

  @override
  Widget build(BuildContext context) {
    final text = Theme.of(context).textTheme;

    return Container(
      padding: const EdgeInsets.all(ForestSpacing.lg),
      decoration: BoxDecoration(
        color: ForestColors.cardWhite,
        borderRadius: ForestRadii.brTile,
        border: Border.all(color: ForestColors.borderStrongAlpha),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            width: 44,
            height: 44,
            decoration: BoxDecoration(
              color: ForestColors.mint,
              borderRadius: BorderRadius.circular(ForestRadii.icon),
            ),
            child: Icon(icon, size: 20, color: ForestColors.forestMid),
          ),
          const SizedBox(width: ForestSpacing.md),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(title, style: text.titleMedium),
                const SizedBox(height: 2),
                Text(body, style: text.bodyMedium),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
