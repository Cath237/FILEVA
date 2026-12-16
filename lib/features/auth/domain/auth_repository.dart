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

  /// L'utilisatrice a fermé la fenêtre Google : ce n'est pas une erreur.
  cancelled,
  unknown,
}

class AuthFailure implements Exception {
  const AuthFailure(this.type);

  final AuthFailureType type;

  @override
  String toString() => 'AuthFailure($type)';
}

/// Utilisatrice connectée.
class AuthUser {
  const AuthUser({required this.uid, this.displayName, this.email, this.phone});

  final String uid;
  final String? displayName;
  final String? email;
  final String? phone;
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

  /// Utilisatrice actuellement connectée (null si personne).
  AuthUser? get currentUser;

  Future<void> signOut();

  /// Émet `true` quand une connexion aboutit après l'abonnement (ex. code SMS
  /// détecté automatiquement par Android), `false` à la déconnexion.
  Stream<bool> authStateChanges();
}
