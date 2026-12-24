import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:supabase_flutter/supabase_flutter.dart' as sb;

import '../../../../core/errors/app_exceptions.dart';
import '../../../../core/utils/logger.dart';
import '../../../../shared/models/user_model.dart';
import '../../domain/repositories/auth_repository.dart';
import '../datasources/auth_remote_datasource.dart';

// ── Provider ─────────────────────────────────────────
final authRepositoryProvider = Provider<AuthRepository>((ref) {
  return AuthRepositoryImpl(
    dataSource: ref.watch(authRemoteDataSourceProvider),
  );
});

// ── Implementation ───────────────────────────────────
class AuthRepositoryImpl implements AuthRepository {
  AuthRepositoryImpl({required AuthRemoteDataSource dataSource})
      : _dataSource = dataSource;

  final AuthRemoteDataSource _dataSource;

  // ── Getters ──────────────────────────────────────

  @override
  UserModel? get currentUser {
    final user = _dataSource.currentUser;
    if (user == null) return null;
    return _mapToUserModel(user);
  }

  @override
  Stream<UserModel?> get authStateChanges =>
      _dataSource.authStateChanges.map((state) {
        final user = state.session?.user;
        if (user == null) return null;
        return _mapToUserModel(user);
      });

  // ── Auth İşlemleri ───────────────────────────────

  @override
  Future<UserModel> signIn(String email, String password) async {
    try {
      AppLogger.logInfo('AuthRepository: signIn → $email');
      final user = await _dataSource.signInWithEmail(email, password);
      return _mapToUserModel(user);
    } on AppException {
      rethrow;
    } catch (e) {
      throw AuthException(message: 'Giriş başarısız: $e', code: 'unknown');
    }
  }

  @override
  Future<UserModel> signUp(
    String email,
    String password,
    String displayName,
  ) async {
    try {
      AppLogger.logInfo('AuthRepository: signUp → $email');
      final user = await _dataSource.signUpWithEmail(email, password, displayName);
      return _mapToUserModel(user);
    } on AppException {
      rethrow;
    } catch (e) {
      throw AuthException(message: 'Kayıt başarısız: $e', code: 'unknown');
    }
  }

  @override
  Future<void> signOut() async {
    try {
      AppLogger.logInfo('AuthRepository: signOut');
      await _dataSource.signOut();
    } on AppException {
      rethrow;
    } catch (e) {
      throw AuthException(message: 'Çıkış yapılamadı: $e', code: 'sign_out');
    }
  }

  @override
  Future<void> sendPasswordReset(String email) async {
    try {
      await _dataSource.sendPasswordReset(email);
    } on AppException {
      rethrow;
    } catch (e) {
      throw AuthException(
        message: 'Şifre sıfırlama başarısız: $e',
        code: 'reset_failed',
      );
    }
  }

  // ── Dönüşüm ──────────────────────────────────────

  UserModel _mapToUserModel(sb.User user) => UserModel(
        id: user.id,
        email: user.email ?? '',
        displayName:
            user.userMetadata?['display_name'] as String? ??
            user.userMetadata?['full_name'] as String? ??
            'Kullanıcı',
        photoUrl: user.userMetadata?['avatar_url'] as String?,
        createdAt: user.createdAt.isNotEmpty
            ? DateTime.tryParse(user.createdAt) ?? DateTime.now()
            : DateTime.now(),
      );
}
