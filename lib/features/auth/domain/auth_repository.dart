/// Causes d'échec d'authentification (traduites en messages clairs dans l'UI).
enum AuthFailureType {
  invalidPhone,
  invalidCode,
  invalidEmail,
  weakPassword,
  wrongCredentials,
  accountExists,
  tooManyRequests,
  offline,
  unknown,
}

class AuthFailure implements Exception {
  const AuthFailure(this.type);

  final AuthFailureType type;

  @override
  String toString() => 'AuthFailure($type)';
}

/// Contrat d'authentification. L'implémentation Firebase viendra remplacer
/// l'implémentation simulée sans toucher aux écrans.
abstract class AuthRepository {
  Future<void> signInWithEmail(String email, String password);

  Future<void> signUpWithEmail({
    required String name,
    required String email,
    required String password,
  });

  /// Envoie le code par SMS et renvoie l'identifiant de vérification.
  Future<String> sendPhoneCode(String phoneE164);

  Future<void> confirmPhoneCode(
    String verificationId,
    String code, {
    String? displayName,
  });

  Future<void> signInWithGoogle();

  Future<void> sendPasswordReset(String email);
}
