import 'dart:math' as math;

import 'package:flutter/material.dart';

import 'package:fileva/core/theme/fileva_palette.dart';

/// Carte avec bordure en pointillé de couture (ou bordure pleine si [solid]).
class StitchedBorderCard extends StatelessWidget {
  const StitchedBorderCard({
    super.key,
    required this.child,
    this.radius = 20,
    this.solid = false,
    this.borderColor,
    this.fillColor,
    this.padding = const EdgeInsets.all(16),
    this.minHeight = 0,
    this.strokeWidth = 1.8,
  });

  final Widget child;
  final double radius;
  final bool solid;
  final Color? borderColor;
  final Color? fillColor;
  final EdgeInsetsGeometry padding;
  final double minHeight;
  final double strokeWidth;

  @override
  Widget build(BuildContext context) {
    final p = FilevaPalette.of(context);
    return CustomPaint(
      foregroundPainter: _StitchedBorderPainter(
        color: borderColor ?? p.muted.withValues(alpha: 0.55),
        radius: radius,
        solid: solid,
        strokeWidth: strokeWidth,
      ),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        constraints: BoxConstraints(minHeight: minHeight),
        padding: padding,
        alignment: Alignment.center,
        decoration: BoxDecoration(
          color: fillColor ?? p.surface,
          borderRadius: BorderRadius.circular(radius),
        ),
        child: child,
      ),
    );
  }
}

class _StitchedBorderPainter extends CustomPainter {
  _StitchedBorderPainter({
    required this.color,
    required this.radius,
    required this.solid,
    required this.strokeWidth,
  });

  final Color color;
  final double radius;
  final bool solid;
  final double strokeWidth;

  static const double _dash = 7;
  static const double _gap = 5;

  @override
  void paint(Canvas canvas, Size size) {
    final rrect = RRect.fromRectAndRadius(
      Offset.zero & size,
      Radius.circular(radius),
    ).deflate(strokeWidth / 2);
    final path = Path()..addRRect(rrect);
    final paint = Paint()
      ..color = color
      ..style = PaintingStyle.stroke
      ..strokeWidth = strokeWidth
      ..strokeCap = StrokeCap.round;

    if (solid) {
      canvas.drawPath(path, paint);
      return;
    }
    for (final metric in path.computeMetrics()) {
      double distance = 0;
      while (distance < metric.length) {
        final end = math.min(distance + _dash, metric.length);
        canvas.drawPath(metric.extractPath(distance, end), paint);
        distance += _dash + _gap;
      }
    }
  }

  @override
  bool shouldRepaint(_StitchedBorderPainter old) =>
      old.color != color ||
      old.radius != radius ||
      old.solid != solid ||
      old.strokeWidth != strokeWidth;
}
