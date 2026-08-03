import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../../../routing/app_routes.dart';
import '../../../../theme/forest_theme.dart';

/// Branded launch screen; advances to onboarding once the frame settles.
class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller = AnimationController(
    vsync: this,
    duration: const Duration(milliseconds: 900),
  )..forward();

  @override
  void initState() {
    super.initState();
    _advance();
  }

  Future<void> _advance() async {
    await Future<void>.delayed(const Duration(milliseconds: 1600));
    if (mounted) context.go(AppRoutes.onboarding);
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final text = Theme.of(context).textTheme;

    return Scaffold(
      backgroundColor: ForestColors.primary,
      body: Center(
        child: FadeTransition(
          opacity: _controller,
          child: ScaleTransition(
            scale: Tween<double>(begin: 0.92, end: 1).animate(
              CurvedAnimation(parent: _controller, curve: ForestMotion.curve),
            ),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Container(
                  width: 88,
                  height: 88,
                  decoration: BoxDecoration(
                    color: ForestColors.mint,
                    borderRadius: BorderRadius.circular(28),
                  ),
                  child: const Icon(Icons.forest_rounded,
                      size: 40, color: ForestColors.forestAccent),
                ),
                const SizedBox(height: ForestSpacing.xl),
                Text(
                  'Mandobly',
                  style: text.displayLarge?.copyWith(color: Colors.white),
                ),
                const SizedBox(height: ForestSpacing.sm),
                Text(
                  'Luxury, intelligently curated',
                  style: text.bodyMedium?.copyWith(color: ForestColors.mint),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
