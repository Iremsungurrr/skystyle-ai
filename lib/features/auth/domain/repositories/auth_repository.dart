import 'package:skystyle/shared/models/user_model.dart';

/// Kimlik doğrulama işlemleri için soyut sözleşme.
/// Tüm implementasyonlar bu arayüzü karşılamalıdır.
abstract interface class AuthRepository {
  // ── Okuma ────────────────────────────────────────

  /// Oturum açmış kullanıcıyı döndürür. Oturum yoksa `null`.
  UserModel? get currentUser;

  /// Auth durumu değişikliklerini yayar. Çıkışta `null` yayar.
  Stream<UserModel?> get authStateChanges;

  // ── Kimlik Doğrulama ─────────────────────────────

  /// [email] ve [password] ile giriş yapar.
  /// Başarısızlıkta [AuthException] fırlatır.
  Future<UserModel> signIn(String email, String password);

  /// [email], [password] ve [displayName] ile yeni hesap oluşturur.
  /// Başarısızlıkta [AuthException] fırlatır.
  Future<UserModel> signUp(String email, String password, String displayName);

  /// Oturumu kapatır.
  Future<void> signOut();

  // ── Şifre Yönetimi ───────────────────────────────

  /// [email] adresine şifre sıfırlama e-postası gönderir.
  Future<void> sendPasswordReset(String email);
}
