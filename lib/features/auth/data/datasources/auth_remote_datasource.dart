import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:supabase_flutter/supabase_flutter.dart' as sb;

import '../../../../core/errors/app_exceptions.dart';
import '../../../../core/utils/logger.dart';

/// Supabase Auth ile doğrudan iletişim kuran veri kaynağı.
abstract interface class AuthRemoteDataSource {
  sb.User? get currentUser;
  Stream<sb.AuthState> get authStateChanges;

  Future<sb.User> signInWithEmail(String email, String password);
  Future<sb.User> signUpWithEmail(String email, String password, String displayName);
  Future<void> signOut();
  Future<void> sendPasswordReset(String email);
}

// ── Provider ─────────────────────────────────────────
final authRemoteDataSourceProvider = Provider<AuthRemoteDataSource>((ref) {
  return AuthRemoteDataSourceImpl(sb.Supabase.instance.client);
});

// ── Implementation ───────────────────────────────────
class AuthRemoteDataSourceImpl implements AuthRemoteDataSource {
  AuthRemoteDataSourceImpl(this._supabase);

  final sb.SupabaseClient _supabase;

  @override
  sb.User? get currentUser => _supabase.auth.currentUser;

  @override
  Stream<sb.AuthState> get authStateChanges => _supabase.auth.onAuthStateChange;

  @override
  Future<sb.User> signInWithEmail(String email, String password) async {
    try {
      AppLogger.logInfo('AuthDataSource: signIn → $email');
      final response = await _supabase.auth.signInWithPassword(
        email: email,
        password: password,
      );
      final user = response.user;
      if (user == null) {
        throw const AuthException(
          message: 'Kullanıcı bulunamadı.',
          code: 'user_null',
        );
      }
      return user;
    } on AuthException {
      rethrow;
    } catch (e) {
      AppLogger.logError('AuthDataSource: signIn hatası', error: e);
      throw AuthException(
        message: _mapError(e.toString()),
        code: 'unknown',
      );
    }
  }

  @override
  Future<sb.User> signUpWithEmail(
    String email,
    String password,
    String displayName,
  ) async {
    try {
      AppLogger.logInfo('AuthDataSource: signUp → $email');
      final response = await _supabase.auth.signUp(
        email: email,
        password: password,
        data: {'display_name': displayName, 'full_name': displayName},
      );
      final user = response.user;
      if (user == null) {
        throw const AuthException(
          message: 'Kullanıcı oluşturulamadı.',
          code: 'user_null',
        );
      }
      await _supabase.from('profiles').upsert({
        'id': user.id,
        'display_name': displayName,
        'email': email,
        'created_at': DateTime.now().toIso8601String(),
      });
      return user;
    } on AuthException {
      rethrow;
    } catch (e) {
      AppLogger.logError('AuthDataSource: signUp hatası → ${e.runtimeType}: $e', error: e);
      throw AuthException(
        message: _mapError(e.toString()),
        code: 'unknown',
      );
    }
  }

  @override
  Future<void> signOut() async {
    try {
      await _supabase.auth.signOut();
    } catch (e) {
      throw const AuthException(
        message: 'Çıkış yapılamadı.',
        code: 'sign_out',
      );
    }
  }

  @override
  Future<void> sendPasswordReset(String email) async {
    try {
      await _supabase.auth.resetPasswordForEmail(email);
    } catch (e) {
      throw const AuthException(
        message: 'Şifre sıfırlama e-postası gönderilemedi.',
        code: 'reset_failed',
      );
    }
  }

  String _mapError(String message) {
    if (message.contains('Invalid login credentials')) {
      return 'E-posta veya şifre hatalı.';
    }
    if (message.contains('Email not confirmed')) {
      return 'E-posta adresinizi doğrulayın.';
    }
    if (message.contains('User already registered')) {
      return 'Bu e-posta zaten kayıtlı.';
    }
    if (message.contains('Password should be')) {
      return 'Şifre en az 6 karakter olmalıdır.';
    }
    return 'Bir hata oluştu. Lütfen tekrar deneyin.';
  }
}
