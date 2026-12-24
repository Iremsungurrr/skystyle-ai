import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

import '../../../../core/errors/app_exceptions.dart';
import '../../../../core/utils/logger.dart';
import '../../../../shared/models/outfit_post_model.dart';

// ── Provider ─────────────────────────────────────────

final socialDataSourceProvider = Provider<SocialDataSource>((ref) {
  return SocialDataSourceImpl(Supabase.instance.client);
});

// ── Interface ─────────────────────────────────────────

abstract interface class SocialDataSource {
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

// ── Implementation ────────────────────────────────────

class SocialDataSourceImpl implements SocialDataSource {
  SocialDataSourceImpl(this._client);

  final SupabaseClient _client;

  // ── Feed ─────────────────────────────────────────

  @override
  Future<List<OutfitPostModel>> fetchFeed({
    int limit = 20,
    int offset = 0,
    String? currentUserId,
  }) async {
    try {
      final rows = await _client
          .from('outfit_posts')
          .select()
          .order('created_at', ascending: false)
          .range(offset, offset + limit - 1);

      return _attachInteractions(
        rows.cast<Map<String, dynamic>>(),
        currentUserId,
      );
    } catch (e) {
      AppLogger.logError('SocialDS: fetchFeed', error: e);
      throw UnknownException(message: 'Feed yüklenemedi: $e');
    }
  }

  @override
  Future<List<OutfitPostModel>> fetchUserPosts(
    String userId, {
    String? currentUserId,
  }) async {
    try {
      final rows = await _client
          .from('outfit_posts')
          .select()
          .eq('user_id', userId)
          .order('created_at', ascending: false);

      return _attachInteractions(
        rows.cast<Map<String, dynamic>>(),
        currentUserId,
      );
    } catch (e) {
      AppLogger.logError('SocialDS: fetchUserPosts', error: e);
      throw UnknownException(message: 'Gönderiler yüklenemedi: $e');
    }
  }

  // ── Post CRUD ─────────────────────────────────────

  @override
  Future<OutfitPostModel> createPost({
    required String userId,
    required String? userName,
    String? imageUrl,
    String? caption,
    List<String> tags = const [],
  }) async {
    try {
      final row = await _client
          .from('outfit_posts')
          .insert({
            'user_id': userId,
            'user_name': userName,
            'image_url': imageUrl,
            'caption': caption,
            'tags': tags,
            'like_count': 0,
            'save_count': 0,
          })
          .select()
          .single();

      return _mapRow(row as Map<String, dynamic>, false, false);
    } catch (e) {
      AppLogger.logError('SocialDS: createPost', error: e);
      throw UnknownException(message: 'Gönderi oluşturulamadı: $e');
    }
  }

  @override
  Future<void> deletePost(String postId) async {
    try {
      await _client.from('outfit_posts').delete().eq('id', postId);
    } catch (e) {
      throw UnknownException(message: 'Gönderi silinemedi: $e');
    }
  }

  // ── Likes ─────────────────────────────────────────

  @override
  Future<bool> toggleLike(String postId, String userId) async {
    try {
      final existing = await _client
          .from('post_likes')
          .select('id')
          .eq('post_id', postId)
          .eq('user_id', userId)
          .maybeSingle();

      if (existing != null) {
        await _client
            .from('post_likes')
            .delete()
            .eq('post_id', postId)
            .eq('user_id', userId);
        await _client.rpc(
          'decrement_like_count',
          params: {'p_post_id': postId},
        );
        return false;
      } else {
        await _client
            .from('post_likes')
            .insert({'post_id': postId, 'user_id': userId});
        await _client.rpc(
          'increment_like_count',
          params: {'p_post_id': postId},
        );
        return true;
      }
    } catch (e) {
      throw UnknownException(message: 'Beğeni işlemi başarısız: $e');
    }
  }

  // ── Saves ─────────────────────────────────────────

  @override
  Future<bool> toggleSave(String postId, String userId) async {
    try {
      final existing = await _client
          .from('post_saves')
          .select('id')
          .eq('post_id', postId)
          .eq('user_id', userId)
          .maybeSingle();

      if (existing != null) {
        await _client
            .from('post_saves')
            .delete()
            .eq('post_id', postId)
            .eq('user_id', userId);
        await _client.rpc(
          'decrement_save_count',
          params: {'p_post_id': postId},
        );
        return false;
      } else {
        await _client
            .from('post_saves')
            .insert({'post_id': postId, 'user_id': userId});
        await _client.rpc(
          'increment_save_count',
          params: {'p_post_id': postId},
        );
        return true;
      }
    } catch (e) {
      throw UnknownException(message: 'Kaydetme işlemi başarısız: $e');
    }
  }

  // ── Follows ───────────────────────────────────────

  @override
  Future<bool> toggleFollow(String followerId, String followingId) async {
    try {
      final existing = await _client
          .from('user_follows')
          .select('id')
          .eq('follower_id', followerId)
          .eq('following_id', followingId)
          .maybeSingle();

      if (existing != null) {
        await _client
            .from('user_follows')
            .delete()
            .eq('follower_id', followerId)
            .eq('following_id', followingId);
        return false;
      } else {
        await _client.from('user_follows').insert({
          'follower_id': followerId,
          'following_id': followingId,
        });
        return true;
      }
    } catch (e) {
      throw UnknownException(message: 'Takip işlemi başarısız: $e');
    }
  }

  @override
  Future<bool> isFollowing(String followerId, String followingId) async {
    try {
      final result = await _client
          .from('user_follows')
          .select('id')
          .eq('follower_id', followerId)
          .eq('following_id', followingId)
          .maybeSingle();
      return result != null;
    } catch (_) {
      return false;
    }
  }

  @override
  Future<int> getFollowerCount(String userId) async {
    try {
      final r = await _client
          .from('user_follows')
          .select('id')
          .eq('following_id', userId);
      return (r as List).length;
    } catch (_) {
      return 0;
    }
  }

  @override
  Future<int> getFollowingCount(String userId) async {
    try {
      final r = await _client
          .from('user_follows')
          .select('id')
          .eq('follower_id', userId);
      return (r as List).length;
    } catch (_) {
      return 0;
    }
  }

  // ── Saved Posts ───────────────────────────────────

  @override
  Future<List<OutfitPostModel>> fetchSavedPosts(String userId) async {
    try {
      final saves = await _client
          .from('post_saves')
          .select('post_id')
          .eq('user_id', userId);

      if (saves.isEmpty) return [];

      final postIds = saves.map((s) => s['post_id'] as String).toList();

      final rows = await _client
          .from('outfit_posts')
          .select()
          .inFilter('id', postIds)
          .order('created_at', ascending: false);

      return rows
          .cast<Map<String, dynamic>>()
          .map((r) => _mapRow(r, false, true))
          .toList();
    } catch (e) {
      AppLogger.logError('SocialDS: fetchSavedPosts', error: e);
      throw UnknownException(message: 'Kaydedilenler yüklenemedi: $e');
    }
  }

  // ── Profile ───────────────────────────────────────

  @override
  Future<Map<String, dynamic>?> fetchProfile(String userId) async {
    try {
      return await _client
          .from('profiles')
          .select('display_name, bio, avatar_url')
          .eq('id', userId)
          .maybeSingle();
    } catch (_) {
      return null;
    }
  }

  @override
  Future<void> updateProfile(
    String userId, {
    String? displayName,
    String? bio,
    String? avatarUrl,
  }) async {
    try {
      final data = <String, dynamic>{'id': userId};
      if (displayName != null) data['display_name'] = displayName;
      if (bio != null) data['bio'] = bio;
      if (avatarUrl != null) data['avatar_url'] = avatarUrl;
      await _client.from('profiles').upsert(data);
    } catch (e) {
      throw UnknownException(message: 'Profil güncellenemedi: $e');
    }
  }

  // ── Helpers ───────────────────────────────────────

  Future<List<OutfitPostModel>> _attachInteractions(
    List<Map<String, dynamic>> rows,
    String? currentUserId,
  ) async {
    if (rows.isEmpty) return [];

    final ids = rows.map((r) => r['id'] as String).toList();
    final likedSet = <String>{};
    final savedSet = <String>{};

    if (currentUserId != null) {
      final likes = await _client
          .from('post_likes')
          .select('post_id')
          .eq('user_id', currentUserId)
          .inFilter('post_id', ids);
      for (final l in likes) {
        likedSet.add(l['post_id'] as String);
      }

      final saves = await _client
          .from('post_saves')
          .select('post_id')
          .eq('user_id', currentUserId)
          .inFilter('post_id', ids);
      for (final s in saves) {
        savedSet.add(s['post_id'] as String);
      }
    }

    return rows.map((r) {
      final id = r['id'] as String;
      return _mapRow(r, likedSet.contains(id), savedSet.contains(id));
    }).toList();
  }

  OutfitPostModel _mapRow(
    Map<String, dynamic> row,
    bool isLiked,
    bool isSaved,
  ) =>
      OutfitPostModel(
        id: row['id'] as String,
        userId: row['user_id'] as String,
        userName: row['user_name'] as String?,
        userAvatarUrl: row['user_avatar_url'] as String?,
        imageUrl: row['image_url'] as String?,
        caption: row['caption'] as String?,
        tags: (row['tags'] as List?)?.cast<String>() ?? [],
        likeCount: (row['like_count'] as int?) ?? 0,
        saveCount: (row['save_count'] as int?) ?? 0,
        isLiked: isLiked,
        isSaved: isSaved,
        createdAt: DateTime.parse(row['created_at'] as String),
      );
}
