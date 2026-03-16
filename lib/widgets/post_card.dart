// lib/widgets/post_card.dart

import 'package:flutter/material.dart';
import 'package:cached_network_image/cached_network_image.dart';
import '../models/post_model.dart';
import 'post_carousel.dart';

class PostCard extends StatelessWidget {
  final PostModel post;
  final VoidCallback onLike;
  final VoidCallback onSave;
  final VoidCallback onUnimplemented;

  const PostCard({
    super.key,
    required this.post,
    required this.onLike,
    required this.onSave,
    required this.onUnimplemented,
  });

  String _fmt(int n) {
    if (n >= 1000000) return '${(n / 1000000).toStringAsFixed(1)}M';
    if (n >= 10000) return '${(n / 1000).toStringAsFixed(0)}K';
    if (n >= 1000) return '${(n / 1000).toStringAsFixed(1)}K';
    return '$n';
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _PostHeader(user: post.user, onMore: onUnimplemented),
        _DoubleTapMedia(
          post: post,
          onDoubleTap: () { if (!post.isLiked) onLike(); },
        ),
        _ActionBar(
          post: post,
          onLike: onLike,
          onSave: onSave,
          onUnimplemented: onUnimplemented,
        ),
        Padding(
          padding: const EdgeInsets.fromLTRB(12, 0, 12, 4),
          child: _buildLikeLine(),
        ),
        Padding(
          padding: const EdgeInsets.fromLTRB(12, 0, 12, 3),
          child: _buildCaption(),
        ),
        GestureDetector(
          onTap: onUnimplemented,
          child: Padding(
            padding: const EdgeInsets.fromLTRB(12, 0, 12, 3),
            child: Text(
              'View all ${_fmt(post.commentCount)} comments',
              style: const TextStyle(fontSize: 13.5, color: Color(0xFF737373), height: 1.4),
            ),
          ),
        ),
        Padding(
          padding: const EdgeInsets.fromLTRB(12, 1, 12, 10),
          child: Text(
            post.timeAgo.toUpperCase(),
            style: const TextStyle(fontSize: 10, color: Color(0xFF8E8E8E), letterSpacing: 0.3),
          ),
        ),
        const Divider(height: 0, thickness: 0.3, color: Color(0xFFDBDBDB)),
      ],
    );
  }

  Widget _buildLikeLine() {
    final name = post.likedByPreviews.isNotEmpty ? post.likedByPreviews.first : null;
    if (name != null && !post.isLiked) {
      return RichText(
        text: TextSpan(
          style: const TextStyle(fontSize: 13.5, color: Colors.black, height: 1.4),
          children: [
            const TextSpan(text: 'Liked by '),
            TextSpan(text: name, style: const TextStyle(fontWeight: FontWeight.w700)),
            TextSpan(text: ' and ${_fmt(post.likeCount - 1)} others'),
          ],
        ),
      );
    }
    return Text(
      '${_fmt(post.likeCount)} likes',
      style: const TextStyle(fontSize: 13.5, fontWeight: FontWeight.w700, color: Colors.black),
    );
  }

  Widget _buildCaption() {
    return RichText(
      text: TextSpan(
        style: const TextStyle(fontSize: 13.5, color: Colors.black, height: 1.4),
        children: [
          TextSpan(
            text: post.user.username,
            style: const TextStyle(fontWeight: FontWeight.w700),
          ),
          if (post.user.isVerified)
            const WidgetSpan(
              alignment: PlaceholderAlignment.middle,
              child: Padding(
                padding: EdgeInsets.only(left: 3),
                child: Icon(Icons.verified, size: 12, color: Color(0xFF3797EF)),
              ),
            ),
          const TextSpan(text: '  '),
          TextSpan(text: post.caption),
        ],
      ),
      maxLines: 3,
      overflow: TextOverflow.ellipsis,
    );
  }
}

// ── Double-tap to like with white heart flash ─────────────────────────────────
class _DoubleTapMedia extends StatefulWidget {
  final PostModel post;
  final VoidCallback onDoubleTap;
  const _DoubleTapMedia({required this.post, required this.onDoubleTap});

  @override
  State<_DoubleTapMedia> createState() => _DoubleTapMediaState();
}

class _DoubleTapMediaState extends State<_DoubleTapMedia>
    with SingleTickerProviderStateMixin {
  late AnimationController _ctrl;
  late Animation<double> _scale;
  late Animation<double> _opacity;
  bool _show = false;

  @override
  void initState() {
    super.initState();
    _ctrl = AnimationController(
        vsync: this, duration: const Duration(milliseconds: 750));
    _scale = TweenSequence([
      TweenSequenceItem(tween: Tween(begin: 0.0, end: 1.15), weight: 25),
      TweenSequenceItem(tween: Tween(begin: 1.15, end: 1.0), weight: 20),
      TweenSequenceItem(tween: Tween(begin: 1.0, end: 1.0), weight: 30),
      TweenSequenceItem(tween: Tween(begin: 1.0, end: 0.0), weight: 25),
    ]).animate(CurvedAnimation(parent: _ctrl, curve: Curves.easeOut));
    _opacity = TweenSequence([
      TweenSequenceItem(tween: Tween(begin: 0.0, end: 1.0), weight: 15),
      TweenSequenceItem(tween: Tween(begin: 1.0, end: 1.0), weight: 55),
      TweenSequenceItem(tween: Tween(begin: 1.0, end: 0.0), weight: 30),
    ]).animate(_ctrl);
  }

  @override
  void dispose() { _ctrl.dispose(); super.dispose(); }

  void _onDoubleTap() {
    widget.onDoubleTap();
    setState(() => _show = true);
    _ctrl.forward(from: 0).then((_) {
      if (mounted) setState(() => _show = false);
    });
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onDoubleTap: _onDoubleTap,
      child: Stack(
        alignment: Alignment.center,
        children: [
          PostCarousel(imageUrls: widget.post.imageUrls),
          if (_show)
            AnimatedBuilder(
              animation: _ctrl,
              builder: (_, __) => Opacity(
                opacity: _opacity.value,
                child: Transform.scale(
                  scale: _scale.value,
                  child: const Icon(
                    Icons.favorite,
                    color: Colors.white,
                    size: 88,
                    shadows: [Shadow(color: Colors.black38, blurRadius: 24)],
                  ),
                ),
              ),
            ),
        ],
      ),
    );
  }
}

// ── Post header ───────────────────────────────────────────────────────────────
class _PostHeader extends StatelessWidget {
  final UserModel user;
  final VoidCallback onMore;
  const _PostHeader({required this.user, required this.onMore});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(12, 8, 4, 8),
      child: Row(children: [
        _AvatarRing(user: user),
        const SizedBox(width: 10),
        Expanded(
          child: Row(children: [
            Text(
              user.username,
              style: const TextStyle(
                  fontSize: 13.5, fontWeight: FontWeight.w700, color: Colors.black),
            ),
            if (user.isVerified) ...[
              const SizedBox(width: 4),
              const Icon(Icons.verified, size: 13, color: Color(0xFF3797EF)),
            ],
          ]),
        ),
        GestureDetector(
          onTap: onMore,
          behavior: HitTestBehavior.opaque,
          child: const Padding(
            padding: EdgeInsets.all(8),
            child: Icon(Icons.more_horiz, size: 20, color: Colors.black),
          ),
        ),
      ]),
    );
  }
}

class _AvatarRing extends StatelessWidget {
  final UserModel user;
  const _AvatarRing({required this.user});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 38,
      height: 38,
      child: Stack(alignment: Alignment.center, children: [
        if (user.hasStory)
          Container(
            width: 38,
            height: 38,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              gradient: user.hasSeenStory
                  ? null
                  : const LinearGradient(
                      begin: Alignment.topRight,
                      end: Alignment.bottomLeft,
                      colors: [
                        Color(0xFFFCAF45), Color(0xFFDD2A7B),
                        Color(0xFF8134AF), Color(0xFF515BD4),
                      ],
                    ),
              color: user.hasSeenStory ? const Color(0xFFDBDBDB) : null,
            ),
          ),
        if (user.hasStory)
          Container(
            width: 32,
            height: 32,
            decoration: const BoxDecoration(shape: BoxShape.circle, color: Colors.white),
          ),
        ClipOval(
          child: CachedNetworkImage(
            imageUrl: user.avatarUrl,
            width: user.hasStory ? 30 : 36,
            height: user.hasStory ? 30 : 36,
            fit: BoxFit.cover,
            placeholder: (_, __) => Container(color: const Color(0xFFEFEFEF)),
            errorWidget: (_, __, ___) => Container(
              color: const Color(0xFFEFEFEF),
              child: const Icon(Icons.person, color: Color(0xFFBBBBBB), size: 18),
            ),
          ),
        ),
      ]),
    );
  }
}

// ── Action bar ────────────────────────────────────────────────────────────────
class _ActionBar extends StatelessWidget {
  final PostModel post;
  final VoidCallback onLike;
  final VoidCallback onSave;
  final VoidCallback onUnimplemented;

  const _ActionBar({
    required this.post,
    required this.onLike,
    required this.onSave,
    required this.onUnimplemented,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(8, 8, 8, 4),
      child: Row(children: [
        _LikeBtn(isLiked: post.isLiked, onTap: onLike),
        const SizedBox(width: 2),
        _TapIcon(icon: Icons.chat_bubble_outline_rounded, onTap: onUnimplemented),
        const SizedBox(width: 2),
        _TapIcon(icon: Icons.send_outlined, onTap: onUnimplemented),
        const Spacer(),
        _SaveBtn(isSaved: post.isSaved, onTap: onSave),
      ]),
    );
  }
}

class _TapIcon extends StatelessWidget {
  final IconData icon;
  final VoidCallback onTap;
  const _TapIcon({required this.icon, required this.onTap});

  @override
  Widget build(BuildContext context) => GestureDetector(
        onTap: onTap,
        behavior: HitTestBehavior.opaque,
        child: Padding(
            padding: const EdgeInsets.all(4),
            child: Icon(icon, size: 26, color: Colors.black)),
      );
}

class _LikeBtn extends StatefulWidget {
  final bool isLiked;
  final VoidCallback onTap;
  const _LikeBtn({required this.isLiked, required this.onTap});

  @override
  State<_LikeBtn> createState() => _LikeBtnState();
}

class _LikeBtnState extends State<_LikeBtn> with SingleTickerProviderStateMixin {
  late AnimationController _c;
  late Animation<double> _s;

  @override
  void initState() {
    super.initState();
    _c = AnimationController(vsync: this, duration: const Duration(milliseconds: 200));
    _s = TweenSequence([
      TweenSequenceItem(tween: Tween(begin: 1.0, end: 1.35), weight: 50),
      TweenSequenceItem(tween: Tween(begin: 1.35, end: 1.0), weight: 50),
    ]).animate(CurvedAnimation(parent: _c, curve: Curves.easeInOut));
  }

  @override
  void dispose() { _c.dispose(); super.dispose(); }

  @override
  Widget build(BuildContext context) => GestureDetector(
        onTap: () { _c.forward(from: 0); widget.onTap(); },
        behavior: HitTestBehavior.opaque,
        child: Padding(
          padding: const EdgeInsets.all(4),
          child: ScaleTransition(
            scale: _s,
            child: Icon(
              widget.isLiked ? Icons.favorite : Icons.favorite_border,
              size: 26,
              color: widget.isLiked ? Colors.red : Colors.black,
            ),
          ),
        ),
      );
}

class _SaveBtn extends StatefulWidget {
  final bool isSaved;
  final VoidCallback onTap;
  const _SaveBtn({required this.isSaved, required this.onTap});

  @override
  State<_SaveBtn> createState() => _SaveBtnState();
}

class _SaveBtnState extends State<_SaveBtn> with SingleTickerProviderStateMixin {
  late AnimationController _c;
  late Animation<double> _s;

  @override
  void initState() {
    super.initState();
    _c = AnimationController(vsync: this, duration: const Duration(milliseconds: 200));
    _s = TweenSequence([
      TweenSequenceItem(tween: Tween(begin: 1.0, end: 1.3), weight: 50),
      TweenSequenceItem(tween: Tween(begin: 1.3, end: 1.0), weight: 50),
    ]).animate(CurvedAnimation(parent: _c, curve: Curves.easeInOut));
  }

  @override
  void dispose() { _c.dispose(); super.dispose(); }

  @override
  Widget build(BuildContext context) => GestureDetector(
        onTap: () { _c.forward(from: 0); widget.onTap(); },
        behavior: HitTestBehavior.opaque,
        child: Padding(
          padding: const EdgeInsets.all(4),
          child: ScaleTransition(
            scale: _s,
            child: Icon(
              widget.isSaved ? Icons.bookmark : Icons.bookmark_border,
              size: 26,
              color: Colors.black,
            ),
          ),
        ),
      );
}
