import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../core/widgets/widgets.dart';
import '../theme/forest_theme.dart';
import 'app_routes.dart';

/// Hosts the four primary destinations behind the shared floating navigation.
///
/// The bar floats over the content, so each destination pads its own scroll
/// extent rather than the shell inserting a gap.
class ShellScreen extends StatelessWidget {
  const ShellScreen({super.key, required this.navigationShell});

  final StatefulNavigationShell navigationShell;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: ForestColors.background,
      extendBody: true,
      body: navigationShell,
      bottomNavigationBar: FloatingBottomNav(
        currentIndex: navigationShell.currentIndex,
        onDestinationSelected: (index) => navigationShell.goBranch(
          index,
          // Tapping the active tab returns it to its root.
          initialLocation: index == navigationShell.currentIndex,
        ),
        onCreatePressed: () => context.push(AppRoutes.createAd),
      ),
    );
  }
}
