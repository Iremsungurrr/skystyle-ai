import 'dart:io';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

import '../../../../core/providers/auth_provider.dart';
import '../../../../shared/models/outfit_post_model.dart';
import '../../../social/data/repositories/social_repository_impl.dart';
import '../../../social/domain/repositories/social_repository.dart';

// ── State ─────────────────────────────────────────────

class ProfileState {
  const ProfileState({
    this.posts = const [],
    this.savedPosts = const [],
    this.followerCount = 0,
    this.followingCount = 0,
    this.bio,
    this.avatarUrl,
    this.isLoading = false,
    this.isSaving = false,
    this.error,
  });

  final List<OutfitPostModel> posts;
  final List<OutfitPostModel> savedPosts;
  final int followerCount;
  final int followingCount;
  final String? bio;
  final String? avatarUrl;
  final bool isLoading;
  final bool isSaving;
  final String? error;

  ProfileState copyWith({
    List<OutfitPostModel>? posts,
    List<OutfitPostModel>? savedPosts,
    int? followerCount,
    int? followingCount,
    String? bio,
    String? avatarUrl,
    bool? isLoading,
    bool? isSaving,
    String? error,
    bool clearError = false,
  }) =>
      ProfileState(
        posts: posts ?? this.posts,
        savedPosts: savedPosts ?? this.savedPosts,
        followerCount: followerCount ?? this.followerCount,
        followingCount: followingCount ?? this.followingCount,
        bio: bio ?? this.bio,
        avatarUrl: avatarUrl ?? this.avatarUrl,
        isLoading: isLoading ?? this.isLoading,
        isSaving: isSaving ?? this.isSaving,
        error: clearError ? null : (error ?? this.error),
      );
}

// ── Notifier ──────────────────────────────────────────

class ProfileNotifier extends Notifier<ProfileState> {
  @override
  ProfileState build() {
    Future.microtask(load);
    return const ProfileState(isLoading: true);
  }

  SocialRepository get _repo => ref.read(socialRepositoryProvider);
  String? get _userId => ref.read(currentUserSyncProvider)?.id;

  Future<void> load() async {
    final userId = _userId;
    if (userId == null) return;

    state = state.copyWith(isLoading: true, clearError: true);
    try {
      final results = await Future.wait([
        _repo.fetchUserPosts(userId, currentUserId: userId),
        _repo.fetchSavedPosts(userId),
        _repo.getFollowerCount(userId),
        _repo.getFollowingCount(userId),
        _repo.fetchProfile(userId),
      ]);

      final posts = results[0] as List<OutfitPostModel>;
      final saved = results[1] as List<OutfitPostModel>;
      final followers = results[2] as int;
      final following = results[3] as int;
      final profile = results[4] as Map<String, dynamic>?;

      state = state.copyWith(
        posts: posts,
        savedPosts: saved,
        followerCount: followers,
        followingCount: following,
        bio: profile?['bio'] as String?,
        avatarUrl: profile?['avatar_url'] as String?,
        isLoading: false,
      );
    } catch (e) {
      state = state.copyWith(isLoading: false, error: 'Profil yüklenemedi: $e');
    }
  }

  Future<void> updateProfile({String? displayName, String? bio}) async {
    final userId = _userId;
    if (userId == null) return;

    state = state.copyWith(isSaving: true);
    try {
      await _repo.updateProfile(userId, displayName: displayName, bio: bio);
      if (displayName != null) {
        await Supabase.instance.client.auth.updateUser(
          UserAttributes(data: {
            'display_name': displayName,
            'full_name': displayName,
          }),
        );
      }
      state = state.copyWith(
        isSaving: false,
        bio: bio ?? state.bio,
      );
    } catch (e) {
      state = state.copyWith(isSaving: false, error: 'Profil güncellenemedi: $e');
    }
  }

  Future<void> uploadAvatar(File imageFile) async {
    final userId = _userId;
    if (userId == null) return;

    state = state.copyWith(isSaving: true);
    try {
      final ext = imageFile.path.split('.').last.toLowerCase();
      final storagePath = '$userId/avatar.$ext';

      await Supabase.instance.client.storage
          .from('avatars')
          .upload(storagePath, imageFile,
              fileOptions: const FileOptions(upsert: true));

      final url = Supabase.instance.client.storage
          .from('avatars')
          .getPublicUrl(storagePath);

      await _repo.updateProfile(userId, avatarUrl: url);
      state = state.copyWith(isSaving: false, avatarUrl: url);
    } catch (e) {
      state = state.copyWith(isSaving: false, error: 'Avatar yüklenemedi: $e');
    }
  }
}

// ── Provider ──────────────────────────────────────────

final profileProvider =
    NotifierProvider<ProfileNotifier, ProfileState>(ProfileNotifier.new);
