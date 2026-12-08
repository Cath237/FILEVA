import 'dart:ui';

import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'package:fileva/data/local/app_database.dart';
import 'package:fileva/data/local/settings_repository.dart';

/// Base SQLite unique pour toute l'application.
final appDatabaseProvider = Provider<AppDatabase>((ref) {
  final db = AppDatabase();
  ref.onDispose(db.close);
  return db;
});

final settingsRepositoryProvider = Provider<SettingsRepository>((ref) {
  return SettingsRepository(ref.watch(appDatabaseProvider));
});

/// Langue du téléphone : français ou anglais, français par défaut.
Locale deviceDefaultLocale() {
  final code = PlatformDispatcher.instance.locale.languageCode;
  return Locale(code == 'en' ? 'en' : 'fr');
}

/// Langue affichée. `preview` change l'affichage immédiatement ;
/// l'enregistrement se fait au bouton « Continuer ».
class LocaleNotifier extends Notifier<Locale> {
  @override
  Locale build() => deviceDefaultLocale();

  void preview(Locale locale) => state = locale;
}

final localeProvider =
    NotifierProvider<LocaleNotifier, Locale>(LocaleNotifier.new);
