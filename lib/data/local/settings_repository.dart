import 'app_database.dart';

/// Clés des préférences locales (table `settings`).
class SettingsKeys {
  const SettingsKeys._();

  /// 'true' quand l'utilisatrice a terminé les 3 pages d'accueil.
  static const onboardingDone = 'onboarding_done';

  /// Identifiant unique de cet appareil (généré une fois).
  static const deviceId = 'device_id';
}

/// Lecture / écriture des préférences locales dans SQLite.
class SettingsRepository {
  SettingsRepository(this._db);

  final AppDatabase _db;

  Future<String?> getString(String key) async {
    final row = await (_db.select(_db.settings)
          ..where((t) => t.key.equals(key)))
        .getSingleOrNull();
    return row?.value;
  }

  Future<void> setString(String key, String value) {
    return _db.into(_db.settings).insertOnConflictUpdate(
          SettingsCompanion.insert(key: key, value: value),
        );
  }
}
