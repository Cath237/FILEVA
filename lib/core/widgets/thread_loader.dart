import 'dart:ui' as ui;

import 'package:flutter/material.dart';

/// Mini loader « fil qui coud » : une pointe dorée avance sur une ligne de
/// points, en boucle de 900 ms.
class ThreadLoader extends StatefulWidget {
  const ThreadLoader({super.key, required this.color, this.glow = const Color(0xFFE9A653)});

  final Color color;
  final Color glow;

  @override
  State<ThreadLoader> createState() => _ThreadLoaderState();
}

class _ThreadLoaderState extends State<ThreadLoader>
    with SingleTickerProviderStateMixin {
  late final AnimationController _c = AnimationController(
    vsync: this,
    duration: const Duration(milliseconds: 900),
  )..repeat();

  @override
  void dispose() {
    _c.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 64,
      height: 18,
      child: AnimatedBuilder(
        animation: _c,
        builder: (context, _) => CustomPaint(
          painter: _LoaderPainter(_c.value, widget.color, widget.glow),
        ),
      ),
    );
  }
}

class _LoaderPainter extends CustomPainter {
  _LoaderPainter(this.t, this.color, this.glow);

  final double t;
  final Color color;
  final Color glow;

  @override
  void paint(Canvas canvas, Size size) {
    final y = size.height / 2;
    final head = size.width * t;
    const dash = 6.0;
    const gap = 4.0;
    for (double x = 0; x < size.width; x += dash + gap) {
      final behind = x <= head;
      canvas.drawLine(
        Offset(x, y),
        Offset(x + dash > size.width ? size.width : x + dash, y),
        Paint()
          ..color = color.withValues(alpha: behind ? 0.95 : 0.28)
          ..strokeWidth = 2.2
          ..strokeCap = StrokeCap.round,
      );
    }
    final tip = Offset(head, y);
    canvas.drawCircle(
      tip,
      8,
      Paint()
        ..shader = ui.Gradient.radial(
          tip,
          8,
          [glow.withValues(alpha: 0.9), glow.withValues(alpha: 0)],
        ),
    );
    canvas.drawCircle(tip, 2.2, Paint()..color = Colors.white);
  }

  @override
  bool shouldRepaint(_LoaderPainter old) => old.t != t || old.color != color;
}
