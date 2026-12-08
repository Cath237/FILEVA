import 'package:flutter/material.dart';

/// Palette FILÉVA (cahier visuel, section 1.1), version claire et sombre.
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

  /// Indigo nuit.
  final Color primary;
  final Color onPrimary;

  /// Or ocre : essayage.
  final Color ocre;

  /// Corail : livraison, erreurs.
  final Color coral;

  /// Vert wax : commande / succès.
  final Color wax;

  final Color background;
  final Color surface;

  /// Texte principal (brun encre).
  final Color ink;

  /// Texte secondaire (gris chaud).
  final Color muted;

  /// Crème du fond d'origine du logo (échantillonné dans l'image).
  static const logoCream = Color(0xFFFEF5E4);

  static const light = FilevaPalette(
    primary: Color(0xFF1F2A4D),
    onPrimary: Color(0xFFFEF5E4),
    ocre: Color(0xFFE3A92B),
    coral: Color(0xFFD9573F),
    wax: Color(0xFF1E8E7E),
    background: Color(0xFFFEF5E4), // crème exact du fond du logo
    surface: Color(0xFFFFFFFF),
    ink: Color(0xFF2B2118),
    muted: Color(0xFF6E6458),
  );

  static const dark = FilevaPalette(
    primary: Color(0xFF8FA3E8),
    onPrimary: Color(0xFF12172B),
    ocre: Color(0xFFF0BE4D),
    coral: Color(0xFFEE7A63),
    wax: Color(0xFF3FB5A3),
    background: Color(0xFF12172B),
    surface: Color(0xFF1B2140),
    ink: Color(0xFFF2EBDD),
    muted: Color(0xFFB5ABA0),
  );

  /// Palette correspondant au thème courant.
  static FilevaPalette of(BuildContext context) =>
      Theme.of(context).brightness == Brightness.dark ? dark : light;
}
