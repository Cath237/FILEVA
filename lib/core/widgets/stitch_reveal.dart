import 'dart:math' as math;
import 'dart:ui' as ui;

import 'package:flutter/material.dart';

import 'package:fileva/core/theme/fileva_palette.dart';

/// Révèle un contenu (texte) de gauche à droite. Un fil doré ondulant, avec
/// une pointe lumineuse, se déroule sous le texte et laisse derrière lui une
/// ligne de points de couture. [progress] va de 0 à 1.
class StitchReveal extends StatelessWidget {
  const StitchReveal({
    super.key,
    required this.progress,
    required this.child,
    this.stitchColor,
    this.threadColor,
    this.gap = 8,
  });

  final Animation<double> progress;
  final Widget child;
  final Color? stitchColor;
  final Color? threadColor;
  final double gap;

  @override
  Widget build(BuildContext context) {
    final p = FilevaPalette.of(context);
    final stitch = stitchColor ?? p.muted.withValues(alpha: 0.7);
    final thread = threadColor ?? p.ocre;

    return AnimatedBuilder(
      animation: progress,
      builder: (context, _) {
        final t = Curves.easeInOutCubic.transform(
          progress.value.clamp(0.0, 1.0),
        );
        // Le texte apparaît juste derrière la pointe, avec un bord doux.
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
                  painter: _ThreadPainter(t: t, stitch: stitch, thread: thread),
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}

class _ThreadPainter extends CustomPainter {
  _ThreadPainter({
    required this.t,
    required this.stitch,
    required this.thread,
  });

  final double t;
  final Color stitch;
  final Color thread;

  static const double _dash = 7;
  static const double _gap = 5;
  static const double _trail = 56;
  static const double _amp = 5.5;

  @override
  void paint(Canvas canvas, Size size) {
    final y = size.height * 0.65;
    final head = size.width * t;

    // Points de couture déjà posés.
    final dashPaint = Paint()
      ..color = stitch
      ..strokeWidth = 1.8
      ..strokeCap = StrokeCap.round;
    for (double x = 0; x < head; x += _dash + _gap) {
      canvas.drawLine(
        Offset(x, y),
        Offset(math.min(x + _dash, head), y),
        dashPaint,
      );
    }

    // La pointe lumineuse n'existe que pendant le tracé.
    if (t <= 0.001 || t >= 0.999) return;

    final phase = t * 38;
    double waveY(double x, double k) =>
        y + math.sin(x * 0.24 - phase) * _amp * k;

    // Fil doré ondulant : fin et transparent à la queue, plus vif vers la pointe.
    final startX = math.max(0.0, head - _trail);
    if (head - startX > 2) {
      final path = Path()..moveTo(startX, y);
      for (double x = startX; x <= head; x += 2) {
        final k = (x - startX) / (head - startX);
        path.lineTo(x, waveY(x, k));
      }
      canvas.drawPath(
        path,
        Paint()
          ..style = PaintingStyle.stroke
          ..strokeWidth = 2.0
          ..strokeCap = StrokeCap.round
          ..shader = ui.Gradient.linear(
            Offset(startX, y),
            Offset(head, y),
            [thread.withValues(alpha: 0), thread],
          ),
      );
    }

    // Halo et éclat de la pointe.
    final tip = Offset(head, waveY(head, 1));
    canvas.drawCircle(
      tip,
      11,
      Paint()
        ..shader = ui.Gradient.radial(
          tip,
          11,
          [thread.withValues(alpha: 0.85), thread.withValues(alpha: 0)],
        ),
    );
    canvas.drawCircle(
      tip,
      2.6,
      Paint()..color = Colors.white.withValues(alpha: 0.95),
    );
  }

  @override
  bool shouldRepaint(_ThreadPainter old) =>
      old.t != t || old.stitch != stitch || old.thread != thread;
}
