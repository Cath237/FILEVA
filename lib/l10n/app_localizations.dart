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

  /// No description provided for @authTabSignIn.
  ///
  /// In fr, this message translates to:
  /// **'Connexion'**
  String get authTabSignIn;

  /// No description provided for @authTabSignUp.
  ///
  /// In fr, this message translates to:
  /// **'Créer un compte'**
  String get authTabSignUp;

  /// No description provided for @authWelcomeBack.
  ///
  /// In fr, this message translates to:
  /// **'Bon retour parmi nous !'**
  String get authWelcomeBack;

  /// No description provided for @authWelcomeWorkshop.
  ///
  /// In fr, this message translates to:
  /// **'Bienvenue dans votre atelier'**
  String get authWelcomeWorkshop;

  /// No description provided for @authMethodPhone.
  ///
  /// In fr, this message translates to:
  /// **'Téléphone'**
  String get authMethodPhone;

  /// No description provided for @authMethodEmail.
  ///
  /// In fr, this message translates to:
  /// **'Email'**
  String get authMethodEmail;

  /// No description provided for @authPhoneLabel.
  ///
  /// In fr, this message translates to:
  /// **'Numéro de téléphone'**
  String get authPhoneLabel;

  /// No description provided for @authGetCode.
  ///
  /// In fr, this message translates to:
  /// **'Recevoir le code'**
  String get authGetCode;

  /// No description provided for @authEmailLabel.
  ///
  /// In fr, this message translates to:
  /// **'Adresse email'**
  String get authEmailLabel;

  /// No description provided for @authPasswordLabel.
  ///
  /// In fr, this message translates to:
  /// **'Mot de passe'**
  String get authPasswordLabel;

  /// No description provided for @authForgotPassword.
  ///
  /// In fr, this message translates to:
  /// **'Mot de passe oublié ?'**
  String get authForgotPassword;

  /// No description provided for @authSignInButton.
  ///
  /// In fr, this message translates to:
  /// **'Se connecter'**
  String get authSignInButton;

  /// No description provided for @authOr.
  ///
  /// In fr, this message translates to:
  /// **'ou'**
  String get authOr;

  /// No description provided for @authGoogle.
  ///
  /// In fr, this message translates to:
  /// **'Continuer avec Google'**
  String get authGoogle;

  /// No description provided for @authNoAccount.
  ///
  /// In fr, this message translates to:
  /// **'Pas encore de compte ?'**
  String get authNoAccount;

  /// No description provided for @authHaveAccount.
  ///
  /// In fr, this message translates to:
  /// **'Déjà un compte ?'**
  String get authHaveAccount;

  /// No description provided for @authFullNameLabel.
  ///
  /// In fr, this message translates to:
  /// **'Nom complet'**
  String get authFullNameLabel;

  /// No description provided for @authTermsPrefix.
  ///
  /// In fr, this message translates to:
  /// **'J’accepte les '**
  String get authTermsPrefix;

  /// No description provided for @authTermsLink1.
  ///
  /// In fr, this message translates to:
  /// **'conditions d’utilisation'**
  String get authTermsLink1;

  /// No description provided for @authTermsAnd.
  ///
  /// In fr, this message translates to:
  /// **' et la '**
  String get authTermsAnd;

  /// No description provided for @authTermsLink2.
  ///
  /// In fr, this message translates to:
  /// **'politique de confidentialité'**
  String get authTermsLink2;

  /// No description provided for @authCreateButton.
  ///
  /// In fr, this message translates to:
  /// **'Créer mon compte'**
  String get authCreateButton;

  /// No description provided for @authStrengthWeak.
  ///
  /// In fr, this message translates to:
  /// **'Faible'**
  String get authStrengthWeak;

  /// No description provided for @authStrengthMedium.
  ///
  /// In fr, this message translates to:
  /// **'Moyen'**
  String get authStrengthMedium;

  /// No description provided for @authStrengthStrong.
  ///
  /// In fr, this message translates to:
  /// **'Solide'**
  String get authStrengthStrong;

  /// No description provided for @authOfflineBanner.
  ///
  /// In fr, this message translates to:
  /// **'Vous êtes hors ligne. Une connexion internet est nécessaire pour vous connecter la première fois.'**
  String get authOfflineBanner;

  /// No description provided for @authHintName.
  ///
  /// In fr, this message translates to:
  /// **'Ex. : Awa Mballa'**
  String get authHintName;

  /// No description provided for @authHintPhone.
  ///
  /// In fr, this message translates to:
  /// **'6 12 34 56 78'**
  String get authHintPhone;

  /// No description provided for @authHintEmail.
  ///
  /// In fr, this message translates to:
  /// **'nom@exemple.com'**
  String get authHintEmail;

  /// No description provided for @authHintPassword.
  ///
  /// In fr, this message translates to:
  /// **'8 caractères minimum'**
  String get authHintPassword;

  /// No description provided for @countryPickerTitle.
  ///
  /// In fr, this message translates to:
  /// **'Choisir l’indicatif'**
  String get countryPickerTitle;

  /// No description provided for @otpTitle.
  ///
  /// In fr, this message translates to:
  /// **'Entrez le code reçu'**
  String get otpTitle;

  /// No description provided for @otpSentTo.
  ///
  /// In fr, this message translates to:
  /// **'Code envoyé au {phone}'**
  String otpSentTo(String phone);

  /// No description provided for @otpChangeNumber.
  ///
  /// In fr, this message translates to:
  /// **'Modifier le numéro'**
  String get otpChangeNumber;

  /// No description provided for @otpResend.
  ///
  /// In fr, this message translates to:
  /// **'Renvoyer le code'**
  String get otpResend;

  /// No description provided for @otpResendIn.
  ///
  /// In fr, this message translates to:
  /// **'Renvoyer le code dans {seconds} s'**
  String otpResendIn(int seconds);

  /// No description provided for @forgotTitle.
  ///
  /// In fr, this message translates to:
  /// **'Mot de passe oublié'**
  String get forgotTitle;

  /// No description provided for @forgotBody.
  ///
  /// In fr, this message translates to:
  /// **'Entrez votre adresse email : nous vous enverrons un lien pour choisir un nouveau mot de passe.'**
  String get forgotBody;

  /// No description provided for @forgotSend.
  ///
  /// In fr, this message translates to:
  /// **'Envoyer le lien de réinitialisation'**
  String get forgotSend;

  /// No description provided for @forgotSentTitle.
  ///
  /// In fr, this message translates to:
  /// **'Vérifiez votre boîte mail'**
  String get forgotSentTitle;

  /// No description provided for @forgotSentBody.
  ///
  /// In fr, this message translates to:
  /// **'Un lien de réinitialisation a été envoyé à {email}.'**
  String forgotSentBody(String email);

  /// No description provided for @forgotBack.
  ///
  /// In fr, this message translates to:
  /// **'Retour à la connexion'**
  String get forgotBack;

  /// No description provided for @errPhoneInvalid.
  ///
  /// In fr, this message translates to:
  /// **'Ce numéro ne semble pas valide. Vérifiez l’indicatif et le numéro.'**
  String get errPhoneInvalid;

  /// No description provided for @errOtpWrong.
  ///
  /// In fr, this message translates to:
  /// **'Code incorrect. Réessayez ou demandez un nouveau code.'**
  String get errOtpWrong;

  /// No description provided for @errEmailInvalid.
  ///
  /// In fr, this message translates to:
  /// **'Cette adresse email n’est pas valide.'**
  String get errEmailInvalid;

  /// No description provided for @errPasswordShort.
  ///
  /// In fr, this message translates to:
  /// **'Le mot de passe doit contenir au moins 8 caractères.'**
  String get errPasswordShort;

  /// No description provided for @errCredentials.
  ///
  /// In fr, this message translates to:
  /// **'Email ou mot de passe incorrect.'**
  String get errCredentials;

  /// No description provided for @errAccountExists.
  ///
  /// In fr, this message translates to:
  /// **'Un compte existe déjà avec ces informations. Voulez-vous vous connecter ?'**
  String get errAccountExists;

  /// No description provided for @errTooMany.
  ///
  /// In fr, this message translates to:
  /// **'Trop de tentatives. Réessayez dans quelques minutes.'**
  String get errTooMany;

  /// No description provided for @errOffline.
  ///
  /// In fr, this message translates to:
  /// **'Une connexion internet est nécessaire pour vous connecter la première fois.'**
  String get errOffline;

  /// No description provided for @errUnknown.
  ///
  /// In fr, this message translates to:
  /// **'Une erreur est survenue. Réessayez.'**
  String get errUnknown;

  /// No description provided for @errNameShort.
  ///
  /// In fr, this message translates to:
  /// **'Entrez votre nom.'**
  String get errNameShort;

  /// No description provided for @postAuthTitle.
  ///
  /// In fr, this message translates to:
  /// **'Compte prêt'**
  String get postAuthTitle;

  /// No description provided for @postAuthBody.
  ///
  /// In fr, this message translates to:
  /// **'La configuration de votre atelier (nom, logo, adresse) arrive à l’étape suivante.'**
  String get postAuthBody;

  /// No description provided for @profileTitle.
  ///
  /// In fr, this message translates to:
  /// **'Configurez votre atelier'**
  String get profileTitle;

  /// No description provided for @profileSubtitle.
  ///
  /// In fr, this message translates to:
  /// **'Ces informations apparaîtront sur vos reçus et vos documents. Vous pourrez les modifier à tout moment.'**
  String get profileSubtitle;

  /// No description provided for @profileLogoGallery.
  ///
  /// In fr, this message translates to:
  /// **'Choisir dans la galerie'**
  String get profileLogoGallery;

  /// No description provided for @profileLogoCamera.
  ///
  /// In fr, this message translates to:
  /// **'Prendre une photo'**
  String get profileLogoCamera;

  /// No description provided for @profileLogoRemove.
  ///
  /// In fr, this message translates to:
  /// **'Retirer le logo'**
  String get profileLogoRemove;

  /// No description provided for @profileLogoHint.
  ///
  /// In fr, this message translates to:
  /// **'Logo ou photo de l’atelier'**
  String get profileLogoHint;

  /// No description provided for @profileOwnerLabel.
  ///
  /// In fr, this message translates to:
  /// **'Votre nom'**
  String get profileOwnerLabel;

  /// No description provided for @profileWorkshopLabel.
  ///
  /// In fr, this message translates to:
  /// **'Nom de l’atelier'**
  String get profileWorkshopLabel;

  /// No description provided for @profileWorkshopHint.
  ///
  /// In fr, this message translates to:
  /// **'Ex. : Atelier Awa Couture'**
  String get profileWorkshopHint;

  /// No description provided for @profilePhoneLabel.
  ///
  /// In fr, this message translates to:
  /// **'Téléphone professionnel (facultatif)'**
  String get profilePhoneLabel;

  /// No description provided for @profilePhoneHint.
  ///
  /// In fr, this message translates to:
  /// **'+237 6 12 34 56 78'**
  String get profilePhoneHint;

  /// No description provided for @profileAddressLabel.
  ///
  /// In fr, this message translates to:
  /// **'Adresse de l’atelier (facultatif)'**
  String get profileAddressLabel;

  /// No description provided for @profileAddressHint.
  ///
  /// In fr, this message translates to:
  /// **'Quartier, ville'**
  String get profileAddressHint;

  /// No description provided for @profileSave.
  ///
  /// In fr, this message translates to:
  /// **'Enregistrer et continuer'**
  String get profileSave;

  /// No description provided for @profileSaveEdit.
  ///
  /// In fr, this message translates to:
  /// **'Enregistrer'**
  String get profileSaveEdit;

  /// No description provided for @errWorkshopNameShort.
  ///
  /// In fr, this message translates to:
  /// **'Entrez le nom de votre atelier.'**
  String get errWorkshopNameShort;

  /// No description provided for @errImagePick.
  ///
  /// In fr, this message translates to:
  /// **'Impossible de charger l’image. Réessayez.'**
  String get errImagePick;

  /// No description provided for @homeGreeting.
  ///
  /// In fr, this message translates to:
  /// **'Bonjour, {name}'**
  String homeGreeting(String name);

  /// No description provided for @homeTabCalendar.
  ///
  /// In fr, this message translates to:
  /// **'Calendrier'**
  String get homeTabCalendar;

  /// No description provided for @homeTabMeasures.
  ///
  /// In fr, this message translates to:
  /// **'Mesures'**
  String get homeTabMeasures;

  /// No description provided for @homeTabDashboard.
  ///
  /// In fr, this message translates to:
  /// **'Tableau de bord'**
  String get homeTabDashboard;

  /// No description provided for @homeTabSettings.
  ///
  /// In fr, this message translates to:
  /// **'Paramètres'**
  String get homeTabSettings;

  /// No description provided for @comingSoonBadge.
  ///
  /// In fr, this message translates to:
  /// **'Bientôt disponible'**
  String get comingSoonBadge;

  /// No description provided for @comingSoonCalendar.
  ///
  /// In fr, this message translates to:
  /// **'Vos commandes, essayages et livraisons apparaîtront ici.'**
  String get comingSoonCalendar;

  /// No description provided for @comingSoonMeasures.
  ///
  /// In fr, this message translates to:
  /// **'Vos gabarits de mesures personnalisés apparaîtront ici.'**
  String get comingSoonMeasures;

  /// No description provided for @comingSoonDashboard.
  ///
  /// In fr, this message translates to:
  /// **'Vos statistiques apparaîtront ici.'**
  String get comingSoonDashboard;

  /// No description provided for @settingsMyProfile.
  ///
  /// In fr, this message translates to:
  /// **'Mon profil'**
  String get settingsMyProfile;

  /// No description provided for @settingsEditProfile.
  ///
  /// In fr, this message translates to:
  /// **'Modifier le profil'**
  String get settingsEditProfile;

  /// No description provided for @settingsSignOut.
  ///
  /// In fr, this message translates to:
  /// **'Se déconnecter'**
  String get settingsSignOut;

  /// No description provided for @settingsSignOutTitle.
  ///
  /// In fr, this message translates to:
  /// **'Se déconnecter ?'**
  String get settingsSignOutTitle;

  /// No description provided for @settingsSignOutBody.
  ///
  /// In fr, this message translates to:
  /// **'Vous devrez vous reconnecter pour accéder à votre atelier.'**
  String get settingsSignOutBody;

  /// No description provided for @cancel.
  ///
  /// In fr, this message translates to:
  /// **'Annuler'**
  String get cancel;

  /// No description provided for @headerOnline.
  ///
  /// In fr, this message translates to:
  /// **'En ligne'**
  String get headerOnline;

  /// No description provided for @headerOffline.
  ///
  /// In fr, this message translates to:
  /// **'Hors ligne'**
  String get headerOffline;

  /// No description provided for @monthNames.
  ///
  /// In fr, this message translates to:
  /// **'janvier,février,mars,avril,mai,juin,juillet,août,septembre,octobre,novembre,décembre'**
  String get monthNames;

  /// No description provided for @weekdayNamesLong.
  ///
  /// In fr, this message translates to:
  /// **'Lundi,Mardi,Mercredi,Jeudi,Vendredi,Samedi,Dimanche'**
  String get weekdayNamesLong;

  /// No description provided for @dateFormatLong.
  ///
  /// In fr, this message translates to:
  /// **'{weekday} {day} {month} {year}'**
  String dateFormatLong(String weekday, int day, String month, int year);

  /// No description provided for @eventTypeOrder.
  ///
  /// In fr, this message translates to:
  /// **'Commande'**
  String get eventTypeOrder;

  /// No description provided for @eventTypeFitting.
  ///
  /// In fr, this message translates to:
  /// **'Essayage'**
  String get eventTypeFitting;

  /// No description provided for @eventTypeDelivery.
  ///
  /// In fr, this message translates to:
  /// **'Livraison'**
  String get eventTypeDelivery;

  /// No description provided for @calStatToday.
  ///
  /// In fr, this message translates to:
  /// **'Aujourd’hui'**
  String get calStatToday;

  /// No description provided for @calStatWeek.
  ///
  /// In fr, this message translates to:
  /// **'Cette semaine'**
  String get calStatWeek;

  /// No description provided for @calStatDeliveries.
  ///
  /// In fr, this message translates to:
  /// **'À livrer'**
  String get calStatDeliveries;

  /// No description provided for @calEventsCount.
  ///
  /// In fr, this message translates to:
  /// **'{count, plural, =0{Aucun événement} =1{1 événement} other{{count} événements}}'**
  String calEventsCount(int count);

  /// No description provided for @calNoEvents.
  ///
  /// In fr, this message translates to:
  /// **'Aucun événement ce jour'**
  String get calNoEvents;

  /// No description provided for @calNoEventsHint.
  ///
  /// In fr, this message translates to:
  /// **'Touchez « Nouvelle commande » pour planifier une commande, un essayage ou une livraison.'**
  String get calNoEventsHint;

  /// No description provided for @calNewOrder.
  ///
  /// In fr, this message translates to:
  /// **'Nouvelle commande'**
  String get calNewOrder;

  /// No description provided for @calSoon.
  ///
  /// In fr, this message translates to:
  /// **'La création de commandes arrive bientôt.'**
  String get calSoon;

  /// No description provided for @calDemoBadge.
  ///
  /// In fr, this message translates to:
  /// **'Données d’exemple : vos vraies commandes apparaîtront ici.'**
  String get calDemoBadge;

  /// No description provided for @measuresTitle.
  ///
  /// In fr, this message translates to:
  /// **'Vos gabarits de mesures'**
  String get measuresTitle;

  /// No description provided for @measuresSubtitle.
  ///
  /// In fr, this message translates to:
  /// **'Créez vos propres champs, avec vos mots, vos abréviations et vos symboles.'**
  String get measuresSubtitle;

  /// No description provided for @catWomen.
  ///
  /// In fr, this message translates to:
  /// **'Femme'**
  String get catWomen;

  /// No description provided for @catMen.
  ///
  /// In fr, this message translates to:
  /// **'Homme'**
  String get catMen;

  /// No description provided for @catChild.
  ///
  /// In fr, this message translates to:
  /// **'Enfant'**
  String get catChild;

  /// No description provided for @childBoy.
  ///
  /// In fr, this message translates to:
  /// **'Garçon'**
  String get childBoy;

  /// No description provided for @childGirl.
  ///
  /// In fr, this message translates to:
  /// **'Fille'**
  String get childGirl;

  /// No description provided for @fieldsCount.
  ///
  /// In fr, this message translates to:
  /// **'{count, plural, =0{Aucun champ} =1{1 champ} other{{count} champs}}'**
  String fieldsCount(int count);

  /// No description provided for @typeOther.
  ///
  /// In fr, this message translates to:
  /// **'Autre'**
  String get typeOther;

  /// No description provided for @addType.
  ///
  /// In fr, this message translates to:
  /// **'Ajouter un type'**
  String get addType;

  /// No description provided for @newTypeTitle.
  ///
  /// In fr, this message translates to:
  /// **'Nouveau type de vêtement'**
  String get newTypeTitle;

  /// No description provided for @newTypeName.
  ///
  /// In fr, this message translates to:
  /// **'Nom du vêtement'**
  String get newTypeName;

  /// No description provided for @newTypeHint.
  ///
  /// In fr, this message translates to:
  /// **'Ex. : Pagne, Tailleur…'**
  String get newTypeHint;

  /// No description provided for @garmentDress.
  ///
  /// In fr, this message translates to:
  /// **'Robe'**
  String get garmentDress;

  /// No description provided for @garmentSkirt.
  ///
  /// In fr, this message translates to:
  /// **'Jupe'**
  String get garmentSkirt;

  /// No description provided for @garmentPants.
  ///
  /// In fr, this message translates to:
  /// **'Pantalon'**
  String get garmentPants;

  /// No description provided for @garmentShorts.
  ///
  /// In fr, this message translates to:
  /// **'Culotte'**
  String get garmentShorts;

  /// No description provided for @garmentShirt.
  ///
  /// In fr, this message translates to:
  /// **'Chemise'**
  String get garmentShirt;

  /// No description provided for @garmentKaba.
  ///
  /// In fr, this message translates to:
  /// **'Kaba'**
  String get garmentKaba;

  /// No description provided for @garmentGang.
  ///
  /// In fr, this message translates to:
  /// **'Gang'**
  String get garmentGang;

  /// No description provided for @garmentBoubou.
  ///
  /// In fr, this message translates to:
  /// **'Boubou'**
  String get garmentBoubou;

  /// No description provided for @garmentJacket.
  ///
  /// In fr, this message translates to:
  /// **'Veste'**
  String get garmentJacket;

  /// No description provided for @seedFieldsDress.
  ///
  /// In fr, this message translates to:
  /// **'Carrure dos|CD|↔;Tour de poitrine|TP|○;Tour de taille|TT|○;Tour de hanches|TH|○;Longueur robe|LR|↕'**
  String get seedFieldsDress;

  /// No description provided for @seedFieldsPants.
  ///
  /// In fr, this message translates to:
  /// **'Tour de taille|TT|○;Tour de hanches|TH|○;Entrejambe|E|↕;Longueur|L|↕'**
  String get seedFieldsPants;

  /// No description provided for @seedFieldsShirt.
  ///
  /// In fr, this message translates to:
  /// **'Carrure dos|CD|↔;Tour de poitrine|TP|○;Longueur|L|↕;Manche|M|↕'**
  String get seedFieldsShirt;

  /// No description provided for @seedFieldsBoubou.
  ///
  /// In fr, this message translates to:
  /// **'Longueur|L|↕;Épaule|ÉP|↔;Manche|M|↕;Tour de poitrine|TP|○'**
  String get seedFieldsBoubou;

  /// No description provided for @templateDefaultName.
  ///
  /// In fr, this message translates to:
  /// **'Standard'**
  String get templateDefaultName;

  /// No description provided for @templateNew.
  ///
  /// In fr, this message translates to:
  /// **'Nouveau gabarit'**
  String get templateNew;

  /// No description provided for @templateDuplicate.
  ///
  /// In fr, this message translates to:
  /// **'Dupliquer'**
  String get templateDuplicate;

  /// No description provided for @templateRename.
  ///
  /// In fr, this message translates to:
  /// **'Renommer'**
  String get templateRename;

  /// No description provided for @templateDelete.
  ///
  /// In fr, this message translates to:
  /// **'Supprimer'**
  String get templateDelete;

  /// No description provided for @templateCopyName.
  ///
  /// In fr, this message translates to:
  /// **'{name} (copie)'**
  String templateCopyName(String name);

  /// No description provided for @templateNameLabel.
  ///
  /// In fr, this message translates to:
  /// **'Nom du gabarit'**
  String get templateNameLabel;

  /// No description provided for @templateUnit.
  ///
  /// In fr, this message translates to:
  /// **'Unité'**
  String get templateUnit;

  /// No description provided for @unitCm.
  ///
  /// In fr, this message translates to:
  /// **'cm'**
  String get unitCm;

  /// No description provided for @unitIn.
  ///
  /// In fr, this message translates to:
  /// **'pouces'**
  String get unitIn;

  /// No description provided for @templateReusable.
  ///
  /// In fr, this message translates to:
  /// **'Modèle réutilisable'**
  String get templateReusable;

  /// No description provided for @templateNoteAdd.
  ///
  /// In fr, this message translates to:
  /// **'Ajouter une note'**
  String get templateNoteAdd;

  /// No description provided for @templateNoteLabel.
  ///
  /// In fr, this message translates to:
  /// **'Note du gabarit'**
  String get templateNoteLabel;

  /// No description provided for @templateSchema.
  ///
  /// In fr, this message translates to:
  /// **'Schéma explicatif'**
  String get templateSchema;

  /// No description provided for @templateSchemaSoon.
  ///
  /// In fr, this message translates to:
  /// **'Bientôt : ajoutez un petit schéma pour vous rappeler où mesurer.'**
  String get templateSchemaSoon;

  /// No description provided for @fieldAdd.
  ///
  /// In fr, this message translates to:
  /// **'Ajouter un champ'**
  String get fieldAdd;

  /// No description provided for @fieldEditTitle.
  ///
  /// In fr, this message translates to:
  /// **'Champ de mesure'**
  String get fieldEditTitle;

  /// No description provided for @fieldLabel.
  ///
  /// In fr, this message translates to:
  /// **'Libellé'**
  String get fieldLabel;

  /// No description provided for @fieldLabelHint.
  ///
  /// In fr, this message translates to:
  /// **'Ex. : Carrure dos'**
  String get fieldLabelHint;

  /// No description provided for @fieldAbbr.
  ///
  /// In fr, this message translates to:
  /// **'Abréviation (facultatif)'**
  String get fieldAbbr;

  /// No description provided for @fieldAbbrHint.
  ///
  /// In fr, this message translates to:
  /// **'Ex. : CD'**
  String get fieldAbbrHint;

  /// No description provided for @fieldSymbol.
  ///
  /// In fr, this message translates to:
  /// **'Symbole (facultatif)'**
  String get fieldSymbol;

  /// No description provided for @fieldNote.
  ///
  /// In fr, this message translates to:
  /// **'Note (facultatif)'**
  String get fieldNote;

  /// No description provided for @fieldNoteHint.
  ///
  /// In fr, this message translates to:
  /// **'Ex. : de l’épaule à l’épaule'**
  String get fieldNoteHint;

  /// No description provided for @fieldSave.
  ///
  /// In fr, this message translates to:
  /// **'Enregistrer'**
  String get fieldSave;

  /// No description provided for @fieldDeleted.
  ///
  /// In fr, this message translates to:
  /// **'Champ supprimé'**
  String get fieldDeleted;

  /// No description provided for @undo.
  ///
  /// In fr, this message translates to:
  /// **'Annuler'**
  String get undo;

  /// No description provided for @fieldsEmptyTitle.
  ///
  /// In fr, this message translates to:
  /// **'Aucun champ pour l’instant'**
  String get fieldsEmptyTitle;

  /// No description provided for @fieldsEmptyBody.
  ///
  /// In fr, this message translates to:
  /// **'Ajoutez les mesures que vous prenez, avec vos propres mots.'**
  String get fieldsEmptyBody;

  /// No description provided for @measuresDemo.
  ///
  /// In fr, this message translates to:
  /// **'Exemples de départ : modifiez-les ou supprimez-les librement.'**
  String get measuresDemo;

  /// No description provided for @reorderHint.
  ///
  /// In fr, this message translates to:
  /// **'Maintenez la poignée et glissez pour réordonner.'**
  String get reorderHint;

  /// No description provided for @errFieldLabel.
  ///
  /// In fr, this message translates to:
  /// **'Donnez un nom à ce champ.'**
  String get errFieldLabel;

  /// No description provided for @orderNewTitle.
  ///
  /// In fr, this message translates to:
  /// **'Nouvelle commande'**
  String get orderNewTitle;

  /// No description provided for @orderSecClient.
  ///
  /// In fr, this message translates to:
  /// **'Client'**
  String get orderSecClient;

  /// No description provided for @orderSecGarment.
  ///
  /// In fr, this message translates to:
  /// **'Vêtement'**
  String get orderSecGarment;

  /// No description provided for @orderSecPhotos.
  ///
  /// In fr, this message translates to:
  /// **'Photos de référence'**
  String get orderSecPhotos;

  /// No description provided for @orderSecMeasures.
  ///
  /// In fr, this message translates to:
  /// **'Mesures'**
  String get orderSecMeasures;

  /// No description provided for @orderSecDates.
  ///
  /// In fr, this message translates to:
  /// **'Rendez-vous'**
  String get orderSecDates;

  /// No description provided for @orderSecPayment.
  ///
  /// In fr, this message translates to:
  /// **'Paiement'**
  String get orderSecPayment;

  /// No description provided for @orderSecStatus.
  ///
  /// In fr, this message translates to:
  /// **'Statut'**
  String get orderSecStatus;

  /// No description provided for @orderSecNotes.
  ///
  /// In fr, this message translates to:
  /// **'Notes'**
  String get orderSecNotes;

  /// No description provided for @orderClientName.
  ///
  /// In fr, this message translates to:
  /// **'Nom du client'**
  String get orderClientName;

  /// No description provided for @orderClientNameHint.
  ///
  /// In fr, this message translates to:
  /// **'Ex. : Mme Assatou'**
  String get orderClientNameHint;

  /// No description provided for @orderClientPhone.
  ///
  /// In fr, this message translates to:
  /// **'Téléphone du client'**
  String get orderClientPhone;

  /// No description provided for @orderCall.
  ///
  /// In fr, this message translates to:
  /// **'Appeler'**
  String get orderCall;

  /// No description provided for @orderWhatsapp.
  ///
  /// In fr, this message translates to:
  /// **'WhatsApp'**
  String get orderWhatsapp;

  /// No description provided for @orderPickExisting.
  ///
  /// In fr, this message translates to:
  /// **'Choisir un client existant'**
  String get orderPickExisting;

  /// No description provided for @orderNoMeasuresHint.
  ///
  /// In fr, this message translates to:
  /// **'Aucun champ défini pour ce vêtement. Créez-les dans l’onglet Mesures.'**
  String get orderNoMeasuresHint;

  /// No description provided for @orderChooseGarment.
  ///
  /// In fr, this message translates to:
  /// **'Choisissez un type de vêtement pour afficher son gabarit de mesures.'**
  String get orderChooseGarment;

  /// No description provided for @orderAddPhoto.
  ///
  /// In fr, this message translates to:
  /// **'Ajouter'**
  String get orderAddPhoto;

  /// No description provided for @orderDeliveryDate.
  ///
  /// In fr, this message translates to:
  /// **'Date de livraison'**
  String get orderDeliveryDate;

  /// No description provided for @orderPickDate.
  ///
  /// In fr, this message translates to:
  /// **'Choisir une date'**
  String get orderPickDate;

  /// No description provided for @orderFittings.
  ///
  /// In fr, this message translates to:
  /// **'Essayages'**
  String get orderFittings;

  /// No description provided for @orderAddFitting.
  ///
  /// In fr, this message translates to:
  /// **'Ajouter un essayage'**
  String get orderAddFitting;

  /// No description provided for @orderOrderDate.
  ///
  /// In fr, this message translates to:
  /// **'Commande reçue le'**
  String get orderOrderDate;

  /// No description provided for @orderTotal.
  ///
  /// In fr, this message translates to:
  /// **'Montant total'**
  String get orderTotal;

  /// No description provided for @orderAdvances.
  ///
  /// In fr, this message translates to:
  /// **'Avances versées'**
  String get orderAdvances;

  /// No description provided for @orderAddAdvance.
  ///
  /// In fr, this message translates to:
  /// **'Ajouter une avance'**
  String get orderAddAdvance;

  /// No description provided for @orderAdvanceAmount.
  ///
  /// In fr, this message translates to:
  /// **'Montant de l’avance'**
  String get orderAdvanceAmount;

  /// No description provided for @orderRemaining.
  ///
  /// In fr, this message translates to:
  /// **'Reste à payer'**
  String get orderRemaining;

  /// No description provided for @orderPaidInFull.
  ///
  /// In fr, this message translates to:
  /// **'Soldé'**
  String get orderPaidInFull;

  /// No description provided for @currencyFcfa.
  ///
  /// In fr, this message translates to:
  /// **'F CFA'**
  String get currencyFcfa;

  /// No description provided for @statusPending.
  ///
  /// In fr, this message translates to:
  /// **'En attente'**
  String get statusPending;

  /// No description provided for @statusInProgress.
  ///
  /// In fr, this message translates to:
  /// **'En cours'**
  String get statusInProgress;

  /// No description provided for @statusFitting.
  ///
  /// In fr, this message translates to:
  /// **'Essayage'**
  String get statusFitting;

  /// No description provided for @statusReady.
  ///
  /// In fr, this message translates to:
  /// **'Prêt'**
  String get statusReady;

  /// No description provided for @statusDelivered.
  ///
  /// In fr, this message translates to:
  /// **'Livré'**
  String get statusDelivered;

  /// No description provided for @statusCancelled.
  ///
  /// In fr, this message translates to:
  /// **'Annulé'**
  String get statusCancelled;

  /// No description provided for @orderNotesHint.
  ///
  /// In fr, this message translates to:
  /// **'Détails, préférences du client…'**
  String get orderNotesHint;

  /// No description provided for @orderSave.
  ///
  /// In fr, this message translates to:
  /// **'Enregistrer la commande'**
  String get orderSave;

  /// No description provided for @orderSavedPreview.
  ///
  /// In fr, this message translates to:
  /// **'Aperçu : l’enregistrement sera branché avec le backend.'**
  String get orderSavedPreview;

  /// No description provided for @errClientName.
  ///
  /// In fr, this message translates to:
  /// **'Entrez le nom du client.'**
  String get errClientName;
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
