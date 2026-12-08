import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import 'package:fileva/core/theme/fileva_palette.dart';
import 'package:fileva/core/widgets/stitched_border_card.dart';

/// Carte de langue sélectionnable (88 dp, coins 20 dp).
class LanguageCard extends StatelessWidget {
  const LanguageCard({
    super.key,
    required this.badge,
    required this.name,
    required this.subtitle,
    required this.selected,
    required this.onTap,
  });

  final String badge;
  final String name;
  final String subtitle;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final p = FilevaPalette.of(context);
    final text = Theme.of(context).textTheme;

    return Semantics(
      button: true,
      selected: selected,
      label: '$name. $subtitle',
      child: GestureDetector(
        behavior: HitTestBehavior.opaque,
        onTap: () {
          HapticFeedback.selectionClick();
          onTap();
        },
        child: AnimatedScale(
          scale: selected ? 1.02 : 1.0,
          duration: const Duration(milliseconds: 200),
          curve: Curves.easeOutBack,
          child: StitchedBorderCard(
            radius: 20,
            minHeight: 88,
            solid: selected,
            borderColor: selected ? p.ocre : null,
            fillColor: selected
                ? Color.alphaBlend(p.ocre.withValues(alpha: 0.12), p.surface)
                : p.surface,
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
            child: Row(
              children: [
                AnimatedContainer(
                  duration: const Duration(milliseconds: 200),
                  width: 48,
                  height: 48,
                  alignment: Alignment.center,
                  decoration: BoxDecoration(
                    color: selected
                        ? p.primary
                        : p.primary.withValues(alpha: 0.10),
                    borderRadius: BorderRadius.circular(14),
                  ),
                  child: Text(
                    badge,
                    style: text.titleMedium?.copyWith(
                      color: selected ? p.onPrimary : p.primary,
                    ),
                  ),
                ),
                const SizedBox(width: 16),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Text(name, style: text.titleMedium),
                      const SizedBox(height: 2),
                      Text(subtitle, style: text.bodySmall),
                    ],
                  ),
                ),
                const SizedBox(width: 12),
                _StitchedCheck(visible: selected, color: p.wax),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

/// Coche qui se « coud » (tracé progressif) en 300 ms.
class _StitchedCheck extends StatelessWidget {
  const _StitchedCheck({required this.visible, required this.color});

  final bool visible;
  final Color color;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 28,
      height: 28,
      child: TweenAnimationBuilder<double>(
        tween: Tween<double>(begin: 0, end: visible ? 1 : 0),
        duration: const Duration(milliseconds: 300),
        curve: Curves.easeInOutCubic,
        builder: (context, t, _) =>
            CustomPaint(painter: _CheckPainter(t, color)),
      ),
    );
  }
}

class _CheckPainter extends CustomPainter {
  _CheckPainter(this.progress, this.color);

  final double progress;
  final Color color;

  @override
  void paint(Canvas canvas, Size size) {
    if (progress <= 0) return;
    final path = Path()
      ..moveTo(size.width * 0.18, size.height * 0.54)
      ..lineTo(size.width * 0.42, size.height * 0.76)
      ..lineTo(size.width * 0.82, size.height * 0.26);
    final paint = Paint()
      ..color = color
      ..style = PaintingStyle.stroke
      ..strokeWidth = 3.2
      ..strokeCap = StrokeCap.round
      ..strokeJoin = StrokeJoin.round;
    for (final metric in path.computeMetrics()) {
      canvas.drawPath(metric.extractPath(0, metric.length * progress), paint);
    }
  }

  @override
  bool shouldRepaint(_CheckPainter old) =>
      old.progress != progress || old.color != color;
}
