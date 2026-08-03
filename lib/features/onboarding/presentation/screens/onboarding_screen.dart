import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../../../core/data/mock_data.dart';
import '../../../../core/widgets/widgets.dart';
import '../../../../routing/app_routes.dart';
import '../../../../theme/forest_theme.dart';

/// Three-slide onboarding carousel.
class OnboardingScreen extends StatefulWidget {
  const OnboardingScreen({super.key});

  @override
  State<OnboardingScreen> createState() => _OnboardingScreenState();
}

class _OnboardingScreenState extends State<OnboardingScreen> {
  final _controller = PageController();
  int _page = 0;

  static const _featureTiles = <List<({IconData icon, String label})>>[
    [
      (icon: Icons.auto_awesome_rounded, label: 'AI Curation'),
      (icon: Icons.verified_rounded, label: 'Verified Sellers'),
    ],
    [
      (icon: Icons.document_scanner_rounded, label: 'Instant Scan'),
      (icon: Icons.bolt_rounded, label: 'One-Tap Post'),
    ],
    [
      (icon: Icons.play_circle_outline_rounded, label: 'Video Tours'),
      (icon: Icons.chat_bubble_outline_rounded, label: 'Chat In-Feed'),
    ],
  ];

  bool get _isLast => _page == MockData.onboardingSlides.length - 1;

  void _next() {
    if (_isLast) {
      _finish();
    } else {
      _controller.nextPage(
        duration: ForestMotion.standard,
        curve: ForestMotion.curve,
      );
    }
  }

  void _finish() => context.go(AppRoutes.welcome);

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final text = Theme.of(context).textTheme;

    return Scaffold(
      backgroundColor: ForestColors.background,
      body: SafeArea(
        child: Column(
          children: [
            Padding(
              padding: const EdgeInsets.fromLTRB(
                ForestSpacing.gutter,
                ForestSpacing.sm,
                ForestSpacing.gutter,
                0,
              ),
              child: Row(
                children: [
                  Text('Mandobly', style: text.headlineLarge),
                  const Spacer(),
                  TextButton(
                    onPressed: _finish,
                    child: Text(
                      'SKIP',
                      style: text.labelMedium?.copyWith(
                        letterSpacing: 1,
                        color: ForestColors.textSecondary,
                      ),
                    ),
                  ),
                ],
              ),
            ),
            Expanded(
              child: PageView.builder(
                controller: _controller,
                onPageChanged: (p) => setState(() => _page = p),
                itemCount: MockData.onboardingSlides.length,
                itemBuilder: (context, i) {
                  final slide = MockData.onboardingSlides[i];
                  return _Slide(
                    eyebrow: slide.eyebrow,
                    title: slide.title,
                    body: slide.body,
                    image: slide.image,
                    tiles: _featureTiles[i],
                  );
                },
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(ForestSpacing.gutter),
              child: Column(
                children: [
                  _PageIndicator(
                    count: MockData.onboardingSlides.length,
                    current: _page,
                  ),
                  const SizedBox(height: ForestSpacing.gutter),
                  ForestButton(
                    label: _isLast ? 'Get Started' : 'Next',
                    trailingIcon:
                        _isLast ? null : Icons.arrow_forward_rounded,
                    onPressed: _next,
                  ),
                  const SizedBox(height: ForestSpacing.sm),
                  Text(
                    'Step ${_page + 1} of ${MockData.onboardingSlides.length}',
                    style: text.bodySmall,
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _Slide extends StatelessWidget {
  const _Slide({
    required this.eyebrow,
    required this.title,
    required this.body,
    required this.image,
    required this.tiles,
  });

  final String eyebrow;
  final String title;
  final String body;
  final String image;
  final List<({IconData icon, String label})> tiles;

  @override
  Widget build(BuildContext context) {
    final text = Theme.of(context).textTheme;

    return SingleChildScrollView(
      padding: ForestSpacing.gutterH,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          ClipRRect(
            borderRadius: BorderRadius.circular(ForestRadii.sheet),
            child: AspectRatio(
              aspectRatio: 4 / 5,
              child: Stack(
                fit: StackFit.expand,
                children: [
                  NetworkPhoto(url: image),
                  Positioned(
                    left: ForestSpacing.lg,
                    top: ForestSpacing.lg,
                    child: MintPillBadge(
                      label: eyebrow,
                      tone: MintPillTone.glass,
                      uppercase: true,
                      icon: Icons.auto_awesome_rounded,
                    ),
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: ForestSpacing.xl),
          Text(title, style: text.displayLarge),
          const SizedBox(height: ForestSpacing.md),
          Text(
            body,
            style: text.bodyLarge?.copyWith(color: ForestColors.textSecondary),
          ),
          const SizedBox(height: ForestSpacing.xl),
          Row(
            children: [
              for (final tile in tiles) ...[
                Expanded(child: _FeatureTile(icon: tile.icon, label: tile.label)),
                if (tile != tiles.last) const SizedBox(width: ForestSpacing.md),
              ],
            ],
          ),
        ],
      ),
    );
  }
}

class _FeatureTile extends StatelessWidget {
  const _FeatureTile({required this.icon, required this.label});

  final IconData icon;
  final String label;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(ForestSpacing.lg),
      decoration: BoxDecoration(
        color: ForestColors.cardWhite,
        borderRadius: ForestRadii.brTile,
        border: Border.all(color: ForestColors.borderStrongAlpha),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisSize: MainAxisSize.min,
        children: [
          Container(
            width: 40,
            height: 40,
            decoration: BoxDecoration(
              color: ForestColors.mint,
              borderRadius: BorderRadius.circular(ForestRadii.icon),
            ),
            child: Icon(icon, size: 20, color: ForestColors.forestMid),
          ),
          const SizedBox(height: ForestSpacing.md),
          Text(
            label,
            maxLines: 2,
            style: Theme.of(context).textTheme.titleSmall,
          ),
        ],
      ),
    );
  }
}

class _PageIndicator extends StatelessWidget {
  const _PageIndicator({required this.count, required this.current});

  final int count;
  final int current;

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        for (var i = 0; i < count; i++)
          AnimatedContainer(
            duration: ForestMotion.standard,
            curve: ForestMotion.curve,
            margin: const EdgeInsets.symmetric(horizontal: 3),
            height: 6,
            width: i == current ? 32 : 6,
            decoration: BoxDecoration(
              color: i == current
                  ? ForestColors.primary
                  : ForestColors.border,
              borderRadius: ForestRadii.brPill,
            ),
          ),
      ],
    );
  }
}
