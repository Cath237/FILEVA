import 'dart:convert';
import 'dart:math';

import 'package:drift/drift.dart' show Value;

import 'package:fileva/data/local/app_database.dart';
import 'package:fileva/data/local/settings_repository.dart';

/// Profil de l'atelier, enregistré dans SQLite (source de travail locale).
/// Chaque enregistrement ajoute aussi une entrée à la file d'envoi (`sync_queue`)
/// dans la même transaction : le moteur de synchro l'enverra à Firestore.
class ProfileRepository {
  ProfileRepository(this._db, this._settings);

  final AppDatabase _db;
  final SettingsRepository _settings;

  Future<Profile?> find(String uid) {
    return (_db.select(_db.profiles)..where((t) => t.id.equals(uid)))
        .getSingleOrNull();
  }

  Stream<Profile?> watch(String uid) {
    return (_db.select(_db.profiles)..where((t) => t.id.equals(uid)))
        .watchSingleOrNull();
  }

  Future<String> _deviceId() async {
    final existing = await _settings.getString(SettingsKeys.deviceId);
    if (existing != null) return existing;
    final rnd = Random.secure();
    final id = List.generate(16, (_) => rnd.nextInt(256))
        .map((b) => b.toRadixString(16).padLeft(2, '0'))
        .join();
    await _settings.setString(SettingsKeys.deviceId, id);
    return id;
  }

  Future<void> save({
    required String uid,
    required String ownerName,
    required String workshopName,
    String? phone,
    String? address,
    String? logoLocalPath,
  }) async {
    final now = DateTime.now().toUtc();
    final deviceId = await _deviceId();
    final existing = await find(uid);

    await _db.transaction(() async {
      if (existing == null) {
        await _db.into(_db.profiles).insert(
              ProfilesCompanion.insert(
                id: uid,
                workshopId: uid,
                createdAt: now,
                localUpdatedAt: now,
                deviceId: deviceId,
                ownerName: ownerName,
                workshopName: Value(workshopName),
                phone: Value(phone),
                address: Value(address),
                logoLocalPath: Value(logoLocalPath),
              ),
            );
      } else {
        await (_db.update(_db.profiles)..where((t) => t.id.equals(uid))).write(
          ProfilesCompanion(
            ownerName: Value(ownerName),
            workshopName: Value(workshopName),
            phone: Value(phone),
            address: Value(address),
            logoLocalPath: Value(logoLocalPath),
            localUpdatedAt: Value(now),
            deviceId: Value(deviceId),
            version: Value(existing.version + 1),
            syncStatus: Value(
              existing.syncStatus == 'pendingCreate' ? 'pendingCreate' : 'pendingUpdate',
            ),
          ),
        );
      }

      await _db.into(_db.syncQueue).insert(
            SyncQueueCompanion.insert(
              entityType: 'profile',
              entityId: uid,
              operation: existing == null ? 'create' : 'update',
              payload: jsonEncode({
                'ownerName': ownerName,
                'workshopName': workshopName,
                'phone': phone,
                'address': address,
              }),
              createdAt: now,
            ),
          );
    });
  }
}
