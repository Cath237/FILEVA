import 'package:fileva/features/auth/domain/auth_repository.dart';

/// Authentification SIMULÉE, pour tester les écrans avant de brancher Firebase.
///
/// Pour essayer les cas d'erreur :
///  • code SMS valide : 123456 (tout autre code = « code incorrect »)
///  • email commençant par « erreur » : identifiants incorrects
///  • email commençant par « existe » : compte déjà existant
class FakeAuthRepository implements AuthRepository {
  const FakeAuthRepository();

  Future<void> _wait() =>
      Future<void>.delayed(const Duration(milliseconds: 900));

  @override
  Future<void> signInWithEmail(String email, String password) async {
    await _wait();
    if (email.toLowerCase().startsWith('erreur')) {
      throw const AuthFailure(AuthFailureType.wrongCredentials);
    }
  }

  @override
  Future<void> signUpWithEmail({
    required String name,
    required String email,
    required String password,
  }) async {
    await _wait();
    if (email.toLowerCase().startsWith('existe')) {
      throw const AuthFailure(AuthFailureType.accountExists);
    }
  }

  @override
  Future<String> sendPhoneCode(String phoneE164) async {
    await _wait();
    return 'fake-verification-id';
  }

  @override
  Future<void> confirmPhoneCode(
    String verificationId,
    String code, {
    String? displayName,
  }) async {
    await _wait();
    if (code != '123456') {
      throw const AuthFailure(AuthFailureType.invalidCode);
    }
  }

  @override
  Future<void> signInWithGoogle() => _wait();

  @override
  Future<void> sendPasswordReset(String email) => _wait();

  @override
  AuthUser? get currentUser =>
      const AuthUser(uid: 'fake-uid', displayName: 'Utilisatrice test');

  @override
  Future<void> signOut() async {}

  @override
  Stream<bool> authStateChanges() => const Stream<bool>.empty();
}
