import '../../../../shared/models/outfit_post_model.dart';

abstract interface class SocialRepository {
  Future<List<OutfitPostModel>> fetchFeed({
    int limit,
    int offset,
    String? currentUserId,
  });

  Future<List<OutfitPostModel>> fetchUserPosts(
    String userId, {
    String? currentUserId,
  });

  Future<OutfitPostModel> createPost({
    required String userId,
    required String? userName,
    String? imageUrl,
    String? caption,
    List<String> tags,
  });

  Future<void> deletePost(String postId);

  Future<bool> toggleLike(String postId, String userId);

  Future<bool> toggleSave(String postId, String userId);

  Future<bool> toggleFollow(String followerId, String followingId);

  Future<bool> isFollowing(String followerId, String followingId);

  Future<int> getFollowerCount(String userId);

  Future<int> getFollowingCount(String userId);

  Future<List<OutfitPostModel>> fetchSavedPosts(String userId);

  Future<Map<String, dynamic>?> fetchProfile(String userId);

  Future<void> updateProfile(
    String userId, {
    String? displayName,
    String? bio,
    String? avatarUrl,
  });
}
