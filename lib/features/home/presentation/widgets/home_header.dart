import 'package:flutter/material.dart';

import '../../../../core/widgets/widgets.dart';
import '../../../../theme/forest_theme.dart';

/// Translucent home header: avatar, greeting, location, alerts, wordmark.
///
/// Rebuilds the Figma "Header - Top Navigation Anchor" frame.
class HomeHeader extends StatelessWidget implements PreferredSizeWidget {
  const HomeHeader({
    super.key,
    required this.userName,
    required this.location,
    required this.avatarUrl,
    this.unreadCount = 0,
    this.onAvatarTap,
    this.onNotificationsTap,
  });

  final String userName;
  final String location;
  final String avatarUrl;
  final int unreadCount;
  final VoidCallback? onAvatarTap;
  final VoidCallback? onNotificationsTap;

  @override
  Size get preferredSize => const Size.fromHeight(64);

  @override
  Widget build(BuildContext context) {
    final text = Theme.of(context).textTheme;

    return GlassPanel(
      blur: 24,
      color: ForestColors.background.withValues(alpha: 0.80),
      borderRadius: BorderRadius.zero,
      boxShadow: ForestShadows.card,
      child: SafeArea(
        bottom: false,
        child: SizedBox(
          height: 64,
          child: Padding(
            padding: ForestSpacing.gutterH,
            child: Row(
              children: [
                Semantics(
                  button: true,
                  label: 'Open your profile',
                  child: InkWell(
                    onTap: onAvatarTap,
                    customBorder: const CircleBorder(),
                    child: Container(
                      width: 40,
                      height: 40,
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        border: Border.all(
                          color: ForestColors.forestAccent,
                          width: 2,
                        ),
                      ),
                      padding: const EdgeInsets.all(2),
                      child: ClipOval(
                        child: NetworkPhoto(url: avatarUrl),
                      ),
                    ),
                  ),
                ),
                const SizedBox(width: ForestSpacing.md),
                Expanded(
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Welcome, $userName',
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: text.bodySmall,
                      ),
                      Row(
                        children: [
                          const Icon(Icons.place_rounded,
                              size: 13, color: ForestColors.primary),
                          const SizedBox(width: ForestSpacing.xs),
                          Flexible(
                            child: Text(
                              location,
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                              style: text.titleSmall
                                  ?.copyWith(color: ForestColors.textStrong),
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
                const SizedBox(width: ForestSpacing.sm),
                _NotificationButton(
                  count: unreadCount,
                  onTap: onNotificationsTap,
                ),
                const SizedBox(width: ForestSpacing.md),
                // The wordmark yields first on very narrow devices; the
                // greeting and alerts are the functional part of the header.
                Flexible(
                  child: FittedBox(
                    fit: BoxFit.scaleDown,
                    alignment: Alignment.centerRight,
                    child: Text('Mandobly', style: text.headlineLarge),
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

class _NotificationButton extends StatelessWidget {
  const _NotificationButton({required this.count, this.onTap});

  final int count;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    return Semantics(
      button: true,
      label: count > 0 ? '$count unread notifications' : 'Notifications',
      excludeSemantics: true,
      child: Material(
        color: ForestColors.surfaceBanner,
        shape: const CircleBorder(),
        clipBehavior: Clip.antiAlias,
        child: InkWell(
          onTap: onTap,
          child: SizedBox(
            width: 40,
            height: 40,
            child: Stack(
              alignment: Alignment.center,
              children: [
                const Icon(Icons.notifications_none_rounded,
                    size: 20, color: ForestColors.textStrong),
                if (count > 0)
                  Positioned(
                    top: 10,
                    right: 11,
                    child: Container(
                      width: 8,
                      height: 8,
                      decoration: BoxDecoration(
                        color: ForestColors.danger,
                        shape: BoxShape.circle,
                        border: Border.all(
                          color: ForestColors.background,
                          width: 2,
                        ),
                      ),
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
