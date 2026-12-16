/// Phase de conception : les 3 pages d'accueil sont montrées à CHAQUE lancement.
/// Mettre `false` pour ne les montrer qu'une seule fois (au premier lancement).
const bool kAlwaysShowOnboarding = true;

/// `true` = authentification simulée (sans Firebase, code SMS 123456), utile
/// hors ligne. `false` = vraie authentification Firebase.
const bool kUseFakeAuth = false;
