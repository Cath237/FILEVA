import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:intl/intl.dart' as intl;

import 'app_localizations_en.dart';
import 'app_localizations_fr.dart';

// ignore_for_file: type=lint

/// Callers can lookup localized strings with an instance of AppLocalizations
/// returned by `AppLocalizations.of(context)`.
///
/// Applications need to include `AppLocalizations.delegate()` in their app's
/// `localizationDelegates` list, and the locales they support in the app's
/// `supportedLocales` list. For example:
///
/// ```dart
/// import 'l10n/app_localizations.dart';
///
/// return MaterialApp(
///   localizationsDelegates: AppLocalizations.localizationsDelegates,
///   supportedLocales: AppLocalizations.supportedLocales,
///   home: MyApplicationHome(),
/// );
/// ```
///
/// ## Update pubspec.yaml
///
/// Please make sure to update your pubspec.yaml to include the following
/// packages:
///
/// ```yaml
/// dependencies:
///   # Internationalization support.
///   flutter_localizations:
///     sdk: flutter
///   intl: any # Use the pinned version from flutter_localizations
///
///   # Rest of dependencies
/// ```
///
/// ## iOS Applications
///
/// iOS applications define key application metadata, including supported
/// locales, in an Info.plist file that is built into the application bundle.
/// To configure the locales supported by your app, you’ll need to edit this
/// file.
///
/// First, open your project’s ios/Runner.xcworkspace Xcode workspace file.
/// Then, in the Project Navigator, open the Info.plist file under the Runner
/// project’s Runner folder.
///
/// Next, select the Information Property List item, select Add Item from the
/// Editor menu, then select Localizations from the pop-up menu.
///
/// Select and expand the newly-created Localizations item then, for each
/// locale your application supports, add a new item and select the locale
/// you wish to add from the pop-up menu in the Value field. This list should
/// be consistent with the languages listed in the AppLocalizations.supportedLocales
/// property.
abstract class AppLocalizations {
  AppLocalizations(String locale)
    : localeName = intl.Intl.canonicalizedLocale(locale.toString());

  final String localeName;

  static AppLocalizations of(BuildContext context) {
    return Localizations.of<AppLocalizations>(context, AppLocalizations)!;
  }

  static const LocalizationsDelegate<AppLocalizations> delegate =
      _AppLocalizationsDelegate();

  /// A list of this localizations delegate along with the default localizations
  /// delegates.
  ///
  /// Returns a list of localizations delegates containing this delegate along with
  /// GlobalMaterialLocalizations.delegate, GlobalCupertinoLocalizations.delegate,
  /// and GlobalWidgetsLocalizations.delegate.
  ///
  /// Additional delegates can be added by appending to this list in
  /// MaterialApp. This list does not have to be used at all if a custom list
  /// of delegates is preferred or required.
  static const List<LocalizationsDelegate<dynamic>> localizationsDelegates =
      <LocalizationsDelegate<dynamic>>[
        delegate,
        GlobalMaterialLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
      ];

  /// A list of this localizations delegate's supported locales.
  static const List<Locale> supportedLocales = <Locale>[
    Locale('en'),
    Locale('fr'),
  ];

  /// No description provided for @appSlogan.
  ///
  /// In fr, this message translates to:
  /// **'Le fil de vos idées, l’art de votre métier.'**
  String get appSlogan;

  /// No description provided for @sloganLine1.
  ///
  /// In fr, this message translates to:
  /// **'Le fil de vos idées,'**
  String get sloganLine1;

  /// No description provided for @sloganLine2.
  ///
  /// In fr, this message translates to:
  /// **'l’art de votre métier.'**
  String get sloganLine2;

  /// No description provided for @onbNext.
  ///
  /// In fr, this message translates to:
  /// **'Suivant'**
  String get onbNext;

  /// No description provided for @onbStart.
  ///
  /// In fr, this message translates to:
  /// **'Commencer'**
  String get onbStart;

  /// No description provided for @onbWelcomeTitle.
  ///
  /// In fr, this message translates to:
  /// **'Bienvenue sur FILÉVA'**
  String get onbWelcomeTitle;

  /// No description provided for @onbWelcomeBody.
  ///
  /// In fr, this message translates to:
  /// **'Votre allié intelligent pour gérer votre atelier de couture en toute simplicité.'**
  String get onbWelcomeBody;

  /// No description provided for @onbMeasureTitle.
  ///
  /// In fr, this message translates to:
  /// **'Prenez vos mesures à votre façon'**
  String get onbMeasureTitle;

  /// No description provided for @onbMeasureBody.
  ///
  /// In fr, this message translates to:
  /// **'Créez vos propres fiches de mesures avec vos termes, abréviations et symboles.'**
  String get onbMeasureBody;

  /// No description provided for @onbMeasureCardTitle.
  ///
  /// In fr, this message translates to:
  /// **'Robe Femme'**
  String get onbMeasureCardTitle;

  /// No description provided for @onbMeasureRow1.
  ///
  /// In fr, this message translates to:
  /// **'Carrure dos (CD)'**
  String get onbMeasureRow1;

  /// No description provided for @onbMeasureRow2.
  ///
  /// In fr, this message translates to:
  /// **'Tour poitrine (TP)'**
  String get onbMeasureRow2;

  /// No description provided for @onbMeasureRow3.
  ///
  /// In fr, this message translates to:
  /// **'Tour taille (TT)'**
  String get onbMeasureRow3;

  /// No description provided for @onbMeasureRow4.
  ///
  /// In fr, this message translates to:
  /// **'Tour hanches (TH)'**
  String get onbMeasureRow4;

  /// No description provided for @onbMeasureRow5.
  ///
  /// In fr, this message translates to:
  /// **'Longueur robe (LR)'**
  String get onbMeasureRow5;

  /// No description provided for @onbFeature1.
  ///
  /// In fr, this message translates to:
  /// **'Personnalisez vos modèles'**
  String get onbFeature1;

  /// No description provided for @onbFeature2.
  ///
  /// In fr, this message translates to:
  /// **'Femme, Homme et Enfant'**
  String get onbFeature2;

  /// No description provided for @onbFeature3.
  ///
  /// In fr, this message translates to:
  /// **'Gagnez en précision'**
  String get onbFeature3;

  /// No description provided for @onbPlanTitle.
  ///
  /// In fr, this message translates to:
  /// **'Organisez votre atelier efficacement'**
  String get onbPlanTitle;

  /// No description provided for @onbPlanBody.
  ///
  /// In fr, this message translates to:
  /// **'Planifiez vos commandes, recevez des rappels et suivez vos paiements.'**
  String get onbPlanBody;

  /// No description provided for @calendarMonthYear.
  ///
  /// In fr, this message translates to:
  /// **'Décembre 2026'**
  String get calendarMonthYear;

  /// No description provided for @calendarWeekdays.
  ///
  /// In fr, this message translates to:
  /// **'Lun,Mar,Mer,Jeu,Ven,Sam,Dim'**
  String get calendarWeekdays;

  /// No description provided for @onbFittingTitle.
  ///
  /// In fr, this message translates to:
  /// **'Rappel d’essayage'**
  String get onbFittingTitle;

  /// No description provided for @onbFittingSubtitle.
  ///
  /// In fr, this message translates to:
  /// **'Mme Assatou – Robe longue'**
  String get onbFittingSubtitle;

  /// No description provided for @onbToday.
  ///
  /// In fr, this message translates to:
  /// **'Aujourd’hui'**
  String get onbToday;

  /// No description provided for @onbDeliveryTitle.
  ///
  /// In fr, this message translates to:
  /// **'Livraison prévue'**
  String get onbDeliveryTitle;

  /// No description provided for @onbDeliverySubtitle.
  ///
  /// In fr, this message translates to:
  /// **'M. Pierre – Boubou'**
  String get onbDeliverySubtitle;

  /// No description provided for @onbDeliveryDate.
  ///
  /// In fr, this message translates to:
  /// **'12/12/2026'**
  String get onbDeliveryDate;

  /// No description provided for @onbStat1.
  ///
  /// In fr, this message translates to:
  /// **'Suivez vos revenus'**
  String get onbStat1;

  /// No description provided for @onbStat2.
  ///
  /// In fr, this message translates to:
  /// **'Fidélisez vos clients'**
  String get onbStat2;

  /// No description provided for @onbStat3.
  ///
  /// In fr, this message translates to:
  /// **'Boostez votre activité'**
  String get onbStat3;

  /// No description provided for @authPlaceholderTitle.
  ///
  /// In fr, this message translates to:
  /// **'Authentification'**
  String get authPlaceholderTitle;

  /// No description provided for @authPlaceholderBody.
  ///
  /// In fr, this message translates to:
  /// **'Cet écran sera construit à l’étape suivante.'**
  String get authPlaceholderBody;
}

class _AppLocalizationsDelegate
    extends LocalizationsDelegate<AppLocalizations> {
  const _AppLocalizationsDelegate();

  @override
  Future<AppLocalizations> load(Locale locale) {
    return SynchronousFuture<AppLocalizations>(lookupAppLocalizations(locale));
  }

  @override
  bool isSupported(Locale locale) =>
      <String>['en', 'fr'].contains(locale.languageCode);

  @override
  bool shouldReload(_AppLocalizationsDelegate old) => false;
}

AppLocalizations lookupAppLocalizations(Locale locale) {
  // Lookup logic when only language code is specified.
  switch (locale.languageCode) {
    case 'en':
      return AppLocalizationsEn();
    case 'fr':
      return AppLocalizationsFr();
  }

  throw FlutterError(
    'AppLocalizations.delegate failed to load unsupported locale "$locale". This is likely '
    'an issue with the localizations generation tool. Please file an issue '
    'on GitHub with a reproducible sample app and the gen-l10n configuration '
    'that was used.',
  );
}
