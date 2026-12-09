import 'dart:math' as math;

import 'package:flutter/material.dart';

import 'onboarding_common.dart';

const _ribbonColors = [Ob.goldLight, Ob.gold, Ob.goldDark, Ob.goldLight, Ob.gold];

Paint _ribbonPaint(Rect bounds, double width) => Paint()
  ..style = PaintingStyle.stroke
  ..strokeWidth = width
  ..strokeCap = StrokeCap.round
  ..shader = const LinearGradient(colors: _ribbonColors).createShader(bounds);

/// Fond de la page 1 : soie claire, grand panneau brun ondulé, ruban or,
/// ruban à mesurer. Les repères sont ancrés au canevas (inset + scale).
class WelcomeBackgroundPainter extends CustomPainter {
  const WelcomeBackgroundPainter({required this.inset, required this.scale});

  final double inset;
  final double scale;

  @override
  void paint(Canvas canvas, Size size) {
    final w = size.width;
    final h = size.height;
    double y(double d) => inset + d * scale;
    final full = Offset.zero & size;

    // Fond crème avec un léger dégradé.
    canvas.drawRect(
      full,
      Paint()
        ..shader = const LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: [Color(0xFFFDF1E3), Ob.cream, Color(0xFFFBEBD6)],
        ).createShader(full),
    );

    // Reflets de soie, en haut à gauche.
    canvas.drawPath(
      Path()
        ..moveTo(-20, y(-20))
        ..cubicTo(w * .18, y(70), w * .05, y(170), w * .46, y(-20))
        ..close(),
      Paint()
        ..color = Colors.white.withValues(alpha: 0.55)
        ..maskFilter = const MaskFilter.blur(BlurStyle.normal, 26),
    );
    canvas.drawPath(
      Path()
        ..moveTo(0, y(80))
        ..cubicTo(w * .25, y(40), w * .52, y(130), w * .34, y(240))
        ..lineTo(0, y(240))
        ..close(),
      Paint()
        ..color = const Color(0xFFD9B88F).withValues(alpha: 0.20)
        ..maskFilter = const MaskFilter.blur(BlurStyle.normal, 34),
    );

    // Panneau brun.
    final panel = Path()
      ..moveTo(0, y(446))
      ..cubicTo(w * .28, y(452), w * .52, y(506), w, y(470))
      ..lineTo(w, h)
      ..lineTo(0, h)
      ..close();
    canvas.drawPath(
      panel,
      Paint()
        ..shader = const LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: [Color(0xFF6B3B22), Color(0xFF54301B)],
        ).createShader(Rect.fromLTWH(0, y(440), w, math.max(1, h - y(440)))),
    );

    // Traits de patron, très discrets, sur le brun.
    final faint = Paint()
      ..color = Colors.white.withValues(alpha: 0.07)
      ..strokeWidth = 1;
    for (var i = 0; i < 5; i++) {
      canvas.drawLine(
        Offset(w * .04, y(515.0 + i * 22)),
        Offset(w * .46, y(522.0 + i * 22)),
        faint,
      );
    }
    for (var i = 0; i < 4; i++) {
      final x = w * (.08 + i * .11);
      canvas.drawLine(Offset(x, y(490)), Offset(x, y(610)), faint);
    }

    // Ruban or sur le bord du panneau + filet clair.
    final ribbonBounds = Rect.fromLTWH(0, y(410), w, 120 * scale);
    canvas.drawPath(
      Path()
        ..moveTo(-10, y(428))
        ..cubicTo(w * .28, y(436), w * .52, y(492), w + 10, y(452)),
      _ribbonPaint(ribbonBounds, 7 * scale),
    );
    canvas.drawPath(
      Path()
        ..moveTo(-10, y(416))
        ..cubicTo(w * .28, y(422), w * .55, y(480), w + 10, y(434)),
      Paint()
        ..style = PaintingStyle.stroke
        ..strokeWidth = 1.4
        ..color = Ob.gold.withValues(alpha: 0.7),
    );

    // Ruban à mesurer jaune, à droite.
    final tape = Path()
      ..moveTo(w * .50, y(538))
      ..cubicTo(w * .64, y(504), w * .80, y(488), w + 20, y(522));
    canvas.drawPath(
      tape.shift(const Offset(0, 5)),
      Paint()
        ..style = PaintingStyle.stroke
        ..strokeWidth = 28 * scale
        ..color = Colors.black.withValues(alpha: 0.28)
        ..maskFilter = const MaskFilter.blur(BlurStyle.normal, 6),
    );
    final tapeW = 26 * scale;
    canvas.drawPath(
      tape,
      Paint()
        ..style = PaintingStyle.stroke
        ..strokeWidth = tapeW
        ..shader = const LinearGradient(
          colors: [Color(0xFFF7D26B), Color(0xFFE6A92E), Color(0xFFF7D26B)],
        ).createShader(Rect.fromLTWH(w * .5, y(480), w * .6, 80 * scale)),
    );
    final tick = Paint()
      ..color = const Color(0xFF5E331E).withValues(alpha: 0.65)
      ..strokeWidth = 1;
    for (final m in tape.computeMetrics()) {
      var i = 0;
      for (double d = 4; d < m.length; d += 6 * scale) {
        final t = m.getTangentForOffset(d);
        if (t == null) continue;
        final n = Offset(-t.vector.dy, t.vector.dx);
        final half = (i % 5 == 0 ? 0.40 : 0.24) * tapeW;
        canvas.drawLine(t.position - n * half, t.position + n * half, tick);
        i++;
      }
    }
  }

  @override
  bool shouldRepaint(WelcomeBackgroundPainter old) =>
      old.inset != inset || old.scale != scale;
}

/// Fond des pages 2 et 3 : vague brune en haut à gauche, vague en bas,
/// avec un ruban or sur chaque bord.
class WavesBackgroundPainter extends CustomPainter {
  const WavesBackgroundPainter({required this.inset});

  final double inset;

  @override
  void paint(Canvas canvas, Size size) {
    final w = size.width;
    final h = size.height;
    final full = Offset.zero & size;

    canvas.drawRect(
      full,
      Paint()
        ..shader = const LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: [Color(0xFFFCECDA), Ob.cream, Color(0xFFFEEFDF)],
        ).createShader(full),
    );

    // Haut.
    final topH = inset + 54;
    final top = Path()
      ..moveTo(0, 0)
      ..lineTo(w * .86, 0)
      ..cubicTo(w * .62, topH * .15, w * .30, topH * 1.18, 0, topH)
      ..close();
    canvas.drawPath(
      top,
      Paint()
        ..shader = const LinearGradient(
          colors: [Ob.brownDeep, Ob.brown],
        ).createShader(Rect.fromLTWH(0, 0, w, topH * 1.3)),
    );
    canvas.drawPath(
      Path()
        ..moveTo(w * 1.05, -4)
        ..cubicTo(w * .78, topH * .08, w * .34, topH * 1.30, -10, topH + 9),
      _ribbonPaint(Rect.fromLTWH(0, 0, w, topH * 1.4), 5),
    );
    canvas.drawPath(
      Path()
        ..moveTo(w * 1.05, 6)
        ..cubicTo(w * .80, topH * .16, w * .36, topH * 1.40, -10, topH + 19),
      Paint()
        ..style = PaintingStyle.stroke
        ..strokeWidth = 1.2
        ..color = Ob.gold.withValues(alpha: 0.65),
    );

    // Bas.
    const bh = 60.0;
    final bottom = Path()
      ..moveTo(0, h)
      ..lineTo(0, h - bh * .78)
      ..cubicTo(w * .30, h - bh * 1.12, w * .62, h - bh * .55, w, h - bh)
      ..lineTo(w, h)
      ..close();
    canvas.drawPath(
      bottom,
      Paint()
        ..shader = const LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: [Ob.brown, Ob.brownDeep],
        ).createShader(Rect.fromLTWH(0, h - bh * 1.2, w, bh * 1.2)),
    );
    canvas.drawPath(
      Path()
        ..moveTo(-10, h - bh * .78 - 6)
        ..cubicTo(w * .30, h - bh * 1.12 - 6, w * .62, h - bh * .55 - 6, w + 10, h - bh - 6),
      _ribbonPaint(Rect.fromLTWH(0, h - bh * 1.3, w, bh * 1.3), 5),
    );
  }

  @override
  bool shouldRepaint(WavesBackgroundPainter old) => old.inset != inset;
}

/// Silhouette légère d'une machine à coudre (page 3).
class SewingMachinePainter extends CustomPainter {
  const SewingMachinePainter();

  @override
  void paint(Canvas canvas, Size size) {
    canvas.scale(size.width / 150, size.height / 90);
    final fill = Paint()..color = const Color(0xFFE2BF9A).withValues(alpha: 0.75);
    final line = Paint()
      ..color = const Color(0xFFC99A6B).withValues(alpha: 0.8)
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1.2;

    void rr(double l, double t, double w, double h, double r) {
      final b = RRect.fromRectAndRadius(Rect.fromLTWH(l, t, w, h), Radius.circular(r));
      canvas.drawRRect(b, fill);
      canvas.drawRRect(b, line);
    }

    rr(0, 76, 150, 10, 4); // plateau
    rr(100, 14, 34, 66, 8); // montant droit
    rr(6, 10, 128, 26, 10); // bras
    rr(8, 36, 30, 40, 6); // tête (aiguille)
    canvas.drawCircle(const Offset(146, 38), 18, fill); // volant
    canvas.drawCircle(const Offset(146, 38), 18, line);
    canvas.drawCircle(const Offset(146, 38), 7, line);
    canvas.drawCircle(const Offset(70, 8), 5, fill); // bobine
    canvas.drawCircle(const Offset(70, 8), 5, line);
    canvas.drawLine(const Offset(22, 76), const Offset(22, 84), line); // aiguille
  }

  @override
  bool shouldRepaint(SewingMachinePainter old) => false;
}

/// Robe de soirée dorée sur buste de couture (page 2), dessinée en vecteur.
class DressPainter extends CustomPainter {
  const DressPainter();

  @override
  void paint(Canvas canvas, Size size) {
    canvas.scale(size.width / 190, size.height / 330);

    const brown = Color(0xFF6B3A22);
    final brownPaint = Paint()..color = brown;

    // Pommeau, cou et buste brun (visible côté ouverture du décolleté).
    canvas.drawCircle(const Offset(90, 6), 5, Paint()..color = Ob.gold);
    canvas.drawRRect(
      RRect.fromRectAndRadius(const Rect.fromLTWH(84, 10, 12, 24), const Radius.circular(5)),
      brownPaint,
    );
    final torso = Path()
      ..moveTo(60, 40)
      ..cubicTo(70, 28, 108, 28, 130, 42)
      ..cubicTo(138, 54, 136, 90, 124, 130)
      ..lineTo(64, 130)
      ..cubicTo(54, 90, 50, 56, 60, 40)
      ..close();
    canvas.drawPath(torso, brownPaint);

    final gold = const LinearGradient(
      begin: Alignment.topLeft,
      end: Alignment.bottomRight,
      colors: [Color(0xFFFAD58C), Color(0xFFE79F3B), Color(0xFFBC7420)],
    );

    // Corsage croisé, décolleté en V.
    final bodice = Path()
      ..moveTo(56, 46)
      ..cubicTo(66, 38, 80, 36, 88, 32)
      ..lineTo(104, 76)
      ..lineTo(100, 130)
      ..lineTo(62, 134)
      ..cubicTo(50, 100, 48, 64, 56, 46)
      ..close();
    canvas.drawPath(
      bodice,
      Paint()..shader = gold.createShader(const Rect.fromLTWH(48, 32, 60, 104)),
    );

    // Jupe évasée.
    final skirt = Path()
      ..moveTo(60, 128)
      ..lineTo(128, 128)
      ..cubicTo(150, 200, 176, 270, 186, 322)
      ..cubicTo(140, 338, 50, 338, 6, 322)
      ..cubicTo(20, 262, 44, 196, 60, 128)
      ..close();
    canvas.drawPath(
      skirt,
      Paint()..shader = gold.createShader(const Rect.fromLTWH(6, 128, 180, 210)),
    );

    // Ouverture sombre au centre de la jupe (le buste de couture).
    canvas.drawPath(
      Path()
        ..moveTo(88, 130)
        ..lineTo(102, 130)
        ..lineTo(112, 330)
        ..lineTo(76, 330)
        ..close(),
      Paint()..color = const Color(0xFF5A2F1A).withValues(alpha: 0.9),
    );

    // Plis : traits sombres et reflets.
    final fold = Paint()
      ..style = PaintingStyle.stroke
      ..strokeWidth = 2
      ..strokeCap = StrokeCap.round;
    for (var k = 0; k < 7; k++) {
      final x0 = 62.0 + k * 10;
      final x1 = 14.0 + k * 27;
      final p = Path()
        ..moveTo(x0, 134)
        ..cubicTo(x0 - 8 + k * 2, 200, x1 + 4, 270, x1, 328);
      canvas.drawPath(p, fold..color = const Color(0xFF8A4A10).withValues(alpha: 0.22));
      canvas.drawPath(
        p.shift(const Offset(5, 0)),
        fold..color = Colors.white.withValues(alpha: 0.20),
      );
    }

    // Ourlet lumineux.
    canvas.drawOval(
      const Rect.fromLTWH(8, 312, 176, 22),
      Paint()..color = const Color(0xFFFBE0A6).withValues(alpha: 0.35),
    );

    // Rosette à la taille.
    const c = Offset(90, 128);
    for (var i = 0; i < 6; i++) {
      final a = i * math.pi / 3;
      canvas.drawCircle(
        c + Offset(math.cos(a) * 8, math.sin(a) * 8),
        7,
        Paint()..color = const Color(0xFFF3C46F),
      );
    }
    canvas.drawCircle(c, 6, Paint()..color = const Color(0xFFC98B2B));
    canvas.drawCircle(
      c,
      6,
      Paint()
        ..style = PaintingStyle.stroke
        ..strokeWidth = 1.2
        ..color = const Color(0xFF8A4A10),
    );
  }

  @override
  bool shouldRepaint(DressPainter old) => false;
}
