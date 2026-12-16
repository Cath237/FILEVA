import 'package:firebase_auth/firebase_auth.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'package:fileva/core/config/dev_flags.dart';
import 'package:fileva/core/theme/app_theme.dart';
import 'package:fileva/features/onboarding/presentation/launch_screen.dart';
import 'package:fileva/firebase_options.dart';
import 'package:fileva/l10n/app_localizations.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  // Portrait uniquement pour tout le début de parcours.
  await SystemChrome.setPreferredOrientations([DeviceOrientation.portraitUp]);
  if (!kUseFakeAuth) {
    await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);
    // SMS et emails de Firebase : anglais si l'appareil est en anglais, français sinon.
    final deviceLanguage =
        WidgetsBinding.instance.platformDispatcher.locale.languageCode;
    await FirebaseAuth.instance
        .setLanguageCode(deviceLanguage == 'en' ? 'en' : 'fr');
  }
  runApp(const ProviderScope(child: FilevaApp()));
}

class FilevaApp extends StatelessWidget {
  const FilevaApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'FILÉVA',
      theme: AppTheme.light(),
      darkTheme: AppTheme.dark(),
      themeMode: ThemeMode.system,
      localizationsDelegates: AppLocalizations.localizationsDelegates,
      supportedLocales: AppLocalizations.supportedLocales,
      // Langue de l'appareil : anglais si l'appareil est en anglais,
      // français pour toute autre langue.
      localeResolutionCallback: (device, supported) =>
      device?.languageCode == 'en' ? const Locale('en') : const Locale('fr'),
      home: const LaunchScreen(),
    );
  }
}