import 'package:fileva/features/auth/domain/auth_repository.dart';
import 'package:fileva/l10n/app_localizations.dart';

/// Message clair (FR/EN) pour chaque type d'échec.
String authFailureMessage(AppLocalizations l10n, AuthFailureType type) {
  switch (type) {
    case AuthFailureType.invalidPhone:
      return l10n.errPhoneInvalid;
    case AuthFailureType.invalidCode:
      return l10n.errOtpWrong;
    case AuthFailureType.invalidEmail:
      return l10n.errEmailInvalid;
    case AuthFailureType.weakPassword:
      return l10n.errPasswordShort;
    case AuthFailureType.wrongCredentials:
      return l10n.errCredentials;
    case AuthFailureType.accountExists:
      return l10n.errAccountExists;
    case AuthFailureType.tooManyRequests:
      return l10n.errTooMany;
    case AuthFailureType.offline:
      return l10n.errOffline;
    case AuthFailureType.cancelled:
      return '';
    case AuthFailureType.unknown:
      return l10n.errUnknown;
  }
}
