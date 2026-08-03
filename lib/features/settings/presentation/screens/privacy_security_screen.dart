import 'package:flutter/material.dart';

import '../../../../core/widgets/widgets.dart';
import '../../../../theme/forest_theme.dart';

class PrivacySecurityScreen extends StatefulWidget {
  const PrivacySecurityScreen({super.key});

  @override
  State<PrivacySecurityScreen> createState() => _PrivacySecurityScreenState();
}

class _PrivacySecurityScreenState extends State<PrivacySecurityScreen> {
  bool _twoFactor = true;
  bool _biometric = true;
  bool _publicProfile = true;
  bool _showActivity = false;
  bool _personalisedAds = false;

  @override
  Widget build(BuildContext context) {
    final text = Theme.of(context).textTheme;

    return AppScaffold(
      title: 'Privacy & Security',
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
            title: 'Security',
            children: [
              ForestListTile(
                icon: Icons.password_rounded,
                title: 'Change password',
                subtitle: 'Last changed 4 months ago',
                onTap: () {},
              ),
              const Divider(),
              MintSwitch(
                value: _twoFactor,
                title: 'Two-factor authentication',
                subtitle: 'Require a code from your authenticator app',
                onChanged: (v) => setState(() => _twoFactor = v),
              ),
              const Divider(),
              MintSwitch(
                value: _biometric,
                title: 'Biometric unlock',
                subtitle: 'Use Face ID or fingerprint to open the app',
                onChanged: (v) => setState(() => _biometric = v),
              ),
            ],
          ),
          const SizedBox(height: ForestSpacing.gutter),

          SectionCard(
            title: 'Active sessions',
            children: const [
              ForestListTile(
                icon: Icons.phone_iphone_rounded,
                title: 'iPhone 16 Pro · New York',
                subtitle: 'This device · Active now',
                iconColor: ForestColors.verified,
                showChevron: false,
              ),
              Divider(),
              ForestListTile(
                icon: Icons.laptop_mac_rounded,
                title: 'MacBook Pro · New York',
                subtitle: 'Last active 2 days ago',
                showChevron: false,
              ),
            ],
          ),
          const SizedBox(height: ForestSpacing.md),
          ForestButton(
            label: 'Sign out of all other devices',
            variant: ForestButtonVariant.secondary,
            size: ForestButtonSize.medium,
            onPressed: () {},
          ),
          const SizedBox(height: ForestSpacing.gutter),

          SectionCard(
            title: 'Privacy',
            children: [
              MintSwitch(
                value: _publicProfile,
                title: 'Public profile',
                subtitle: 'Let members see your listings and rating',
                onChanged: (v) => setState(() => _publicProfile = v),
              ),
              const Divider(),
              MintSwitch(
                value: _showActivity,
                title: 'Show activity status',
                subtitle: 'Display when you were last online',
                onChanged: (v) => setState(() => _showActivity = v),
              ),
              const Divider(),
              MintSwitch(
                value: _personalisedAds,
                title: 'Personalised recommendations',
                subtitle: 'Use my browsing to tailor what I see',
                onChanged: (v) => setState(() => _personalisedAds = v),
              ),
            ],
          ),
          const SizedBox(height: ForestSpacing.gutter),

          SectionCard(
            title: 'Your data',
            children: [
              ForestListTile(
                icon: Icons.download_outlined,
                title: 'Download my data',
                subtitle: 'We email an archive within 48 hours',
                onTap: () {},
              ),
              const Divider(),
              ForestListTile(
                icon: Icons.block_rounded,
                title: 'Blocked members',
                subtitle: 'No one blocked',
                onTap: () {},
              ),
            ],
          ),
          const SizedBox(height: ForestSpacing.gutter),
          Text(
            'Mandobly never sells your personal data. Payment details are held '
            'by our PCI-compliant processor.',
            style: text.bodySmall,
          ),
        ],
      ),
    );
  }
}
