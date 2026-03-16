// lib/providers/feed_provider.dart

import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../models/post_model.dart';
import '../services/post_repository.dart';

final postRepositoryProvider = Provider<PostRepository>((_) => PostRepository());

final storiesProvider = FutureProvider<List<StoryModel>>((ref) {
  return ref.read(postRepositoryProvider).fetchStories();
});

// ── Nav tab state ──────────────────────────────────────────────────────────
final navIndexProvider = StateProvider<int>((_) => 0);

// ── Feed state ─────────────────────────────────────────────────────────────
class FeedState {
  final List<PostModel> posts;
  final bool isLoading;
  final bool isFetchingMore;
  final bool hasMore;
  final int currentPage;

  const FeedState({
    this.posts = const [],
    this.isLoading = true,
    this.isFetchingMore = false,
    this.hasMore = true,
    this.currentPage = 0,
  });

  FeedState copyWith({
    List<PostModel>? posts,
    bool? isLoading,
    bool? isFetchingMore,
    bool? hasMore,
    int? currentPage,
  }) {
    return FeedState(
      posts: posts ?? this.posts,
      isLoading: isLoading ?? this.isLoading,
      isFetchingMore: isFetchingMore ?? this.isFetchingMore,
      hasMore: hasMore ?? this.hasMore,
      currentPage: currentPage ?? this.currentPage,
    );
  }
}

class FeedNotifier extends StateNotifier<FeedState> {
  final PostRepository _repo;
  static const _pageSize = 10;
  static const _maxPages = 5;

  FeedNotifier(this._repo) : super(const FeedState()) {
    _loadInitial();
  }

  Future<void> _loadInitial() async {
    state = state.copyWith(isLoading: true);
    final posts = await _repo.fetchPosts(page: 0, pageSize: _pageSize);
    state = state.copyWith(posts: posts, isLoading: false, currentPage: 1);
  }

  Future<void> fetchNextPage() async {
    if (state.isFetchingMore || !state.hasMore) return;
    if (state.currentPage >= _maxPages) {
      state = state.copyWith(hasMore: false);
      return;
    }
    state = state.copyWith(isFetchingMore: true);
    final more = await _repo.fetchPosts(page: state.currentPage, pageSize: _pageSize);
    state = state.copyWith(
      posts: [...state.posts, ...more],
      isFetchingMore: false,
      currentPage: state.currentPage + 1,
      hasMore: state.currentPage + 1 < _maxPages,
    );
  }

  void toggleLike(String id) {
    state = state.copyWith(
      posts: state.posts.map((p) {
        if (p.id != id) return p;
        final liked = !p.isLiked;
        return p.copyWith(isLiked: liked, likeCount: liked ? p.likeCount + 1 : p.likeCount - 1);
      }).toList(),
    );
  }

  void toggleSave(String id) {
    state = state.copyWith(
      posts: state.posts.map((p) => p.id == id ? p.copyWith(isSaved: !p.isSaved) : p).toList(),
    );
  }
}

final feedProvider = StateNotifierProvider<FeedNotifier, FeedState>((ref) {
  return FeedNotifier(ref.read(postRepositoryProvider));
});
