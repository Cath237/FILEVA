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
  String get onbNext => 'Suivant';

  @override
  String get onbStart => 'Commencer';

  @override
  String get onbWelcomeTitle => 'Bienvenue sur FILÉVA';

  @override
  String get onbWelcomeBody =>
      'Votre allié intelligent pour gérer votre atelier de couture en toute simplicité.';

  @override
  String get onbMeasureTitle => 'Prenez vos mesures à votre façon';

  @override
  String get onbMeasureBody =>
      'Créez vos propres fiches de mesures avec vos termes, abréviations et symboles.';

  @override
  String get onbMeasureCardTitle => 'Robe Femme';

  @override
  String get onbMeasureRow1 => 'Carrure dos (CD)';

  @override
  String get onbMeasureRow2 => 'Tour poitrine (TP)';

  @override
  String get onbMeasureRow3 => 'Tour taille (TT)';

  @override
  String get onbMeasureRow4 => 'Tour hanches (TH)';

  @override
  String get onbMeasureRow5 => 'Longueur robe (LR)';

  @override
  String get onbFeature1 => 'Personnalisez vos modèles';

  @override
  String get onbFeature2 => 'Femme, Homme et Enfant';

  @override
  String get onbFeature3 => 'Gagnez en précision';

  @override
  String get onbPlanTitle => 'Organisez votre atelier efficacement';

  @override
  String get onbPlanBody =>
      'Planifiez vos commandes, recevez des rappels et suivez vos paiements.';

  @override
  String get calendarMonthYear => 'Décembre 2026';

  @override
  String get calendarWeekdays => 'Lun,Mar,Mer,Jeu,Ven,Sam,Dim';

  @override
  String get onbFittingTitle => 'Rappel d’essayage';

  @override
  String get onbFittingSubtitle => 'Mme Assatou – Robe longue';

  @override
  String get onbToday => 'Aujourd’hui';

  @override
  String get onbDeliveryTitle => 'Livraison prévue';

  @override
  String get onbDeliverySubtitle => 'M. Pierre – Boubou';

  @override
  String get onbDeliveryDate => '12/12/2026';

  @override
  String get onbStat1 => 'Suivez vos revenus';

  @override
  String get onbStat2 => 'Fidélisez vos clients';

  @override
  String get onbStat3 => 'Boostez votre activité';

  @override
  String get authTabSignIn => 'Connexion';

  @override
  String get authTabSignUp => 'Créer un compte';

  @override
  String get authWelcomeBack => 'Bon retour parmi nous !';

  @override
  String get authWelcomeWorkshop => 'Bienvenue dans votre atelier';

  @override
  String get authMethodPhone => 'Téléphone';

  @override
  String get authMethodEmail => 'Email';

  @override
  String get authPhoneLabel => 'Numéro de téléphone';

  @override
  String get authGetCode => 'Recevoir le code';

  @override
  String get authEmailLabel => 'Adresse email';

  @override
  String get authPasswordLabel => 'Mot de passe';

  @override
  String get authForgotPassword => 'Mot de passe oublié ?';

  @override
  String get authSignInButton => 'Se connecter';

  @override
  String get authOr => 'ou';

  @override
  String get authGoogle => 'Continuer avec Google';

  @override
  String get authNoAccount => 'Pas encore de compte ?';

  @override
  String get authHaveAccount => 'Déjà un compte ?';

  @override
  String get authFullNameLabel => 'Nom complet';

  @override
  String get authTermsPrefix => 'J’accepte les ';

  @override
  String get authTermsLink1 => 'conditions d’utilisation';

  @override
  String get authTermsAnd => ' et la ';

  @override
  String get authTermsLink2 => 'politique de confidentialité';

  @override
  String get authCreateButton => 'Créer mon compte';

  @override
  String get authStrengthWeak => 'Faible';

  @override
  String get authStrengthMedium => 'Moyen';

  @override
  String get authStrengthStrong => 'Solide';

  @override
  String get authOfflineBanner =>
      'Vous êtes hors ligne. Une connexion internet est nécessaire pour vous connecter la première fois.';

  @override
  String get authHintName => 'Ex. : Awa Mballa';

  @override
  String get authHintPhone => '6 12 34 56 78';

  @override
  String get authHintEmail => 'nom@exemple.com';

  @override
  String get authHintPassword => '8 caractères minimum';

  @override
  String get countryPickerTitle => 'Choisir l’indicatif';

  @override
  String get otpTitle => 'Entrez le code reçu';

  @override
  String otpSentTo(String phone) {
    return 'Code envoyé au $phone';
  }

  @override
  String get otpChangeNumber => 'Modifier le numéro';

  @override
  String get otpResend => 'Renvoyer le code';

  @override
  String otpResendIn(int seconds) {
    return 'Renvoyer le code dans $seconds s';
  }

  @override
  String get forgotTitle => 'Mot de passe oublié';

  @override
  String get forgotBody =>
      'Entrez votre adresse email : nous vous enverrons un lien pour choisir un nouveau mot de passe.';

  @override
  String get forgotSend => 'Envoyer le lien de réinitialisation';

  @override
  String get forgotSentTitle => 'Vérifiez votre boîte mail';

  @override
  String forgotSentBody(String email) {
    return 'Un lien de réinitialisation a été envoyé à $email.';
  }

  @override
  String get forgotBack => 'Retour à la connexion';

  @override
  String get errPhoneInvalid =>
      'Ce numéro ne semble pas valide. Vérifiez l’indicatif et le numéro.';

  @override
  String get errOtpWrong =>
      'Code incorrect. Réessayez ou demandez un nouveau code.';

  @override
  String get errEmailInvalid => 'Cette adresse email n’est pas valide.';

  @override
  String get errPasswordShort =>
      'Le mot de passe doit contenir au moins 8 caractères.';

  @override
  String get errCredentials => 'Email ou mot de passe incorrect.';

  @override
  String get errAccountExists =>
      'Un compte existe déjà avec ces informations. Voulez-vous vous connecter ?';

  @override
  String get errTooMany =>
      'Trop de tentatives. Réessayez dans quelques minutes.';

  @override
  String get errOffline =>
      'Une connexion internet est nécessaire pour vous connecter la première fois.';

  @override
  String get errUnknown => 'Une erreur est survenue. Réessayez.';

  @override
  String get errNameShort => 'Entrez votre nom.';

  @override
  String get postAuthTitle => 'Compte prêt';

  @override
  String get postAuthBody =>
      'La configuration de votre atelier (nom, logo, adresse) arrive à l’étape suivante.';
}
