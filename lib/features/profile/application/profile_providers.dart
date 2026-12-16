import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'package:fileva/core/providers/app_providers.dart';
import 'package:fileva/data/local/app_database.dart';
import 'package:fileva/features/profile/data/profile_repository.dart';

final profileRepositoryProvider = Provider<ProfileRepository>((ref) {
  return ProfileRepository(
    ref.watch(appDatabaseProvider),
    ref.watch(settingsRepositoryProvider),
  );
});

/// Profil de l'atelier d'une utilisatrice, mis à jour en direct depuis SQLite.
final profileProvider = StreamProvider.family<Profile?, String>((ref, uid) {
  return ref.watch(profileRepositoryProvider).watch(uid);
});
