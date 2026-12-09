import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

/// Couleurs et styles de l'accueil (maquette : brun chocolat, or, crème).
class Ob {
  const Ob._();

  static const brown = Color(0xFF5E331E);
  static const brownDeep = Color(0xFF4A2412);
  static const brownHeader = Color(0xFF532A16);
  static const gold = Color(0xFFE9A653);
  static const goldLight = Color(0xFFF6D08A);
  static const goldDark = Color(0xFFB9741F);
  static const cream = Color(0xFFFEF5E4);
  static const peach = Color(0xFFF8E3C8);
  static const ink = Color(0xFF2E1B10);
  static const muted = Color(0xFF7A6252);

  static TextStyle title(double size, {Color color = brownDeep}) =>
      GoogleFonts.playfairDisplay(
        fontSize: size,
        fontWeight: FontWeight.w800,
        color: color,
        height: 1.18,
      );

  static TextStyle body(
    double size, {
    FontWeight weight = FontWeight.w500,
    Color color = ink,
    double height = 1.35,
  }) =>
      GoogleFonts.nunito(
        fontSize: size,
        fontWeight: weight,
        color: color,
        height: height,
      );
}

/// Les pages sont dessinées sur un canevas fixe (360 × 700) mis à l'échelle
/// pour tenir entre la barre d'état et les commandes, comme sur la maquette.
class DesignCanvas {
  const DesignCanvas._();

  static const double w = 360;
  static const double h = 700;

  /// Hauteur réservée en bas pour les points et le bouton.
  static const double controlsHeight = 150;
}

typedef BackgroundBuilder = CustomPainter Function(double inset, double scale);

/// Cadre d'une page : fond pleine page + contenu mis à l'échelle.
class PageFrame extends StatelessWidget {
  const PageFrame({
    super.key,
    required this.background,
    required this.child,
    this.overlay,
  });

  final BackgroundBuilder background;
  final Widget child;

  /// Élément placé en coordonnées d'écran (ex. la machine à coudre).
  final Widget Function(double inset)? overlay;

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, c) {
        final pad = MediaQuery.paddingOf(context);
        final areaH = math.max(
          300.0,
          c.maxHeight - pad.top - pad.bottom - DesignCanvas.controlsHeight,
        );
        final scale = math.min(c.maxWidth / DesignCanvas.w, areaH / DesignCanvas.h);
        final cw = DesignCanvas.w * scale;
        final ch = DesignCanvas.h * scale;
        return Stack(
          children: [
            Positioned.fill(
              child: RepaintBoundary(
                child: CustomPaint(painter: background(pad.top, scale)),
              ),
            ),
            if (overlay != null) overlay!(pad.top),
            Positioned(
              top: pad.top,
              left: (c.maxWidth - cw) / 2,
              width: cw,
              height: ch,
              child: FittedBox(
                fit: BoxFit.contain,
                child: SizedBox(
                  width: DesignCanvas.w,
                  height: DesignCanvas.h,
                  child: child,
                ),
              ),
            ),
          ],
        );
      },
    );
  }
}

/// Pastille ronde à icône (fonctions clés, rappels).
class IconBadge extends StatelessWidget {
  const IconBadge({super.key, required this.icon, this.size = 54, this.iconSize});

  final IconData icon;
  final double size;
  final double? iconSize;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: size,
      height: size,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        gradient: const RadialGradient(
          colors: [Color(0xFFFFF3E2), Color(0xFFF3CFA0)],
        ),
        border: Border.all(color: Ob.gold, width: 1.5),
        boxShadow: const [
          BoxShadow(color: Color(0x33B9741F), blurRadius: 8, offset: Offset(0, 3)),
        ],
      ),
      child: Icon(icon, size: iconSize ?? size * 0.5, color: Ob.brownDeep),
    );
  }
}

/// Trois fonctions clés en bas d'une page.
class FeatureRow extends StatelessWidget {
  const FeatureRow({super.key, required this.items, this.badgeSize = 54});

  final List<(IconData, String)> items;
  final double badgeSize;

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceAround,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        for (final it in items)
          SizedBox(
            width: 104,
            child: Column(
              children: [
                IconBadge(icon: it.$1, size: badgeSize),
                const SizedBox(height: 8),
                Text(
                  it.$2,
                  textAlign: TextAlign.center,
                  style: Ob.body(12.5, weight: FontWeight.w700, height: 1.2),
                ),
              ],
            ),
          ),
      ],
    );
  }
}

/// Photo encadrée (coins arrondis, fin liseré or, ombre douce).
class PhotoFrame extends StatelessWidget {
  const PhotoFrame({super.key, required this.asset, this.radius = 22});

  final String asset;
  final double radius;

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(radius),
        border: Border.all(color: Ob.gold.withValues(alpha: 0.8), width: 1.5),
        boxShadow: const [
          BoxShadow(color: Color(0x40B9741F), blurRadius: 16, offset: Offset(0, 6)),
        ],
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(radius - 1),
        child: Image.asset(asset, fit: BoxFit.cover, width: double.infinity, height: double.infinity),
      ),
    );
  }
}
