/// Une langue proposée à l'écran de choix. Pour en ajouter une plus tard :
/// ajouter une ligne ici + un fichier app_xx.arb dans lib/l10n.
class AppLanguage {
  const AppLanguage({
    required this.code,
    required this.badge,
    required this.name,
    required this.subtitle,
  });

  final String code;
  final String badge;
  final String name;
  final String subtitle;
}

const supportedLanguages = <AppLanguage>[
  AppLanguage(
    code: 'fr',
    badge: 'FR',
    name: 'Français',
    subtitle: 'Utiliser l’application en français',
  ),
  AppLanguage(
    code: 'en',
    badge: 'EN',
    name: 'English',
    subtitle: 'Use the app in English',
  ),
];
