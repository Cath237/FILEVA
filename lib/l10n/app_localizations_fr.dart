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

  @override
  String get profileTitle => 'Configurez votre atelier';

  @override
  String get profileSubtitle =>
      'Ces informations apparaîtront sur vos reçus et vos documents. Vous pourrez les modifier à tout moment.';

  @override
  String get profileLogoGallery => 'Choisir dans la galerie';

  @override
  String get profileLogoCamera => 'Prendre une photo';

  @override
  String get profileLogoRemove => 'Retirer le logo';

  @override
  String get profileLogoHint => 'Logo ou photo de l’atelier';

  @override
  String get profileOwnerLabel => 'Votre nom';

  @override
  String get profileWorkshopLabel => 'Nom de l’atelier';

  @override
  String get profileWorkshopHint => 'Ex. : Atelier Awa Couture';

  @override
  String get profilePhoneLabel => 'Téléphone professionnel (facultatif)';

  @override
  String get profilePhoneHint => '+237 6 12 34 56 78';

  @override
  String get profileAddressLabel => 'Adresse de l’atelier (facultatif)';

  @override
  String get profileAddressHint => 'Quartier, ville';

  @override
  String get profileSave => 'Enregistrer et continuer';

  @override
  String get profileSaveEdit => 'Enregistrer';

  @override
  String get errWorkshopNameShort => 'Entrez le nom de votre atelier.';

  @override
  String get errImagePick => 'Impossible de charger l’image. Réessayez.';

  @override
  String homeGreeting(String name) {
    return 'Bonjour, $name';
  }

  @override
  String get homeTabCalendar => 'Calendrier';

  @override
  String get homeTabMeasures => 'Mesures';

  @override
  String get homeTabDashboard => 'Tableau de bord';

  @override
  String get homeTabSettings => 'Paramètres';

  @override
  String get comingSoonBadge => 'Bientôt disponible';

  @override
  String get comingSoonCalendar =>
      'Vos commandes, essayages et livraisons apparaîtront ici.';

  @override
  String get comingSoonMeasures =>
      'Vos gabarits de mesures personnalisés apparaîtront ici.';

  @override
  String get comingSoonDashboard => 'Vos statistiques apparaîtront ici.';

  @override
  String get settingsMyProfile => 'Mon profil';

  @override
  String get settingsEditProfile => 'Modifier le profil';

  @override
  String get settingsSignOut => 'Se déconnecter';

  @override
  String get settingsSignOutTitle => 'Se déconnecter ?';

  @override
  String get settingsSignOutBody =>
      'Vous devrez vous reconnecter pour accéder à votre atelier.';

  @override
  String get cancel => 'Annuler';

  @override
  String get headerOnline => 'En ligne';

  @override
  String get headerOffline => 'Hors ligne';

  @override
  String get monthNames =>
      'janvier,février,mars,avril,mai,juin,juillet,août,septembre,octobre,novembre,décembre';

  @override
  String get weekdayNamesLong =>
      'Lundi,Mardi,Mercredi,Jeudi,Vendredi,Samedi,Dimanche';

  @override
  String dateFormatLong(String weekday, int day, String month, int year) {
    return '$weekday $day $month $year';
  }

  @override
  String get eventTypeOrder => 'Commande';

  @override
  String get eventTypeFitting => 'Essayage';

  @override
  String get eventTypeDelivery => 'Livraison';

  @override
  String get calStatToday => 'Aujourd’hui';

  @override
  String get calStatWeek => 'Cette semaine';

  @override
  String get calStatDeliveries => 'À livrer';

  @override
  String calEventsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count événements',
      one: '1 événement',
      zero: 'Aucun événement',
    );
    return '$_temp0';
  }

  @override
  String get calNoEvents => 'Aucun événement ce jour';

  @override
  String get calNoEventsHint =>
      'Touchez « Nouvelle commande » pour planifier une commande, un essayage ou une livraison.';

  @override
  String get calNewOrder => 'Nouvelle commande';

  @override
  String get calSoon => 'La création de commandes arrive bientôt.';

  @override
  String get calDemoBadge =>
      'Données d’exemple : vos vraies commandes apparaîtront ici.';

  @override
  String get measuresTitle => 'Vos gabarits de mesures';

  @override
  String get measuresSubtitle =>
      'Créez vos propres champs, avec vos mots, vos abréviations et vos symboles.';

  @override
  String get catWomen => 'Femme';

  @override
  String get catMen => 'Homme';

  @override
  String get catChild => 'Enfant';

  @override
  String get childBoy => 'Garçon';

  @override
  String get childGirl => 'Fille';

  @override
  String fieldsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count champs',
      one: '1 champ',
      zero: 'Aucun champ',
    );
    return '$_temp0';
  }

  @override
  String get typeOther => 'Autre';

  @override
  String get addType => 'Ajouter un type';

  @override
  String get newTypeTitle => 'Nouveau type de vêtement';

  @override
  String get newTypeName => 'Nom du vêtement';

  @override
  String get newTypeHint => 'Ex. : Pagne, Tailleur…';

  @override
  String get garmentDress => 'Robe';

  @override
  String get garmentSkirt => 'Jupe';

  @override
  String get garmentPants => 'Pantalon';

  @override
  String get garmentShorts => 'Culotte';

  @override
  String get garmentShirt => 'Chemise';

  @override
  String get garmentKaba => 'Kaba';

  @override
  String get garmentGang => 'Gang';

  @override
  String get garmentBoubou => 'Boubou';

  @override
  String get garmentJacket => 'Veste';

  @override
  String get seedFieldsDress =>
      'Carrure dos|CD|↔;Tour de poitrine|TP|○;Tour de taille|TT|○;Tour de hanches|TH|○;Longueur robe|LR|↕';

  @override
  String get seedFieldsPants =>
      'Tour de taille|TT|○;Tour de hanches|TH|○;Entrejambe|E|↕;Longueur|L|↕';

  @override
  String get seedFieldsShirt =>
      'Carrure dos|CD|↔;Tour de poitrine|TP|○;Longueur|L|↕;Manche|M|↕';

  @override
  String get seedFieldsBoubou =>
      'Longueur|L|↕;Épaule|ÉP|↔;Manche|M|↕;Tour de poitrine|TP|○';

  @override
  String get templateDefaultName => 'Standard';

  @override
  String get templateNew => 'Nouveau gabarit';

  @override
  String get templateDuplicate => 'Dupliquer';

  @override
  String get templateRename => 'Renommer';

  @override
  String get templateDelete => 'Supprimer';

  @override
  String templateCopyName(String name) {
    return '$name (copie)';
  }

  @override
  String get templateNameLabel => 'Nom du gabarit';

  @override
  String get templateUnit => 'Unité';

  @override
  String get unitCm => 'cm';

  @override
  String get unitIn => 'pouces';

  @override
  String get templateReusable => 'Modèle réutilisable';

  @override
  String get templateNoteAdd => 'Ajouter une note';

  @override
  String get templateNoteLabel => 'Note du gabarit';

  @override
  String get templateSchema => 'Schéma explicatif';

  @override
  String get templateSchemaSoon =>
      'Bientôt : ajoutez un petit schéma pour vous rappeler où mesurer.';

  @override
  String get fieldAdd => 'Ajouter un champ';

  @override
  String get fieldEditTitle => 'Champ de mesure';

  @override
  String get fieldLabel => 'Libellé';

  @override
  String get fieldLabelHint => 'Ex. : Carrure dos';

  @override
  String get fieldAbbr => 'Abréviation (facultatif)';

  @override
  String get fieldAbbrHint => 'Ex. : CD';

  @override
  String get fieldSymbol => 'Symbole (facultatif)';

  @override
  String get fieldNote => 'Note (facultatif)';

  @override
  String get fieldNoteHint => 'Ex. : de l’épaule à l’épaule';

  @override
  String get fieldSave => 'Enregistrer';

  @override
  String get fieldDeleted => 'Champ supprimé';

  @override
  String get undo => 'Annuler';

  @override
  String get fieldsEmptyTitle => 'Aucun champ pour l’instant';

  @override
  String get fieldsEmptyBody =>
      'Ajoutez les mesures que vous prenez, avec vos propres mots.';

  @override
  String get measuresDemo =>
      'Exemples de départ : modifiez-les ou supprimez-les librement.';

  @override
  String get reorderHint => 'Maintenez la poignée et glissez pour réordonner.';

  @override
  String get errFieldLabel => 'Donnez un nom à ce champ.';

  @override
  String get orderNewTitle => 'Nouvelle commande';

  @override
  String get orderSecClient => 'Client';

  @override
  String get orderSecGarment => 'Vêtement';

  @override
  String get orderSecPhotos => 'Photos de référence';

  @override
  String get orderSecMeasures => 'Mesures';

  @override
  String get orderSecDates => 'Rendez-vous';

  @override
  String get orderSecPayment => 'Paiement';

  @override
  String get orderSecStatus => 'Statut';

  @override
  String get orderSecNotes => 'Notes';

  @override
  String get orderClientName => 'Nom du client';

  @override
  String get orderClientNameHint => 'Ex. : Mme Assatou';

  @override
  String get orderClientPhone => 'Téléphone du client';

  @override
  String get orderCall => 'Appeler';

  @override
  String get orderWhatsapp => 'WhatsApp';

  @override
  String get orderPickExisting => 'Choisir un client existant';

  @override
  String get orderNoMeasuresHint =>
      'Aucun champ défini pour ce vêtement. Créez-les dans l’onglet Mesures.';

  @override
  String get orderChooseGarment =>
      'Choisissez un type de vêtement pour afficher son gabarit de mesures.';

  @override
  String get orderAddPhoto => 'Ajouter';

  @override
  String get orderDeliveryDate => 'Date de livraison';

  @override
  String get orderPickDate => 'Choisir une date';

  @override
  String get orderFittings => 'Essayages';

  @override
  String get orderAddFitting => 'Ajouter un essayage';

  @override
  String get orderOrderDate => 'Commande reçue le';

  @override
  String get orderTotal => 'Montant total';

  @override
  String get orderAdvances => 'Avances versées';

  @override
  String get orderAddAdvance => 'Ajouter une avance';

  @override
  String get orderAdvanceAmount => 'Montant de l’avance';

  @override
  String get orderRemaining => 'Reste à payer';

  @override
  String get orderPaidInFull => 'Soldé';

  @override
  String get currencyFcfa => 'F CFA';

  @override
  String get statusPending => 'En attente';

  @override
  String get statusInProgress => 'En cours';

  @override
  String get statusFitting => 'Essayage';

  @override
  String get statusReady => 'Prêt';

  @override
  String get statusDelivered => 'Livré';

  @override
  String get statusCancelled => 'Annulé';

  @override
  String get orderNotesHint => 'Détails, préférences du client…';

  @override
  String get orderSave => 'Enregistrer la commande';

  @override
  String get orderSavedPreview =>
      'Aperçu : l’enregistrement sera branché avec le backend.';

  @override
  String get errClientName => 'Entrez le nom du client.';
}
