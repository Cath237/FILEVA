import 'dart:ui' as ui;

import 'package:flutter/material.dart';

/// Transition « fil » : un fil doré traverse l'écran de gauche à droite
/// pendant que la nouvelle page apparaît en fondu.
class ThreadPageRoute<T> extends PageRouteBuilder<T> {
  ThreadPageRoute({required Widget page})
      : super(
          transitionDuration: const Duration(milliseconds: 700),
          pageBuilder: (_, _, _) => page,
          transitionsBuilder: (context, animation, _, child) {
            return AnimatedBuilder(
              animation: animation,
              builder: (context, _) => Stack(
                fit: StackFit.expand,
                children: [
                  Opacity(
                    opacity: const Interval(0.35, 1, curve: Curves.easeOut)
                        .transform(animation.value),
                    child: child,
                  ),
                  IgnorePointer(
                    child: CustomPaint(painter: _SweepPainter(animation.value)),
                  ),
                ],
              ),
            );
          },
        );
}

class _SweepPainter extends CustomPainter {
  _SweepPainter(this.t);

  final double t;

  @override
  void paint(Canvas canvas, Size size) {
    const gold = Color(0xFFE9A653);
    final head = size.width *
        Curves.easeInOut.transform((t / 0.65).clamp(0.0, 1.0));
    final tail = size.width *
        Curves.easeInOut.transform(((t - 0.2) / 0.65).clamp(0.0, 1.0));
    if (head <= 0 || tail >= size.width || head - tail < 2) return;
    final y = size.height * 0.5;
    canvas.drawLine(
      Offset(tail, y),
      Offset(head, y),
      Paint()
        ..strokeWidth = 2
        ..strokeCap = StrokeCap.round
        ..shader = ui.Gradient.linear(
          Offset(tail, y),
          Offset(head, y),
          [gold.withValues(alpha: 0), gold],
        ),
    );
    if (head < size.width) {
      final tip = Offset(head, y);
      canvas.drawCircle(
        tip,
        14,
        Paint()
          ..shader = ui.Gradient.radial(
            tip,
            14,
            [gold.withValues(alpha: 0.9), gold.withValues(alpha: 0)],
          ),
      );
      canvas.drawCircle(tip, 2.8, Paint()..color = Colors.white);
    }
  }

  @override
  bool shouldRepaint(_SweepPainter old) => old.t != t;
}
