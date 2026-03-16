// lib/screens/home_feed_screen.dart

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../providers/feed_provider.dart';
import '../widgets/post_card.dart';
import '../widgets/stories_tray.dart';
import '../widgets/shimmer_loader.dart';
import '../widgets/top_nav_bar.dart';

class HomeFeedScreen extends ConsumerStatefulWidget {
  const HomeFeedScreen({super.key});

  @override
  ConsumerState<HomeFeedScreen> createState() => _HomeFeedScreenState();
}

class _HomeFeedScreenState extends ConsumerState<HomeFeedScreen> {
  final _scrollCtrl = ScrollController();

  @override
  void initState() {
    super.initState();
    _scrollCtrl.addListener(_onScroll);
  }

  @override
  void dispose() {
    _scrollCtrl.dispose();
    super.dispose();
  }

  void _onScroll() {
    final max = _scrollCtrl.position.maxScrollExtent;
    final pos = _scrollCtrl.offset;
    // Trigger 2 posts (~800px) before end
    if (pos >= max - 800) {
      ref.read(feedProvider.notifier).fetchNextPage();
    }
  }

  void _snack(String msg) {
    ScaffoldMessenger.of(context).hideCurrentSnackBar();
    ScaffoldMessenger.of(context).showSnackBar(SnackBar(
      content: Text(msg, style: const TextStyle(fontSize: 13.5)),
      behavior: SnackBarBehavior.floating,
      duration: const Duration(seconds: 3),
      backgroundColor: const Color(0xFF262626),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
      margin: const EdgeInsets.fromLTRB(16, 0, 16, 14),
    ));
  }

  @override
  Widget build(BuildContext context) {
    final feed = ref.watch(feedProvider);
    final stories = ref.watch(storiesProvider);

    return Scaffold(
      backgroundColor: Colors.white,
      appBar: InstagramTopBar(
        onNotification: () => _snack('Notifications coming soon'),
        onMessages: () => _snack('Direct messages coming soon'),
      ),
      body: feed.isLoading
          ? _shimmer()
          : CustomScrollView(
              controller: _scrollCtrl,
              physics: const BouncingScrollPhysics(
                parent: AlwaysScrollableScrollPhysics(),
              ),
              slivers: [
                // Stories tray
                SliverToBoxAdapter(
                  child: stories.when(
                    data: (s) => Column(children: [
                      StoriesTray(stories: s),
                      const Divider(height: 0, thickness: 0.3, color: Color(0xFFDBDBDB)),
                    ]),
                    loading: () => const Column(children: [
                      ShimmerStoriesTray(),
                      Divider(height: 0, thickness: 0.3, color: Color(0xFFDBDBDB)),
                    ]),
                    error: (_, __) => const SizedBox.shrink(),
                  ),
                ),
                // Posts
                SliverList(
                  delegate: SliverChildBuilderDelegate(
                    (ctx, i) {
                      if (i >= feed.posts.length) return null;
                      final p = feed.posts[i];
                      return PostCard(
                        key: ValueKey(p.id),
                        post: p,
                        onLike: () => ref.read(feedProvider.notifier).toggleLike(p.id),
                        onSave: () => ref.read(feedProvider.notifier).toggleSave(p.id),
                        onUnimplemented: () => _snack('This feature is not implemented yet'),
                      );
                    },
                    childCount: feed.posts.length,
                  ),
                ),
                // Footer
                SliverToBoxAdapter(child: _footer(feed)),
              ],
            ),
    );
  }

  Widget _shimmer() {
    return ListView(
      physics: const NeverScrollableScrollPhysics(),
      children: const [
        ShimmerStoriesTray(),
        Divider(height: 0, thickness: 0.3, color: Color(0xFFDBDBDB)),
        ShimmerPostCard(),
        ShimmerPostCard(),
        ShimmerPostCard(),
      ],
    );
  }

  Widget _footer(FeedState s) {
    if (s.isFetchingMore) {
      return const Padding(
        padding: EdgeInsets.symmetric(vertical: 20),
        child: Center(
          child: SizedBox(
            width: 22,
            height: 22,
            child: CircularProgressIndicator(strokeWidth: 2, color: Color(0xFF737373)),
          ),
        ),
      );
    }
    if (!s.hasMore) {
      return Padding(
        padding: const EdgeInsets.fromLTRB(24, 28, 24, 32),
        child: Column(children: [
          const Divider(color: Color(0xFFDBDBDB)),
          const SizedBox(height: 20),
          const Icon(Icons.camera_alt_outlined, size: 52, color: Color(0xFF8E8E8E)),
          const SizedBox(height: 12),
          const Text(
            "You're all caught up",
            style: TextStyle(fontSize: 16, fontWeight: FontWeight.w700, color: Colors.black),
          ),
          const SizedBox(height: 5),
          const Text(
            'You have seen all new posts from the\npast 3 days.',
            textAlign: TextAlign.center,
            style: TextStyle(fontSize: 13.5, color: Color(0xFF737373), height: 1.5),
          ),
          const SizedBox(height: 16),
          GestureDetector(
            onTap: () {},
            child: const Text(
              'View older posts',
              style: TextStyle(
                fontSize: 13.5,
                fontWeight: FontWeight.w700,
                color: Color(0xFF3797EF),
              ),
            ),
          ),
        ]),
      );
    }
    return const SizedBox(height: 8);
  }
}
