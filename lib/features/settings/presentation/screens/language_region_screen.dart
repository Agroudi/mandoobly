import 'package:flutter/material.dart';

import '../../../../core/widgets/widgets.dart';
import '../../../../theme/forest_theme.dart';

/// Language, region, currency and text direction.
class LanguageRegionScreen extends StatefulWidget {
  const LanguageRegionScreen({super.key});

  @override
  State<LanguageRegionScreen> createState() => _LanguageRegionScreenState();
}

class _LanguageRegionScreenState extends State<LanguageRegionScreen> {
  String _language = 'en_US';
  String _region = 'US';
  String _currency = 'USD';
  bool _useSystemDirection = true;

  static const _languages = <SelectorOption<String>>[
    SelectorOption(value: 'en_US', label: 'English', subtitle: 'United States'),
    SelectorOption(value: 'en_GB', label: 'English', subtitle: 'United Kingdom'),
    SelectorOption(value: 'ar', label: 'العربية', subtitle: 'Arabic · RTL'),
    SelectorOption(value: 'fr', label: 'Français', subtitle: 'French'),
  ];

  static const _regions = <SelectorOption<String>>[
    SelectorOption(value: 'US', label: 'United States'),
    SelectorOption(value: 'GB', label: 'United Kingdom'),
    SelectorOption(value: 'AE', label: 'United Arab Emirates'),
    SelectorOption(value: 'FR', label: 'France'),
  ];

  static const _currencies = <SelectorOption<String>>[
    SelectorOption(value: 'USD', label: 'US Dollar', subtitle: r'$'),
    SelectorOption(value: 'GBP', label: 'Pound Sterling', subtitle: '£'),
    SelectorOption(value: 'AED', label: 'UAE Dirham', subtitle: 'د.إ'),
    SelectorOption(value: 'EUR', label: 'Euro', subtitle: '€'),
  ];

  String get _languageLabel {
    final option = _languages.firstWhere((o) => o.value == _language);
    return '${option.label} · ${option.subtitle}';
  }

  Future<void> _pick({
    required String title,
    required List<SelectorOption<String>> options,
    required String current,
    required ValueChanged<String> onPicked,
  }) async {
    final choice = await BottomSheetSelector.show<String>(
      context,
      title: title,
      options: options,
      initialValue: current,
    );
    if (choice != null && mounted) onPicked(choice);
  }

  @override
  Widget build(BuildContext context) {
    final text = Theme.of(context).textTheme;

    return AppScaffold(
      title: 'Language & Region',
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
                icon: Icons.language_rounded,
                title: 'App language',
                subtitle: _languageLabel,
                onTap: () => _pick(
                  title: 'App language',
                  options: _languages,
                  current: _language,
                  onPicked: (v) => setState(() => _language = v),
                ),
              ),
              const Divider(),
              ForestListTile(
                icon: Icons.public_rounded,
                title: 'Region',
                subtitle: _regions
                    .firstWhere((o) => o.value == _region)
                    .label,
                onTap: () => _pick(
                  title: 'Region',
                  options: _regions,
                  current: _region,
                  onPicked: (v) => setState(() => _region = v),
                ),
              ),
              const Divider(),
              ForestListTile(
                icon: Icons.payments_outlined,
                title: 'Currency',
                subtitle: _currencies
                    .firstWhere((o) => o.value == _currency)
                    .label,
                onTap: () => _pick(
                  title: 'Currency',
                  options: _currencies,
                  current: _currency,
                  onPicked: (v) => setState(() => _currency = v),
                ),
              ),
            ],
          ),
          const SizedBox(height: ForestSpacing.gutter),

          SectionCard(
            title: 'Text direction',
            children: [
              MintSwitch(
                value: _useSystemDirection,
                title: 'Follow language direction',
                subtitle:
                    'Right-to-left languages such as Arabic mirror the layout '
                    'automatically.',
                onChanged: (v) => setState(() => _useSystemDirection = v),
              ),
            ],
          ),
          const SizedBox(height: ForestSpacing.gutter),
          Text(
            'Changing the language restarts the app. Listings stay in the '
            'language they were written in.',
            style: text.bodySmall,
          ),
        ],
      ),
    );
  }
}
