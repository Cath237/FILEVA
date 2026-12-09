import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

import 'fileva_palette.dart';

/// Thèmes clair et sombre de FILÉVA.
/// Titres : Playfair Display (serif). Texte et interface : Nunito.
class AppTheme {
  const AppTheme._();

  static ThemeData light() => _build(FilevaPalette.light, Brightness.light);
  static ThemeData dark() => _build(FilevaPalette.dark, Brightness.dark);

  static ThemeData _build(FilevaPalette p, Brightness brightness) {
    final isLight = brightness == Brightness.light;
    final scheme = ColorScheme(
      brightness: brightness,
      primary: p.primary,
      onPrimary: p.onPrimary,
      secondary: p.ocre,
      onSecondary: const Color(0xFF2B2118),
      error: p.coral,
      onError: isLight ? Colors.white : const Color(0xFF12172B),
      surface: p.surface,
      onSurface: p.ink,
    );
    final text = _textTheme(p);

    return ThemeData(
      useMaterial3: true,
      colorScheme: scheme,
      scaffoldBackgroundColor: p.background,
      textTheme: text,
      filledButtonTheme: FilledButtonThemeData(
        style: FilledButton.styleFrom(
          minimumSize: const Size.fromHeight(52),
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
          textStyle: text.labelLarge,
        ),
      ),
    );
  }

  static TextTheme _textTheme(FilevaPalette p) {
    final base = GoogleFonts.nunitoTextTheme()
        .apply(bodyColor: p.ink, displayColor: p.ink);

    TextStyle serif(double size, FontWeight weight) => GoogleFonts.playfairDisplay(
          fontSize: size,
          fontWeight: weight,
          color: p.ink,
          height: 1.15,
        );

    return base.copyWith(
      displaySmall: serif(34, FontWeight.w700),
      headlineMedium: serif(28, FontWeight.w700),
      headlineSmall: serif(24, FontWeight.w600),
      titleLarge: serif(22, FontWeight.w600),
      titleMedium:
          base.titleMedium?.copyWith(fontSize: 18, fontWeight: FontWeight.w700),
      bodyLarge: base.bodyLarge?.copyWith(fontSize: 16),
      bodyMedium: base.bodyMedium?.copyWith(fontSize: 16),
      bodySmall: base.bodySmall?.copyWith(fontSize: 13, color: p.muted),
      labelLarge:
          base.labelLarge?.copyWith(fontSize: 16, fontWeight: FontWeight.w700),
    );
  }
}
