import 'dart:math' as math;

import 'package:flutter/material.dart';

import 'package:fileva/core/theme/fileva_palette.dart';

/// Révèle un contenu (texte) de gauche à droite, guidé par une aiguille qui
/// coud une ligne de points sous lui. [progress] va de 0 à 1.
class StitchReveal extends StatelessWidget {
  const StitchReveal({
    super.key,
    required this.progress,
    required this.child,
    this.stitchColor,
    this.needleColor,
    this.gap = 8,
  });

  final Animation<double> progress;
  final Widget child;
  final Color? stitchColor;
  final Color? needleColor;
  final double gap;

  @override
  Widget build(BuildContext context) {
    final p = FilevaPalette.of(context);
    final stitch = stitchColor ?? p.muted.withValues(alpha: 0.7);
    final needle = needleColor ?? p.ocre;

    return AnimatedBuilder(
      animation: progress,
      builder: (context, _) {
        final t = Curves.easeInOutCubic.transform(
          progress.value.clamp(0.0, 1.0),
        );
        // Le texte apparaît juste derrière l'aiguille, avec un bord doux.
        final solid = (t * 1.12 - 0.12).clamp(0.0, 1.0);
        final edge = (t * 1.12).clamp(0.0, 1.0);

        return IntrinsicWidth(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              ShaderMask(
                blendMode: BlendMode.dstIn,
                shaderCallback: (rect) => LinearGradient(
                  colors: const [
                    Colors.white,
                    Colors.white,
                    Color(0x00FFFFFF),
                  ],
                  stops: [0.0, solid, edge],
                ).createShader(rect),
                child: child,
              ),
              SizedBox(height: gap),
              SizedBox(
                height: 22,
                child: CustomPaint(
                  painter: _StitchPainter(t: t, stitch: stitch, needle: needle),
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}

class _StitchPainter extends CustomPainter {
  _StitchPainter({
    required this.t,
    required this.stitch,
    required this.needle,
  });

  final double t;
  final Color stitch;
  final Color needle;

  static const double _dash = 7;
  static const double _gap = 5;

  @override
  void paint(Canvas canvas, Size size) {
    final y = size.height * 0.65;
    final head = size.width * t;

    // Points de piqûre déjà cousus.
    final line = Paint()
      ..color = stitch
      ..strokeWidth = 1.8
      ..strokeCap = StrokeCap.round;
    for (double x = 0; x < head; x += _dash + _gap) {
      canvas.drawLine(Offset(x, y), Offset(math.min(x + _dash, head), y), line);
    }

    // L'aiguille n'est visible que pendant la couture.
    if (t <= 0.001 || t >= 0.999) return;

    // Elle plonge et ressort au rythme des points.
    final phase = head / (_dash + _gap) * 2 * math.pi;
    final bob = -math.sin(phase) * 3.5;
    final tip = Offset(head, y + bob);
    const len = 20.0;
    final tail = Offset(tip.dx - len * math.cos(0.6), tip.dy - len * math.sin(0.6));

    // Le fil qui suit l'aiguille.
    final threadEnd = Offset(math.max(0.0, head - 34), y);
    final thread = Path()
      ..moveTo(tail.dx, tail.dy)
      ..quadraticBezierTo(tail.dx - 6, tail.dy + 14, threadEnd.dx, threadEnd.dy);
    canvas.drawPath(
      thread,
      Paint()
        ..color = needle.withValues(alpha: 0.75)
        ..style = PaintingStyle.stroke
        ..strokeWidth = 1.3,
    );

    // Corps de l'aiguille et chas.
    canvas.drawLine(
      tail,
      tip,
      Paint()
        ..color = needle
        ..strokeWidth = 2.2
        ..strokeCap = StrokeCap.round,
    );
    canvas.drawCircle(
      tail,
      2.4,
      Paint()
        ..color = needle
        ..style = PaintingStyle.stroke
        ..strokeWidth = 1.2,
    );
  }

  @override
  bool shouldRepaint(_StitchPainter old) =>
      old.t != t || old.stitch != stitch || old.needle != needle;
}
