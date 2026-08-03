import 'package:flutter/material.dart';

import '../../theme/forest_theme.dart';
import 'glass_panel.dart';

class ForestNavItem {
  const ForestNavItem({
    required this.icon,
    required this.activeIcon,
    required this.label,
  });

  final IconData icon;
  final IconData activeIcon;
  final String label;
}

/// The shared floating bottom navigation.
///
/// Rebuilds the Figma "Bottom Navigation Bar" frame: an 80pt frosted bar with
/// 32-radius top corners, a forest pill behind the active destination, and a
/// raised circular Create action in the centre.
class FloatingBottomNav extends StatelessWidget {
  const FloatingBottomNav({
    super.key,
    required this.currentIndex,
    required this.onDestinationSelected,
    required this.onCreatePressed,
    this.items = defaultItems,
  });

  final int currentIndex;
  final ValueChanged<int> onDestinationSelected;
  final VoidCallback onCreatePressed;
  final List<ForestNavItem> items;

  /// Home, Real Estate, [Create], Chat, Services — the order drawn in Figma.
  static const defaultItems = <ForestNavItem>[
    ForestNavItem(
      icon: Icons.home_outlined,
      activeIcon: Icons.home_rounded,
      label: 'Home',
    ),
    ForestNavItem(
      icon: Icons.apartment_outlined,
      activeIcon: Icons.apartment_rounded,
      label: 'Real Estate',
    ),
    ForestNavItem(
      icon: Icons.chat_bubble_outline_rounded,
      activeIcon: Icons.chat_bubble_rounded,
      label: 'Chat',
    ),
    ForestNavItem(
      icon: Icons.handyman_outlined,
      activeIcon: Icons.handyman_rounded,
      label: 'Services',
    ),
  ];

  @override
  Widget build(BuildContext context) {
    final bottomInset = MediaQuery.viewPaddingOf(context).bottom;

    // The Create button overflows the bar upward, so the stack must not clip.
    return SizedBox(
      height: 80 + bottomInset + 12,
      child: Stack(
        clipBehavior: Clip.none,
        alignment: Alignment.bottomCenter,
        children: [
          GlassPanel(
            blur: 40,
            color: ForestColors.background.withValues(alpha: 0.90),
            borderRadius: ForestRadii.brSheetTop,
            boxShadow: ForestShadows.bottomNav,
            child: SizedBox(
              height: 80 + bottomInset,
              child: Padding(
                padding: EdgeInsets.only(bottom: bottomInset),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  children: [
                    _NavButton(
                      item: items[0],
                      selected: currentIndex == 0,
                      onTap: () => onDestinationSelected(0),
                    ),
                    _NavButton(
                      item: items[1],
                      selected: currentIndex == 1,
                      onTap: () => onDestinationSelected(1),
                    ),
                    // Reserve the centre column for the raised action.
                    const SizedBox(width: 56),
                    _NavButton(
                      item: items[2],
                      selected: currentIndex == 2,
                      onTap: () => onDestinationSelected(2),
                    ),
                    _NavButton(
                      item: items[3],
                      selected: currentIndex == 3,
                      onTap: () => onDestinationSelected(3),
                    ),
                  ],
                ),
              ),
            ),
          ),
          Positioned(
            bottom: bottomInset + 26,
            child: _CreateButton(onTap: onCreatePressed),
          ),
        ],
      ),
    );
  }
}

class _NavButton extends StatelessWidget {
  const _NavButton({
    required this.item,
    required this.selected,
    required this.onTap,
  });

  final ForestNavItem item;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final color =
        selected ? ForestColors.navActive : ForestColors.textSecondary;

    return Semantics(
      button: true,
      selected: selected,
      label: item.label,
      excludeSemantics: true,
      child: Opacity(
        opacity: selected ? 1 : 0.7,
        child: InkWell(
          onTap: onTap,
          borderRadius: ForestRadii.brPill,
          child: AnimatedContainer(
            duration: ForestMotion.standard,
            curve: ForestMotion.curve,
            constraints: const BoxConstraints(
              minWidth: ForestA11y.minTapTarget,
              minHeight: 50,
            ),
            padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 4),
            decoration: BoxDecoration(
              color:
                  selected ? ForestColors.forestAccent : Colors.transparent,
              borderRadius: ForestRadii.brPill,
            ),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(selected ? item.activeIcon : item.icon,
                    size: 18, color: color),
                const SizedBox(height: 2),
                Text(
                  item.label,
                  maxLines: 1,
                  style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                        fontSize: 12,
                        fontWeight:
                            selected ? FontWeight.w600 : FontWeight.w400,
                        color: color,
                      ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _CreateButton extends StatelessWidget {
  const _CreateButton({required this.onTap});

  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Semantics(
      button: true,
      label: 'Create a listing',
      excludeSemantics: true,
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          DecoratedBox(
            decoration: const BoxDecoration(
              shape: BoxShape.circle,
              boxShadow: ForestShadows.fab,
            ),
            child: Container(
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                border:
                    Border.all(color: ForestColors.background, width: 4),
              ),
              child: Material(
                color: ForestColors.primary,
                shape: const CircleBorder(),
                clipBehavior: Clip.antiAlias,
                child: InkWell(
                  onTap: onTap,
                  child: const SizedBox(
                    width: 48,
                    height: 48,
                    child: Icon(Icons.add_rounded,
                        size: 24, color: Colors.white),
                  ),
                ),
              ),
            ),
          ),
          const SizedBox(height: 2),
          Text(
            'Create',
            style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                  fontSize: 12,
                  color: ForestColors.textSecondary,
                ),
          ),
        ],
      ),
    );
  }
}
