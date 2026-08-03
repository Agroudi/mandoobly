import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../../../core/data/mock_data.dart';
import '../../../../core/widgets/widgets.dart';
import '../../../../routing/app_routes.dart';
import '../../../../theme/forest_theme.dart';

class SettingsScreen extends StatefulWidget {
  const SettingsScreen({super.key});

  @override
  State<SettingsScreen> createState() => _SettingsScreenState();
}

class _SettingsScreenState extends State<SettingsScreen> {
  bool _darkMode = false;
  bool _reduceMotion = false;

  @override
  Widget build(BuildContext context) {
    final user = MockData.currentUser;

    return AppScaffold(
      title: 'Settings',
      padded: false,
      body: ListView(
        padding: const EdgeInsets.fromLTRB(
          ForestSpacing.gutter,
          0,
          ForestSpacing.gutter,
          ForestSpacing.section,
        ),
        children: [
          SectionCard(
            children: [
              ForestListTile(
                icon: Icons.person_outline_rounded,
                title: user.fullName,
                subtitle: user.email,
                onTap: () => context.push(AppRoutes.editProfile),
              ),
            ],
          ),
          const SizedBox(height: ForestSpacing.gutter),

          SectionCard(
            title: 'Account',
            children: [
              ForestListTile(
                icon: Icons.notifications_none_rounded,
                title: 'Notifications',
                subtitle: 'Alerts, email and push',
                onTap: () =>
                    context.push(AppRoutes.notificationPreferences),
              ),
              ForestListTile(
                icon: Icons.lock_outline_rounded,
                title: 'Privacy & security',
                subtitle: 'Password, two-factor, sessions',
                onTap: () => context.push(AppRoutes.privacySecurity),
              ),
              ForestListTile(
                icon: Icons.language_rounded,
                title: 'Language & region',
                subtitle: 'English (US) · United States',
                onTap: () => context.push(AppRoutes.languageRegion),
              ),
              ForestListTile(
                icon: Icons.account_balance_wallet_outlined,
                title: 'Payment methods',
                onTap: () => context.push(AppRoutes.paymentMethods),
              ),
            ],
          ),
          const SizedBox(height: ForestSpacing.gutter),

          SectionCard(
            title: 'Appearance',
            children: [
              MintSwitch(
                value: _darkMode,
                title: 'Dark theme',
                subtitle: 'Match the deep forest palette at night',
                onChanged: (v) => setState(() => _darkMode = v),
              ),
              const Divider(),
              MintSwitch(
                value: _reduceMotion,
                title: 'Reduce motion',
                subtitle: 'Minimise transitions and parallax',
                onChanged: (v) => setState(() => _reduceMotion = v),
              ),
            ],
          ),
          const SizedBox(height: ForestSpacing.gutter),

          SectionCard(
            title: 'Support',
            children: [
              ForestListTile(
                icon: Icons.help_outline_rounded,
                title: 'Help & support',
                onTap: () => context.push(AppRoutes.helpSupport),
              ),
              ForestListTile(
                icon: Icons.description_outlined,
                title: 'Terms of service',
                onTap: () {},
              ),
              ForestListTile(
                icon: Icons.shield_outlined,
                title: 'Privacy policy',
                onTap: () {},
              ),
            ],
          ),
          const SizedBox(height: ForestSpacing.gutter),

          SectionCard(
            children: [
              ForestListTile(
                icon: Icons.logout_rounded,
                title: 'Sign out',
                destructive: true,
                showChevron: false,
                onTap: () => context.go(AppRoutes.welcome),
              ),
              const Divider(),
              ForestListTile(
                icon: Icons.delete_outline_rounded,
                title: 'Delete account',
                subtitle: 'Permanently remove your data',
                destructive: true,
                showChevron: false,
                onTap: () => _confirmDelete(context),
              ),
            ],
          ),
          const SizedBox(height: ForestSpacing.gutter),
          Center(
            child: Text(
              'Mandobly 1.0.0 (build 1)',
              style: Theme.of(context).textTheme.bodySmall,
            ),
          ),
        ],
      ),
    );
  }

  void _confirmDelete(BuildContext context) {
    showDialog<void>(
      context: context,
      builder: (dialogContext) => AlertDialog(
        title: const Text('Delete your account?'),
        content: const Text(
          'This removes your listings, bookings and message history. '
          'It cannot be undone.',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(dialogContext).pop(),
            child: const Text('Keep my account'),
          ),
          TextButton(
            onPressed: () => Navigator.of(dialogContext).pop(),
            style: TextButton.styleFrom(foregroundColor: ForestColors.danger),
            child: const Text('Delete'),
          ),
        ],
      ),
    );
  }
}
