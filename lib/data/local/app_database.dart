import 'dart:io';

import 'package:drift/drift.dart';
import 'package:drift/native.dart';
import 'package:path/path.dart' as p;
import 'package:path_provider/path_provider.dart';

import 'database_tables.dart';

part 'app_database.g.dart'; // généré par build_runner

@DriftDatabase(tables: filevaTables)
class AppDatabase extends _$AppDatabase {
  AppDatabase() : super(_open());

  /// Base en mémoire pour les tests.
  AppDatabase.forTesting(super.e);

  @override
  int get schemaVersion => 1;

  @override
  MigrationStrategy get migration => MigrationStrategy(
        onCreate: (m) => m.createAll(),
        // Les migrations futures viendront ici.
      );
}

LazyDatabase _open() => LazyDatabase(() async {
      final dir = await getApplicationDocumentsDirectory();
      return NativeDatabase.createInBackground(
        File(p.join(dir.path, 'fileva.sqlite')),
      );
    });
