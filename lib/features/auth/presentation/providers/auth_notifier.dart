import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/errors/app_exceptions.dart';
import '../../data/repositories/auth_repository_impl.dart';

// ── State ─────────────────────────────────────────────
class AuthState {
  const AuthState({this.isLoading = false, this.error});

  final bool isLoading;
  final String? error;

  AuthState copyWith({bool? isLoading, String? error}) => AuthState(
        isLoading: isLoading ?? this.isLoading,
        error: error,
      );
}

// ── Notifier ──────────────────────────────────────────
class AuthNotifier extends Notifier<AuthState> {
  @override
  AuthState build() => const AuthState();

  /// Giriş yapar. Başarısızlıkta hata mesajı döndürür, başarıda null.
  Future<String?> signIn({
    required String email,
    required String password,
  }) async {
    state = state.copyWith(isLoading: true);
    try {
      await ref.read(authRepositoryProvider).signIn(email, password);
      state = const AuthState();
      return null;
    } on AuthException catch (e) {
      state = const AuthState();
      return e.message;
    } catch (e) {
      state = const AuthState();
      return 'Beklenmeyen hata: $e';
    }
  }

  /// Kayıt olur. Başarısızlıkta hata mesajı döndürür, başarıda null.
  Future<String?> signUp({
    required String email,
    required String password,
    required String displayName,
  }) async {
    state = state.copyWith(isLoading: true);
    try {
      await ref.read(authRepositoryProvider).signUp(email, password, displayName);
      state = const AuthState();
      return null;
    } on AuthException catch (e) {
      state = const AuthState();
      return e.message;
    } catch (e) {
      state = const AuthState();
      return 'Beklenmeyen hata: $e';
    }
  }

  /// Oturumu kapatır.
  Future<void> signOut() async {
    await ref.read(authRepositoryProvider).signOut();
  }
}

final authNotifierProvider =
    NotifierProvider<AuthNotifier, AuthState>(() => AuthNotifier());
