import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'package:fileva/core/providers/app_providers.dart';
import 'package:fileva/core/theme/app_theme.dart';
import 'package:fileva/features/onboarding/presentation/intro_screen.dart';
import 'package:fileva/l10n/app_localizations.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  // Portrait uniquement pour tout le début de parcours.
  await SystemChrome.setPreferredOrientations([DeviceOrientation.portraitUp]);
  runApp(const ProviderScope(child: FilevaApp()));
}

class FilevaApp extends ConsumerWidget {
  const FilevaApp({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final locale = ref.watch(localeProvider);
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'FILÉVA',
      theme: AppTheme.light(),
      darkTheme: AppTheme.dark(),
      themeMode: ThemeMode.system,
      locale: locale,
      localizationsDelegates: AppLocalizations.localizationsDelegates,
      supportedLocales: AppLocalizations.supportedLocales,
      // Intro (logo + slogan) → langue (1er lancement) → authentification → accueil.
      home: const IntroScreen(),
    );
  }
}
