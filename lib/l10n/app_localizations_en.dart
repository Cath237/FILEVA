// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for English (`en`).
class AppLocalizationsEn extends AppLocalizations {
  AppLocalizationsEn([String locale = 'en']) : super(locale);

  @override
  String get appSlogan => 'The thread of your ideas, the art of your craft.';

  @override
  String get sloganLine1 => 'The thread of your ideas,';

  @override
  String get sloganLine2 => 'the art of your craft.';

  @override
  String get continueButton => 'Continue';

  @override
  String get languageChangeLaterNote =>
      'You can change the language later in the app Settings.';

  @override
  String get authPlaceholderTitle => 'Authentication';

  @override
  String get authPlaceholderBody =>
      'This screen will be built in the next step.';
}
