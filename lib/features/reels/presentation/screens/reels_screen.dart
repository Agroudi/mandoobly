import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../../../../core/data/mock_data.dart';
import '../../../../core/models/reel.dart';
import '../../../../core/widgets/widgets.dart';
import '../../../../theme/forest_theme.dart';

/// Immersive vertical reel feed.
class ReelsScreen extends StatefulWidget {
  const ReelsScreen({super.key});

  @override
  State<ReelsScreen> createState() => _ReelsScreenState();
}

class _ReelsScreenState extends State<ReelsScreen> {
  final _liked = <String>{};
  final _saved = <String>{};

  @override
  Widget build(BuildContext context) {
    return AnnotatedRegion<SystemUiOverlayStyle>(
      // Content is dark, so status-bar glyphs must be light.
      value: SystemUiOverlayStyle.light,
      child: Scaffold(
        backgroundColor: Colors.black,
        extendBodyBehindAppBar: true,
        body: PageView.builder(
          scrollDirection: Axis.vertical,
          itemCount: MockData.reels.length,
          itemBuilder: (context, i) {
            final reel = MockData.reels[i];
            return _ReelPage(
              reel: reel,
              isLiked: _liked.contains(reel.id),
              isSaved: _saved.contains(reel.id),
              onLike: () => setState(() {
                if (!_liked.remove(reel.id)) _liked.add(reel.id);
              }),
              onSave: () => setState(() {
                if (!_saved.remove(reel.id)) _saved.add(reel.id);
              }),
            );
          },
        ),
      ),
    );
  }
}

class _ReelPage extends StatelessWidget {
  const _ReelPage({
    required this.reel,
    required this.isLiked,
    required this.isSaved,
    required this.onLike,
    required this.onSave,
  });

  final Reel reel;
  final bool isLiked;
  final bool isSaved;
  final VoidCallback onLike;
  final VoidCallback onSave;

  @override
  Widget build(BuildContext context) {
    final text = Theme.of(context).textTheme;

    return Stack(
      fit: StackFit.expand,
      children: [
        NetworkPhoto(url: reel.thumbnailUrl),
        // Top and bottom scrims keep the chrome readable over any frame.
        DecoratedBox(
          decoration: BoxDecoration(
            gradient: LinearGradient(
              begin: Alignment.topCenter,
              end: Alignment.bottomCenter,
              stops: const [0, 0.25, 0.55, 1],
              colors: [
                Colors.black.withValues(alpha: 0.55),
                Colors.transparent,
                Colors.transparent,
                Colors.black.withValues(alpha: 0.85),
              ],
            ),
          ),
        ),

        SafeArea(
          child: Padding(
            padding: ForestSpacing.gutterH,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Text(
                      'Mandobly',
                      style: text.headlineLarge?.copyWith(color: Colors.white),
                    ),
                    const Spacer(),
                    IconButton(
                      icon: const Icon(Icons.camera_alt_outlined,
                          color: Colors.white),
                      tooltip: 'Create a reel',
                      onPressed: () {},
                    ),
                  ],
                ),
                const Spacer(),
                Row(
                  crossAxisAlignment: CrossAxisAlignment.end,
                  children: [
                    Expanded(child: _ReelDetails(reel: reel)),
                    const SizedBox(width: ForestSpacing.lg),
                    ReelActionRail(
                      likes: reel.likes,
                      comments: reel.comments,
                      shares: reel.shares,
                      isLiked: isLiked,
                      isSaved: isSaved,
                      onLike: onLike,
                      onSave: onSave,
                      onComment: () {},
                      onShare: () {},
                    ),
                  ],
                ),
                const SizedBox(height: ForestSpacing.gutter),
                _ReelActions(reel: reel),
                // Clear the floating navigation bar.
                const SizedBox(height: 110),
              ],
            ),
          ),
        ),
      ],
    );
  }
}

class _ReelDetails extends StatelessWidget {
  const _ReelDetails({required this.reel});

  final Reel reel;

  @override
  Widget build(BuildContext context) {
    final text = Theme.of(context).textTheme;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisSize: MainAxisSize.min,
      children: [
        Row(
          children: [
            ClipOval(
              child: NetworkPhoto(
                url: reel.authorAvatar,
                width: 40,
                height: 40,
              ),
            ),
            const SizedBox(width: ForestSpacing.md),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(
                    reel.authorName,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: text.headlineSmall?.copyWith(color: Colors.white),
                  ),
                  Text(
                    reel.isAuthorVerified
                        ? 'Premium Member • Verified'
                        : 'Member',
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: text.bodySmall?.copyWith(
                      color: Colors.white.withValues(alpha: 0.80),
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(width: ForestSpacing.sm),
            _FollowButton(),
          ],
        ),
        const SizedBox(height: ForestSpacing.lg),
        Text(
          reel.caption,
          maxLines: 2,
          overflow: TextOverflow.ellipsis,
          style: text.bodyLarge?.copyWith(color: Colors.white),
        ),
        if (reel.soundtrack != null) ...[
          const SizedBox(height: ForestSpacing.sm),
          Row(
            children: [
              const Icon(Icons.music_note_rounded,
                  size: 14, color: Colors.white),
              const SizedBox(width: ForestSpacing.xs),
              Expanded(
                child: Text(
                  reel.soundtrack!,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: text.bodySmall?.copyWith(
                    color: Colors.white.withValues(alpha: 0.80),
                  ),
                ),
              ),
            ],
          ),
        ],
      ],
    );
  }
}

class _FollowButton extends StatefulWidget {
  @override
  State<_FollowButton> createState() => _FollowButtonState();
}

class _FollowButtonState extends State<_FollowButton> {
  bool _following = false;

  @override
  Widget build(BuildContext context) {
    return Semantics(
      button: true,
      label: _following ? 'Unfollow' : 'Follow',
      excludeSemantics: true,
      child: OutlinedButton(
        onPressed: () => setState(() => _following = !_following),
        style: OutlinedButton.styleFrom(
          minimumSize: const Size(81, 38),
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
          foregroundColor: Colors.white,
          backgroundColor:
              _following ? Colors.white.withValues(alpha: 0.20) : null,
          side: BorderSide(color: Colors.white.withValues(alpha: 0.40)),
        ),
        child: Text(
          _following ? 'Following' : 'Follow',
          style: Theme.of(context)
              .textTheme
              .bodyLarge
              ?.copyWith(color: Colors.white),
        ),
      ),
    );
  }
}

/// Paired call-to-action row: a glass primary and a forest accent action.
class _ReelActions extends StatelessWidget {
  const _ReelActions({required this.reel});

  final Reel reel;

  @override
  Widget build(BuildContext context) {
    final text = Theme.of(context).textTheme;

    return Row(
      children: [
        Expanded(
          flex: 2,
          child: GlassPanel(
            borderRadius: BorderRadius.circular(ForestRadii.chip),
            color: ForestColors.textStrong.withValues(alpha: 0.40),
            border: Border.all(color: Colors.white.withValues(alpha: 0.20)),
            child: InkWell(
              onTap: () {},
              child: SizedBox(
                height: 62,
                child: Center(
                  child: Padding(
                    padding: const EdgeInsets.symmetric(
                        horizontal: ForestSpacing.md),
                    child: Text(
                      reel.ctaLabel ?? 'View Details',
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: text.headlineSmall?.copyWith(color: Colors.white),
                    ),
                  ),
                ),
              ),
            ),
          ),
        ),
        const SizedBox(width: ForestSpacing.md),
        Expanded(
          child: Material(
            color: ForestColors.forestMid,
            borderRadius: BorderRadius.circular(ForestRadii.chip),
            clipBehavior: Clip.antiAlias,
            child: InkWell(
              onTap: () {},
              child: SizedBox(
                height: 62,
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    const Icon(Icons.chat_bubble_outline_rounded,
                        size: 18, color: Colors.white),
                    const SizedBox(width: ForestSpacing.sm),
                    Flexible(
                      child: Text(
                        'Chat',
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style:
                            text.headlineSmall?.copyWith(color: Colors.white),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ],
    );
  }
}
