import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../../../core/widgets/widgets.dart';
import '../../../../routing/app_routes.dart';
import '../../../../theme/forest_theme.dart';

/// Three-step provider onboarding form.
class ProviderApplicationScreen extends StatefulWidget {
  const ProviderApplicationScreen({super.key});

  @override
  State<ProviderApplicationScreen> createState() =>
      _ProviderApplicationScreenState();
}

class _ProviderApplicationScreenState extends State<ProviderApplicationScreen> {
  int _step = 0;
  bool _submitting = false;

  final _trade = TextEditingController();
  final _years = TextEditingController();
  final _rate = TextEditingController();
  final _serviceArea = TextEditingController();
  final _about = TextEditingController();
  bool _hasInsurance = false;
  bool _acceptsBackgroundCheck = false;

  static const _steps = ['Your trade', 'Rates & area', 'Verification'];

  @override
  void dispose() {
    _trade.dispose();
    _years.dispose();
    _rate.dispose();
    _serviceArea.dispose();
    _about.dispose();
    super.dispose();
  }

  Future<void> _next() async {
    if (_step < _steps.length - 1) {
      setState(() => _step++);
      return;
    }

    setState(() => _submitting = true);
    await Future<void>.delayed(const Duration(milliseconds: 900));
    if (!mounted) return;
    setState(() => _submitting = false);
    context.go(AppRoutes.providerDashboard);
  }

  @override
  Widget build(BuildContext context) {
    final text = Theme.of(context).textTheme;

    return AppScaffold(
      title: 'Application',
      padded: false,
      body: Column(
        children: [
          Padding(
            padding: ForestSpacing.gutterH,
            child: _StepBar(current: _step, steps: _steps),
          ),
          const SizedBox(height: ForestSpacing.xl),
          Expanded(
            child: ListView(
              padding: ForestSpacing.gutterH,
              children: [
                Text(_steps[_step], style: text.displayMedium),
                const SizedBox(height: ForestSpacing.sm),
                Text(
                  switch (_step) {
                    0 => 'Tell us what you do and how long you have done it.',
                    1 => 'Set your rate and the areas you are willing to cover.',
                    _ => 'A background check keeps the marketplace trusted.',
                  },
                  style: text.bodyLarge
                      ?.copyWith(color: ForestColors.textSecondary),
                ),
                const SizedBox(height: ForestSpacing.section),
                ..._fieldsForStep(),
                const SizedBox(height: ForestSpacing.xl),
              ],
            ),
          ),
          SafeArea(
            child: Padding(
              padding: const EdgeInsets.all(ForestSpacing.gutter),
              child: Row(
                children: [
                  if (_step > 0) ...[
                    Expanded(
                      child: ForestButton(
                        label: 'Back',
                        variant: ForestButtonVariant.secondary,
                        onPressed: () => setState(() => _step--),
                      ),
                    ),
                    const SizedBox(width: ForestSpacing.md),
                  ],
                  Expanded(
                    flex: 2,
                    child: ForestButton(
                      label: _step == _steps.length - 1
                          ? 'Submit application'
                          : 'Continue',
                      loading: _submitting,
                      onPressed: _step == _steps.length - 1 &&
                              !_acceptsBackgroundCheck
                          ? null
                          : _next,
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

  List<Widget> _fieldsForStep() {
    return switch (_step) {
      0 => [
          ForestInput(
            label: 'Primary trade',
            hintText: 'Master electrician',
            controller: _trade,
            prefixIcon: Icons.handyman_outlined,
          ),
          const SizedBox(height: ForestSpacing.lg),
          ForestInput(
            label: 'Years of experience',
            hintText: '12',
            controller: _years,
            keyboardType: TextInputType.number,
            prefixIcon: Icons.timeline_rounded,
          ),
          const SizedBox(height: ForestSpacing.lg),
          ForestInput(
            label: 'About your practice',
            controller: _about,
            maxLines: 5,
            minLines: 3,
            helperText: 'Shown at the top of your provider profile.',
          ),
        ],
      1 => [
          ForestInput(
            label: 'Hourly rate',
            hintText: r'$85',
            controller: _rate,
            prefixIcon: Icons.attach_money_rounded,
            keyboardType: TextInputType.number,
          ),
          const SizedBox(height: ForestSpacing.lg),
          ForestInput(
            label: 'Service area',
            hintText: 'Manhattan, Brooklyn, Westchester',
            controller: _serviceArea,
            prefixIcon: Icons.place_outlined,
          ),
          const SizedBox(height: ForestSpacing.lg),
          SectionCard(
            children: [
              MintSwitch(
                value: _hasInsurance,
                title: 'I carry liability insurance',
                subtitle: 'Required for jobs above \$5,000.',
                onChanged: (v) => setState(() => _hasInsurance = v),
              ),
            ],
          ),
        ],
      _ => [
          SectionCard(
            title: 'Documents',
            children: const [
              ForestListTile(
                icon: Icons.badge_outlined,
                title: 'Government ID',
                subtitle: 'Uploaded · Verified',
                iconColor: ForestColors.verified,
                showChevron: false,
              ),
              ForestListTile(
                icon: Icons.workspace_premium_outlined,
                title: 'Trade certification',
                subtitle: 'Pending review',
                iconColor: ForestColors.gold,
                showChevron: false,
              ),
            ],
          ),
          const SizedBox(height: ForestSpacing.lg),
          SectionCard(
            children: [
              MintCheckbox(
                value: _acceptsBackgroundCheck,
                title: 'I consent to a background check',
                subtitle:
                    'Carried out by our partner and repeated annually.',
                onChanged: (v) =>
                    setState(() => _acceptsBackgroundCheck = v ?? false),
              ),
            ],
          ),
        ],
    };
  }
}

/// Segmented progress indicator across the application steps.
class _StepBar extends StatelessWidget {
  const _StepBar({required this.current, required this.steps});

  final int current;
  final List<String> steps;

  @override
  Widget build(BuildContext context) {
    return Semantics(
      label: 'Step ${current + 1} of ${steps.length}',
      excludeSemantics: true,
      child: Row(
        children: [
          for (var i = 0; i < steps.length; i++) ...[
            Expanded(
              child: AnimatedContainer(
                duration: ForestMotion.standard,
                height: 6,
                decoration: BoxDecoration(
                  color: i <= current
                      ? ForestColors.forestAccent
                      : ForestColors.surfaceTile,
                  borderRadius: ForestRadii.brPill,
                ),
              ),
            ),
            if (i != steps.length - 1) const SizedBox(width: ForestSpacing.sm),
          ],
        ],
      ),
    );
  }
}
