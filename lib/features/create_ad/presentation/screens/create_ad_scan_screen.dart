import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

import '../../../../core/widgets/widgets.dart';
import '../../../../routing/app_routes.dart';
import '../../../../theme/forest_theme.dart';
import '../cubit/create_ad_cubit.dart';

/// Step 2 — attach photography and let the AI read it.
class CreateAdScanScreen extends StatelessWidget {
  const CreateAdScanScreen({super.key});

  static const _samples = <String>[
    'assets/images/create_ad_ai_scan_02.png',
    'assets/images/create_ad_ai_scan_03.png',
    'assets/images/create_ad_ai_scan_04.png',
  ];

  @override
  Widget build(BuildContext context) {
    final text = Theme.of(context).textTheme;

    return BlocConsumer<CreateAdCubit, AdDraft>(
      listenWhen: (prev, next) => prev.scanStage != next.scanStage,
      listener: (context, draft) {
        if (draft.scanStage == ScanStage.complete) {
          context.push(AppRoutes.createAdPreview);
        }
      },
      builder: (context, draft) {
        final scanning = draft.scanStage == ScanStage.scanning;

        return AppScaffold(
          title: 'AI Scan',
          padded: false,
          body: Column(
            children: [
              Expanded(
                child: SingleChildScrollView(
                  padding: ForestSpacing.gutterH,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Add a photo of your ${draft.category?.label.toLowerCase() ?? 'item'}',
                        style: text.displayMedium,
                      ),
                      const SizedBox(height: ForestSpacing.sm),
                      Text(
                        'One clear photo is enough. The scan reads condition, '
                        'features and comparable pricing.',
                        style: text.bodyLarge
                            ?.copyWith(color: ForestColors.textSecondary),
                      ),
                      const SizedBox(height: ForestSpacing.xl),
                      _UploadArea(
                        photoPath: draft.photoPath,
                        scanning: scanning,
                      ),
                      const SizedBox(height: ForestSpacing.gutter),
                      Row(
                        children: [
                          Expanded(
                            child: ForestButton(
                              label: 'Camera',
                              icon: Icons.photo_camera_rounded,
                              variant: ForestButtonVariant.secondary,
                              size: ForestButtonSize.medium,
                              onPressed: scanning
                                  ? null
                                  : () => context
                                      .read<CreateAdCubit>()
                                      .attachPhoto(_samples.first),
                            ),
                          ),
                          const SizedBox(width: ForestSpacing.md),
                          Expanded(
                            child: ForestButton(
                              label: 'Gallery',
                              icon: Icons.photo_library_outlined,
                              variant: ForestButtonVariant.secondary,
                              size: ForestButtonSize.medium,
                              onPressed: scanning
                                  ? null
                                  : () => context
                                      .read<CreateAdCubit>()
                                      .attachPhoto(_samples[1]),
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: ForestSpacing.section),
                      Text('Or start from a sample', style: text.headlineSmall),
                      const SizedBox(height: ForestSpacing.lg),
                      SizedBox(
                        height: 96,
                        child: ListView.separated(
                          scrollDirection: Axis.horizontal,
                          itemCount: _samples.length,
                          separatorBuilder: (_, _) =>
                              const SizedBox(width: ForestSpacing.md),
                          itemBuilder: (context, i) {
                            final sample = _samples[i];
                            final selected = draft.photoPath == sample;
                            return Semantics(
                              button: true,
                              selected: selected,
                              label: 'Sample photo ${i + 1}',
                              child: GestureDetector(
                                onTap: scanning
                                    ? null
                                    : () => context
                                        .read<CreateAdCubit>()
                                        .attachPhoto(sample),
                                child: Container(
                                  width: 120,
                                  decoration: BoxDecoration(
                                    borderRadius: ForestRadii.brTile,
                                    border: Border.all(
                                      color: selected
                                          ? ForestColors.forestAccent
                                          : Colors.transparent,
                                      width: 2,
                                    ),
                                  ),
                                  padding: const EdgeInsets.all(2),
                                  child: NetworkPhoto(
                                    url: sample,
                                    borderRadius: BorderRadius.circular(
                                        ForestRadii.banner),
                                  ),
                                ),
                              ),
                            );
                          },
                        ),
                      ),
                      const SizedBox(height: ForestSpacing.xl),
                    ],
                  ),
                ),
              ),
              SafeArea(
                child: Padding(
                  padding: const EdgeInsets.all(ForestSpacing.gutter),
                  child: ForestButton(
                    label: scanning ? 'Scanning…' : 'Scan with AI',
                    icon: Icons.auto_awesome_rounded,
                    loading: scanning,
                    onPressed: draft.photoPath == null || scanning
                        ? null
                        : () => context.read<CreateAdCubit>().runScan(),
                  ),
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}

/// Large drop target that doubles as the scan progress surface.
class _UploadArea extends StatelessWidget {
  const _UploadArea({required this.photoPath, required this.scanning});

  final String? photoPath;
  final bool scanning;

  @override
  Widget build(BuildContext context) {
    final text = Theme.of(context).textTheme;

    return ClipRRect(
      borderRadius: ForestRadii.brCard,
      child: SizedBox(
        height: 258,
        width: double.infinity,
        child: photoPath == null
            ? DecoratedBox(
                decoration: BoxDecoration(
                  color: ForestColors.surfaceMuted,
                  borderRadius: ForestRadii.brCard,
                  border: Border.all(color: ForestColors.border),
                ),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Container(
                      width: 64,
                      height: 64,
                      decoration: BoxDecoration(
                        color: ForestColors.mint,
                        borderRadius:
                            BorderRadius.circular(ForestRadii.tile),
                      ),
                      child: const Icon(Icons.add_a_photo_outlined,
                          size: 26, color: ForestColors.forestMid),
                    ),
                    const SizedBox(height: ForestSpacing.lg),
                    Text('No photo yet', style: text.titleMedium),
                    const SizedBox(height: ForestSpacing.xs),
                    Text('JPG or PNG, up to 20 MB', style: text.bodySmall),
                  ],
                ),
              )
            : Stack(
                fit: StackFit.expand,
                children: [
                  NetworkPhoto(url: photoPath!),
                  if (scanning) ...[
                    DecoratedBox(
                      decoration: BoxDecoration(
                        color: ForestColors.primary.withValues(alpha: 0.55),
                      ),
                    ),
                    const _ScanSweep(),
                    Center(
                      child: Column(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          const SizedBox(
                            width: 32,
                            height: 32,
                            child: CircularProgressIndicator(
                              strokeWidth: 2.5,
                              valueColor:
                                  AlwaysStoppedAnimation(ForestColors.mint),
                            ),
                          ),
                          const SizedBox(height: ForestSpacing.md),
                          Text(
                            'Reading your photo…',
                            style: text.titleMedium
                                ?.copyWith(color: Colors.white),
                          ),
                        ],
                      ),
                    ),
                  ],
                ],
              ),
      ),
    );
  }
}

/// Animated horizontal sweep suggesting an active scan.
class _ScanSweep extends StatefulWidget {
  const _ScanSweep();

  @override
  State<_ScanSweep> createState() => _ScanSweepState();
}

class _ScanSweepState extends State<_ScanSweep>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller = AnimationController(
    vsync: this,
    duration: const Duration(milliseconds: 1400),
  )..repeat(reverse: true);

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: _controller,
      builder: (context, _) {
        return Align(
          alignment: Alignment(0, _controller.value * 2 - 1),
          child: Container(
            height: 3,
            decoration: BoxDecoration(
              gradient: LinearGradient(
                colors: [
                  ForestColors.mint.withValues(alpha: 0),
                  ForestColors.mint,
                  ForestColors.mint.withValues(alpha: 0),
                ],
              ),
            ),
          ),
        );
      },
    );
  }
}
