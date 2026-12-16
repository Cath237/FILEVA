import 'package:connectivity_plus/connectivity_plus.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'package:fileva/core/config/dev_flags.dart';
import 'package:fileva/features/auth/data/fake_auth_repository.dart';
import 'package:fileva/features/auth/data/firebase_auth_repository.dart';
import 'package:fileva/features/auth/domain/auth_repository.dart';

/// Authentification réelle (Firebase), ou simulée si kUseFakeAuth = true.
final authRepositoryProvider = Provider<AuthRepository>(
  (ref) => kUseFakeAuth ? const FakeAuthRepository() : FirebaseAuthRepository(),
);

/// true quand l'appareil a un réseau (Wi-Fi ou données mobiles).
final isOnlineProvider = StreamProvider<bool>((ref) async* {
  final connectivity = Connectivity();
  bool online(List<ConnectivityResult> r) =>
      r.any((e) => e != ConnectivityResult.none);
  yield online(await connectivity.checkConnectivity());
  yield* connectivity.onConnectivityChanged.map(online);
});
