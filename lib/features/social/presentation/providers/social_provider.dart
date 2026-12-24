import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/providers/auth_provider.dart';
import '../../../../shared/models/outfit_post_model.dart';
import '../../data/repositories/social_repository_impl.dart';
import '../../domain/repositories/social_repository.dart';

// ── Feed State ────────────────────────────────────────

class SocialFeedState {
  const SocialFeedState({
    this.posts = const [],
    this.isLoading = false,
    this.isLoadingMore = false,
    this.hasMore = true,
    this.error,
  });

  final List<OutfitPostModel> posts;
  final bool isLoading;
  final bool isLoadingMore;
  final bool hasMore;
  final String? error;

  SocialFeedState copyWith({
    List<OutfitPostModel>? posts,
    bool? isLoading,
    bool? isLoadingMore,
    bool? hasMore,
    String? error,
    bool clearError = false,
  }) =>
      SocialFeedState(
        posts: posts ?? this.posts,
        isLoading: isLoading ?? this.isLoading,
        isLoadingMore: isLoadingMore ?? this.isLoadingMore,
        hasMore: hasMore ?? this.hasMore,
        error: clearError ? null : (error ?? this.error),
      );
}

// ── Feed Notifier ─────────────────────────────────────

class SocialFeedNotifier extends Notifier<SocialFeedState> {
  static const _pageSize = 20;

  @override
  SocialFeedState build() {
    Future.microtask(loadFeed);
    return const SocialFeedState(isLoading: true);
  }

  SocialRepository get _repo => ref.read(socialRepositoryProvider);
  String? get _userId => ref.read(currentUserSyncProvider)?.id;

  Future<void> loadFeed({bool refresh = false}) async {
    if (!refresh && state.isLoading) return;

    state = state.copyWith(isLoading: true, clearError: true);
    try {
      final posts = await _repo.fetchFeed(
        limit: _pageSize,
        offset: 0,
        currentUserId: _userId,
      );
      state = state.copyWith(
        posts: posts,
        isLoading: false,
        hasMore: posts.length == _pageSize,
      );
    } catch (e) {
      state = state.copyWith(isLoading: false, error: 'Feed yüklenemedi: $e');
    }
  }

  Future<void> loadMore() async {
    if (state.isLoadingMore || !state.hasMore) return;
    state = state.copyWith(isLoadingMore: true);
    try {
      final more = await _repo.fetchFeed(
        limit: _pageSize,
        offset: state.posts.length,
        currentUserId: _userId,
      );
      state = state.copyWith(
        posts: [...state.posts, ...more],
        isLoadingMore: false,
        hasMore: more.length == _pageSize,
      );
    } catch (_) {
      state = state.copyWith(isLoadingMore: false);
    }
  }

  Future<void> createPost({
    String? imageUrl,
    String? caption,
    List<String> tags = const [],
  }) async {
    final userId = _userId;
    if (userId == null) return;

    try {
      final userName = ref.read(currentUserSyncProvider)?.displayName;
      final post = await _repo.createPost(
        userId: userId,
        userName: userName,
        imageUrl: imageUrl,
        caption: caption,
        tags: tags,
      );
      state = state.copyWith(posts: [post, ...state.posts]);
    } catch (e) {
      state = state.copyWith(error: 'Gönderi oluşturulamadı: $e');
    }
  }

  Future<void> toggleLike(String postId) async {
    final userId = _userId;
    if (userId == null) return;

    // Optimistic update
    final idx = state.posts.indexWhere((p) => p.id == postId);
    if (idx < 0) return;

    final post = state.posts[idx];
    final wasLiked = post.isLiked;
    final optimistic = post.copyWith(
      isLiked: !wasLiked,
      likeCount: wasLiked ? post.likeCount - 1 : post.likeCount + 1,
    );
    final updated = List<OutfitPostModel>.from(state.posts)..[idx] = optimistic;
    state = state.copyWith(posts: updated);

    try {
      await _repo.toggleLike(postId, userId);
    } catch (_) {
      // Revert on failure
      final reverted =
          List<OutfitPostModel>.from(state.posts)..[idx] = post;
      state = state.copyWith(posts: reverted);
    }
  }

  Future<void> toggleSave(String postId) async {
    final userId = _userId;
    if (userId == null) return;

    final idx = state.posts.indexWhere((p) => p.id == postId);
    if (idx < 0) return;

    final post = state.posts[idx];
    final wasSaved = post.isSaved;
    final optimistic = post.copyWith(
      isSaved: !wasSaved,
      saveCount: wasSaved ? post.saveCount - 1 : post.saveCount + 1,
    );
    final updated = List<OutfitPostModel>.from(state.posts)..[idx] = optimistic;
    state = state.copyWith(posts: updated);

    try {
      await _repo.toggleSave(postId, userId);
    } catch (_) {
      final reverted =
          List<OutfitPostModel>.from(state.posts)..[idx] = post;
      state = state.copyWith(posts: reverted);
    }
  }

  Future<void> deletePost(String postId) async {
    try {
      await _repo.deletePost(postId);
      state = state.copyWith(
        posts: state.posts.where((p) => p.id != postId).toList(),
      );
    } catch (e) {
      state = state.copyWith(error: 'Gönderi silinemedi: $e');
    }
  }
}

final socialFeedProvider =
    NotifierProvider<SocialFeedNotifier, SocialFeedState>(
  SocialFeedNotifier.new,
);

// ── Follow State ──────────────────────────────────────

class FollowState {
  const FollowState({
    this.isFollowing = false,
    this.followerCount = 0,
    this.followingCount = 0,
    this.isLoading = false,
  });

  final bool isFollowing;
  final int followerCount;
  final int followingCount;
  final bool isLoading;

  FollowState copyWith({
    bool? isFollowing,
    int? followerCount,
    int? followingCount,
    bool? isLoading,
  }) =>
      FollowState(
        isFollowing: isFollowing ?? this.isFollowing,
        followerCount: followerCount ?? this.followerCount,
        followingCount: followingCount ?? this.followingCount,
        isLoading: isLoading ?? this.isLoading,
      );
}

class FollowNotifier extends FamilyNotifier<FollowState, String> {
  @override
  FollowState build(String targetUserId) {
    Future.microtask(() => _load(targetUserId));
    return const FollowState(isLoading: true);
  }

  SocialRepository get _repo => ref.read(socialRepositoryProvider);
  String? get _myId => ref.read(currentUserSyncProvider)?.id;

  Future<void> _load(String targetUserId) async {
    final myId = _myId;
    final results = await Future.wait([
      myId != null
          ? _repo.isFollowing(myId, targetUserId)
          : Future.value(false),
      _repo.getFollowerCount(targetUserId),
      _repo.getFollowingCount(targetUserId),
    ]);
    state = FollowState(
      isFollowing: results[0] as bool,
      followerCount: results[1] as int,
      followingCount: results[2] as int,
    );
  }

  Future<void> toggle() async {
    final myId = _myId;
    if (myId == null) return;

    final wasFollowing = state.isFollowing;
    state = state.copyWith(
      isFollowing: !wasFollowing,
      followerCount:
          wasFollowing ? state.followerCount - 1 : state.followerCount + 1,
    );

    try {
      await _repo.toggleFollow(myId, arg);
    } catch (_) {
      state = state.copyWith(
        isFollowing: wasFollowing,
        followerCount:
            wasFollowing ? state.followerCount + 1 : state.followerCount - 1,
      );
    }
  }
}

final followProvider =
    NotifierProvider.family<FollowNotifier, FollowState, String>(
  FollowNotifier.new,
);
