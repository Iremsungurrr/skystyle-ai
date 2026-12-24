import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../shared/models/outfit_post_model.dart';
import '../../domain/repositories/social_repository.dart';
import '../datasources/social_datasource.dart';

// ── Provider ─────────────────────────────────────────

final socialRepositoryProvider = Provider<SocialRepository>((ref) {
  return SocialRepositoryImpl(ref.read(socialDataSourceProvider));
});

// ── Implementation ────────────────────────────────────

class SocialRepositoryImpl implements SocialRepository {
  SocialRepositoryImpl(this._ds);

  final SocialDataSource _ds;

  @override
  Future<List<OutfitPostModel>> fetchFeed({
    int limit = 20,
    int offset = 0,
    String? currentUserId,
  }) =>
      _ds.fetchFeed(limit: limit, offset: offset, currentUserId: currentUserId);

  @override
  Future<List<OutfitPostModel>> fetchUserPosts(
    String userId, {
    String? currentUserId,
  }) =>
      _ds.fetchUserPosts(userId, currentUserId: currentUserId);

  @override
  Future<OutfitPostModel> createPost({
    required String userId,
    required String? userName,
    String? imageUrl,
    String? caption,
    List<String> tags = const [],
  }) =>
      _ds.createPost(
        userId: userId,
        userName: userName,
        imageUrl: imageUrl,
        caption: caption,
        tags: tags,
      );

  @override
  Future<void> deletePost(String postId) => _ds.deletePost(postId);

  @override
  Future<bool> toggleLike(String postId, String userId) =>
      _ds.toggleLike(postId, userId);

  @override
  Future<bool> toggleSave(String postId, String userId) =>
      _ds.toggleSave(postId, userId);

  @override
  Future<bool> toggleFollow(String followerId, String followingId) =>
      _ds.toggleFollow(followerId, followingId);

  @override
  Future<bool> isFollowing(String followerId, String followingId) =>
      _ds.isFollowing(followerId, followingId);

  @override
  Future<int> getFollowerCount(String userId) =>
      _ds.getFollowerCount(userId);

  @override
  Future<int> getFollowingCount(String userId) =>
      _ds.getFollowingCount(userId);

  @override
  Future<List<OutfitPostModel>> fetchSavedPosts(String userId) =>
      _ds.fetchSavedPosts(userId);

  @override
  Future<Map<String, dynamic>?> fetchProfile(String userId) =>
      _ds.fetchProfile(userId);

  @override
  Future<void> updateProfile(
    String userId, {
    String? displayName,
    String? bio,
    String? avatarUrl,
  }) =>
      _ds.updateProfile(userId,
          displayName: displayName, bio: bio, avatarUrl: avatarUrl);
}
