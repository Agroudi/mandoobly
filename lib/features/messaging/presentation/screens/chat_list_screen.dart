import 'package:flutter/material.dart';

import '../../../../core/data/mock_data.dart';
import '../../../../core/widgets/widgets.dart';
import '../../../../theme/forest_theme.dart';

/// Conversations list backing the Chat destination in the bottom navigation.
class ChatListScreen extends StatelessWidget {
  const ChatListScreen({super.key});

  static const _conversations = <({
    String name,
    String avatar,
    String message,
    String time,
    int unread,
  })>[
    (
      name: 'Julian Sterling',
      avatar: 'assets/images/professional_services_01.png',
      message: "I'll arrive at 09:00 with the lighting controllers.",
      time: '09:41',
      unread: 2,
    ),
    (
      name: 'Marcus Vane',
      avatar: 'assets/images/real_estate_hub_07.png',
      message: 'The Oak & Iron viewing is confirmed for Saturday.',
      time: 'Yesterday',
      unread: 0,
    ),
    (
      name: 'Elena Vance',
      avatar: 'assets/images/professional_services_02.png',
      message: 'Sending the plaster samples over this afternoon.',
      time: 'Tuesday',
      unread: 0,
    ),
    (
      name: 'Elite Curations',
      avatar: 'assets/images/mandobly_reels_04.png',
      message: 'The Emerald View penthouse is now open for private tours.',
      time: '28 Jul',
      unread: 1,
    ),
  ];

  @override
  Widget build(BuildContext context) {
    final text = Theme.of(context).textTheme;

    return Scaffold(
      backgroundColor: ForestColors.background,
      body: CustomScrollView(
        slivers: [
          SliverToBoxAdapter(
            child: SafeArea(
              bottom: false,
              child: Padding(
                padding: const EdgeInsets.fromLTRB(
                  ForestSpacing.gutter,
                  ForestSpacing.section,
                  ForestSpacing.gutter,
                  ForestSpacing.gutter,
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text('Messages', style: text.displayMedium),
                    const SizedBox(height: ForestSpacing.sm),
                    Text(
                      'Talk directly with agents and verified professionals.',
                      style: text.bodyLarge
                          ?.copyWith(color: ForestColors.textSecondary),
                    ),
                    const SizedBox(height: ForestSpacing.gutter),
                    AvatarStack(
                      imageUrls: const [
                        'assets/images/professional_services_01.png',
                        'assets/images/professional_services_02.png',
                        'assets/images/professional_services_03.png',
                        'assets/images/professional_services_04.png',
                        'assets/images/real_estate_hub_07.png',
                      ],
                      label: 'Active in the last hour',
                    ),
                  ],
                ),
              ),
            ),
          ),
          SliverPadding(
            padding: ForestSpacing.gutterH,
            sliver: SliverList.separated(
              itemCount: _conversations.length,
              separatorBuilder: (_, _) =>
                  const SizedBox(height: ForestSpacing.sm),
              itemBuilder: (context, i) {
                final chat = _conversations[i];
                return _ConversationRow(
                  name: chat.name,
                  avatar: chat.avatar,
                  message: chat.message,
                  time: chat.time,
                  unread: chat.unread,
                  onTap: () {},
                );
              },
            ),
          ),
          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.all(ForestSpacing.gutter),
              child: Text(
                'Signed in as ${MockData.currentUser.email}',
                style: text.bodySmall,
              ),
            ),
          ),
          const SliverToBoxAdapter(child: SizedBox(height: 120)),
        ],
      ),
    );
  }
}

class _ConversationRow extends StatelessWidget {
  const _ConversationRow({
    required this.name,
    required this.avatar,
    required this.message,
    required this.time,
    required this.unread,
    this.onTap,
  });

  final String name;
  final String avatar;
  final String message;
  final String time;
  final int unread;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final text = Theme.of(context).textTheme;
    final hasUnread = unread > 0;

    return Semantics(
      button: true,
      label: hasUnread
          ? '$name, $unread unread messages. $message'
          : '$name. $message',
      excludeSemantics: true,
      child: Material(
        color: ForestColors.cardWhite,
        borderRadius: ForestRadii.brTile,
        clipBehavior: Clip.antiAlias,
        child: InkWell(
          onTap: onTap,
          child: Container(
            decoration: BoxDecoration(
              borderRadius: ForestRadii.brTile,
              border: Border.all(color: ForestColors.borderHairline),
            ),
            padding: const EdgeInsets.all(ForestSpacing.md),
            child: Row(
              children: [
                ClipOval(
                  child: NetworkPhoto(url: avatar, width: 48, height: 48),
                ),
                const SizedBox(width: ForestSpacing.md),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Text(
                        name,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: text.titleMedium,
                      ),
                      Text(
                        message,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: text.bodySmall?.copyWith(
                          color: hasUnread
                              ? ForestColors.textPrimary
                              : ForestColors.textSecondary,
                          fontWeight:
                              hasUnread ? FontWeight.w600 : FontWeight.w400,
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(width: ForestSpacing.sm),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.end,
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text(time, style: text.bodySmall),
                    const SizedBox(height: ForestSpacing.xs),
                    if (hasUnread)
                      Container(
                        padding: const EdgeInsets.symmetric(
                            horizontal: 7, vertical: 2),
                        decoration: const BoxDecoration(
                          color: ForestColors.forestAccent,
                          borderRadius: ForestRadii.brPill,
                        ),
                        child: Text(
                          '$unread',
                          style: text.labelSmall?.copyWith(
                            color: Colors.white,
                            letterSpacing: 0,
                          ),
                        ),
                      ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
