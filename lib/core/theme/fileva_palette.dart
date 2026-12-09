import 'package:flutter/material.dart';

/// Palette FILÉVA : brun chocolat et or, tirée du logo et de la maquette.
@immutable
class FilevaPalette {
  const FilevaPalette({
    required this.primary,
    required this.onPrimary,
    required this.ocre,
    required this.coral,
    required this.wax,
    required this.background,
    required this.surface,
    required this.ink,
    required this.muted,
  });

  /// Brun chocolat (en mode sombre : l'or).
  final Color primary;
  final Color onPrimary;

  /// Or : accents, essayage.
  final Color ocre;

  /// Corail : livraison, erreurs.
  final Color coral;

  /// Vert : commande / succès.
  final Color wax;

  final Color background;
  final Color surface;

  /// Texte principal (brun encre).
  final Color ink;

  /// Texte secondaire (brun gris).
  final Color muted;

  /// Crème du fond d'origine du logo.
  static const logoCream = Color(0xFFFEF5E4);

  static const light = FilevaPalette(
    primary: Color(0xFF5E331E),
    onPrimary: Color(0xFFFEF5E4),
    ocre: Color(0xFFE9A653),
    coral: Color(0xFFD9573F),
    wax: Color(0xFF1E8E7E),
    background: Color(0xFFFEF5E4),
    surface: Color(0xFFFFFAF2),
    ink: Color(0xFF2E1B10),
    muted: Color(0xFF7A6252),
  );

  static const dark = FilevaPalette(
    primary: Color(0xFFE9A653),
    onPrimary: Color(0xFF2B170C),
    ocre: Color(0xFFF0BE4D),
    coral: Color(0xFFEE7A63),
    wax: Color(0xFF3FB5A3),
    background: Color(0xFF1D120B),
    surface: Color(0xFF2A1B12),
    ink: Color(0xFFF6E9D8),
    muted: Color(0xFFC9B7A4),
  );

  /// Palette correspondant au thème courant.
  static FilevaPalette of(BuildContext context) =>
      Theme.of(context).brightness == Brightness.dark ? dark : light;
}
