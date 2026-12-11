import 'dart:math' as math;
import 'dart:ui' as ui;

import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

import 'package:fileva/core/widgets/fileva_logo.dart';
import 'package:fileva/features/onboarding/presentation/widgets/onboarding_common.dart';

/// Haut de l'écran d'authentification : fond brun, fils dorés qui ondulent
/// lentement, logo sur médaillon crème, FILÉVA et slogan.
class AuthHeader extends StatefulWidget {
  const AuthHeader({super.key, required this.slogan});

  final String slogan;

  @override
  State<AuthHeader> createState() => _AuthHeaderState();
}

class _AuthHeaderState extends State<AuthHeader>
    with SingleTickerProviderStateMixin {
  late final AnimationController _c = AnimationController(
    vsync: this,
    duration: const Duration(seconds: 12),
  );

  @override
  void initState() {
    super.initState();
    final reduce = WidgetsBinding
        .instance.platformDispatcher.accessibilityFeatures.disableAnimations;
    if (!reduce) _c.repeat();
  }

  @override
  void dispose() {
    _c.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final top = MediaQuery.paddingOf(context).top;
    return Stack(
      fit: StackFit.expand,
      children: [
        const DecoratedBox(
          decoration: BoxDecoration(
            gradient: LinearGradient(
              begin: Alignment.topCenter,
              end: Alignment.bottomCenter,
              colors: [Ob.brownDeep, Ob.brown],
            ),
          ),
        ),
        RepaintBoundary(
          child: AnimatedBuilder(
            animation: _c,
            builder: (context, _) =>
                CustomPaint(painter: _AmbientThreadPainter(_c.value)),
          ),
        ),
        Padding(
          padding: EdgeInsets.only(top: top + 8, bottom: 22),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const FilevaLogo(size: 76, forceMedallion: true, hero: false),
              const SizedBox(height: 10),
              Text(
                'FILÉVA',
                style: GoogleFonts.playfairDisplay(
                  fontSize: 26,
                  fontWeight: FontWeight.w800,
                  color: Ob.cream,
                  letterSpacing: 5,
                ),
              ),
              const SizedBox(height: 4),
              Text(
                widget.slogan,
                textAlign: TextAlign.center,
                style: Ob.body(12.5, color: Ob.cream.withValues(alpha: 0.85)),
              ),
            ],
          ),
        ),
      ],
    );
  }
}

class _AmbientThreadPainter extends CustomPainter {
  _AmbientThreadPainter(this.t);

  final double t;

  @override
  void paint(Canvas canvas, Size size) {
    final w = size.width;
    final h = size.height;
    const gold = Color(0xFFE9A653);

    double yAt(double x, int k) {
      final base = h * (0.62 + 0.07 * k);
      final amp = h * (0.10 - 0.015 * k);
      return base +
          math.sin((x / w) * 2 * math.pi * (1.0 + 0.25 * k) + t * 2 * math.pi + k * 1.7) *
              amp;
    }

    for (var k = 0; k < 3; k++) {
      final path = Path()..moveTo(-10, yAt(-10, k));
      for (double x = -10; x <= w + 10; x += 6) {
        path.lineTo(x, yAt(x, k));
      }
      canvas.drawPath(
        path,
        Paint()
          ..style = PaintingStyle.stroke
          ..strokeWidth = 1.6
          ..color = gold.withValues(alpha: 0.38 - 0.1 * k),
      );
    }

    // Une pointe lumineuse glisse le long du premier fil.
    final hx = w * t;
    final tip = Offset(hx, yAt(hx, 0));
    canvas.drawCircle(
      tip,
      12,
      Paint()
        ..shader = ui.Gradient.radial(
          tip,
          12,
          [gold.withValues(alpha: 0.85), gold.withValues(alpha: 0)],
        ),
    );
    canvas.drawCircle(tip, 2.4, Paint()..color = Colors.white.withValues(alpha: 0.95));
  }

  @override
  bool shouldRepaint(_AmbientThreadPainter old) => old.t != t;
}
