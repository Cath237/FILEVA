// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for French (`fr`).
class AppLocalizationsFr extends AppLocalizations {
  AppLocalizationsFr([String locale = 'fr']) : super(locale);

  @override
  String get appSlogan => 'Le fil de vos idées, l’art de votre métier.';

  @override
  String get sloganLine1 => 'Le fil de vos idées,';

  @override
  String get sloganLine2 => 'l’art de votre métier.';

  @override
  String get continueButton => 'Continuer';

  @override
  String get languageChangeLaterNote =>
      'Vous pourrez changer la langue plus tard dans les Paramètres de l’application.';

  @override
  String get authPlaceholderTitle => 'Authentification';

  @override
  String get authPlaceholderBody =>
      'Cet écran sera construit à l’étape suivante.';
}
