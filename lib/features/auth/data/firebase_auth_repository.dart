import 'dart:async';

import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/foundation.dart';
import 'package:google_sign_in/google_sign_in.dart';

import 'package:fileva/core/config/app_config.dart';
import 'package:fileva/features/auth/domain/auth_repository.dart';

/// Authentification réelle via Firebase : email + mot de passe, téléphone
/// (code SMS) et Google.
class FirebaseAuthRepository implements AuthRepository {
  FirebaseAuthRepository({FirebaseAuth? auth})
      : _auth = auth ?? FirebaseAuth.instance;

  final FirebaseAuth _auth;
  int? _resendToken;
  bool _googleReady = false;

  // ---------- traduction des erreurs ----------
  AuthFailureType _typeFor(String code) {
    switch (code) {
      case 'invalid-phone-number':
      case 'missing-phone-number':
        return AuthFailureType.invalidPhone;
      case 'invalid-verification-code':
      case 'invalid-verification-id':
      case 'session-expired':
      case 'code-expired':
        return AuthFailureType.invalidCode;
      case 'invalid-email':
      case 'missing-email':
        return AuthFailureType.invalidEmail;
      case 'weak-password':
        return AuthFailureType.weakPassword;
      case 'wrong-password':
      case 'invalid-credential':
      case 'invalid-login-credentials':
      case 'user-not-found':
      case 'user-disabled':
        return AuthFailureType.wrongCredentials;
      case 'email-already-in-use':
      case 'account-exists-with-different-credential':
      case 'credential-already-in-use':
        return AuthFailureType.accountExists;
      case 'too-many-requests':
      case 'quota-exceeded':
        return AuthFailureType.tooManyRequests;
      case 'network-request-failed':
        return AuthFailureType.offline;
      default:
        return AuthFailureType.unknown;
    }
  }

  Future<T> _guard<T>(Future<T> Function() body) async {
    try {
      return await body();
    } on AuthFailure {
      rethrow;
    } on FirebaseAuthException catch (e) {
      debugPrint('FirebaseAuthException(${e.code}): ${e.message}');
      throw AuthFailure(_typeFor(e.code));
    } on GoogleSignInException catch (e) {
      debugPrint('GoogleSignInException(${e.code}): ${e.description}');
      if (e.code == GoogleSignInExceptionCode.canceled) {
        throw const AuthFailure(AuthFailureType.cancelled);
      }
      throw const AuthFailure(AuthFailureType.unknown);
    } on TimeoutException {
      throw const AuthFailure(AuthFailureType.offline);
    } catch (e) {
      debugPrint('Auth error: $e');
      throw const AuthFailure(AuthFailureType.unknown);
    }
  }

  // ---------- email ----------
  @override
  Future<void> signInWithEmail(String email, String password) => _guard(() async {
        await _auth.signInWithEmailAndPassword(email: email, password: password);
      });

  @override
  Future<void> signUpWithEmail({
    required String name,
    required String email,
    required String password,
  }) =>
      _guard(() async {
        final cred = await _auth.createUserWithEmailAndPassword(
          email: email,
          password: password,
        );
        await cred.user?.updateDisplayName(name);
      });

  @override
  Future<void> sendPasswordReset(String email) => _guard(() async {
        await _auth.sendPasswordResetEmail(email: email);
      });

  // ---------- téléphone ----------
  @override
  Future<String> sendPhoneCode(String phoneE164) => _guard(() async {
        final completer = Completer<String>();
        await _auth.verifyPhoneNumber(
          phoneNumber: phoneE164,
          timeout: const Duration(seconds: 60),
          forceResendingToken: _resendToken,
          // Android peut valider seul (code SMS détecté) : la connexion se fait
          // alors sans saisie ; l'écran est prévenu par authStateChanges().
          verificationCompleted: (credential) async {
            try {
              await _auth.signInWithCredential(credential);
            } catch (e) {
              debugPrint('Connexion automatique impossible : $e');
            }
          },
          verificationFailed: (e) {
            debugPrint('verificationFailed(${e.code}): ${e.message}');
            if (!completer.isCompleted) {
              completer.completeError(AuthFailure(_typeFor(e.code)));
            }
          },
          codeSent: (verificationId, resendToken) {
            _resendToken = resendToken;
            if (!completer.isCompleted) completer.complete(verificationId);
          },
          codeAutoRetrievalTimeout: (_) {},
        );
        return completer.future.timeout(const Duration(seconds: 75));
      });

  @override
  Future<void> confirmPhoneCode(
    String verificationId,
    String code, {
    String? displayName,
  }) =>
      _guard(() async {
        final credential = PhoneAuthProvider.credential(
          verificationId: verificationId,
          smsCode: code,
        );
        final result = await _auth.signInWithCredential(credential);
        final user = result.user;
        if (displayName != null &&
            displayName.isNotEmpty &&
            (user?.displayName ?? '').isEmpty) {
          await user?.updateDisplayName(displayName);
        }
      });

  // ---------- Google ----------
  @override
  Future<void> signInWithGoogle() => _guard(() async {
        if (kGoogleServerClientId.startsWith('COLLEZ')) {
          debugPrint(
            'Renseignez kGoogleServerClientId dans lib/core/config/app_config.dart',
          );
          throw const AuthFailure(AuthFailureType.unknown);
        }
        final google = GoogleSignIn.instance;
        if (!_googleReady) {
          await google.initialize(serverClientId: kGoogleServerClientId);
          _googleReady = true;
        }
        final account = await google.authenticate();
        final idToken = account.authentication.idToken;
        if (idToken == null) {
          throw const AuthFailure(AuthFailureType.unknown);
        }
        await _auth.signInWithCredential(
          GoogleAuthProvider.credential(idToken: idToken),
        );
      });

  // ---------- session ----------
  @override
  AuthUser? get currentUser {
    final u = _auth.currentUser;
    if (u == null) return null;
    return AuthUser(
      uid: u.uid,
      displayName: u.displayName,
      email: u.email,
      phone: u.phoneNumber,
    );
  }

  @override
  Future<void> signOut() => _guard(() async {
        await _auth.signOut();
        if (_googleReady) {
          try {
            await GoogleSignIn.instance.signOut();
          } catch (_) {
            // Sans importance : la session Firebase est déjà fermée.
          }
        }
      });

  // ---------- état ----------
  @override
  Stream<bool> authStateChanges() =>
      _auth.authStateChanges().skip(1).map((user) => user != null);
}
