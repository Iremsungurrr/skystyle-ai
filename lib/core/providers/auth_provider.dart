import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../features/auth/data/repositories/auth_repository_impl.dart';
import '../../shared/models/user_model.dart';

/// Mevcut oturumu anlık izleyen stream provider.
final currentUserProvider = StreamProvider<UserModel?>((ref) {
  final repository = ref.watch(authRepositoryProvider);
  return repository.authStateChanges;
});

/// Anlık oturum açmış kullanıcıyı döndürür (senkron).
final currentUserSyncProvider = Provider<UserModel?>((ref) {
  final repository = ref.watch(authRepositoryProvider);
  return repository.currentUser;
});
