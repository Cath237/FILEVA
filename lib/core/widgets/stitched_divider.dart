import 'package:flutter/material.dart';

import 'package:fileva/core/theme/fileva_palette.dart';

/// Séparateur en pointillé de couture.
class StitchedDivider extends StatelessWidget {
  const StitchedDivider({
    super.key,
    this.color,
    this.thickness = 1.6,
    this.dash = 6,
    this.gap = 5,
  });

  final Color? color;
  final double thickness;
  final double dash;
  final double gap;

  @override
  Widget build(BuildContext context) {
    final c = color ?? FilevaPalette.of(context).muted.withValues(alpha: 0.6);
    return ExcludeSemantics(
      child: SizedBox(
        height: thickness,
        width: double.infinity,
        child: CustomPaint(painter: _DashedLinePainter(c, thickness, dash, gap)),
      ),
    );
  }
}

class _DashedLinePainter extends CustomPainter {
  _DashedLinePainter(this.color, this.thickness, this.dash, this.gap);

  final Color color;
  final double thickness;
  final double dash;
  final double gap;

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = color
      ..strokeWidth = thickness
      ..strokeCap = StrokeCap.round;
    final y = size.height / 2;
    for (double x = 0; x < size.width; x += dash + gap) {
      final end = x + dash > size.width ? size.width : x + dash;
      canvas.drawLine(Offset(x, y), Offset(end, y), paint);
    }
  }

  @override
  bool shouldRepaint(_DashedLinePainter old) =>
      old.color != color ||
      old.thickness != thickness ||
      old.dash != dash ||
      old.gap != gap;
}
