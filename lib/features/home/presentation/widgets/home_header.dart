import 'dart:math' as math;
import 'dart:ui' as ui;

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'package:fileva/core/utils/date_labels.dart';
import 'package:fileva/data/local/app_database.dart';
import 'package:fileva/features/auth/application/auth_providers.dart';
import 'package:fileva/features/home/presentation/widgets/profile_avatar.dart';
import 'package:fileva/features/onboarding/presentation/widgets/onboarding_common.dart';
import 'package:fileva/l10n/app_localizations.dart';

/// En-tête de l'application : fond brun, fils dorés qui ondulent doucement,
/// bord inférieur en vague souligné d'un ruban or, avatar avec halo, salutation,
/// nom de l'atelier, date du jour, état de la connexion et cloche.
class HomeHeader extends ConsumerStatefulWidget {
  const HomeHeader({super.key, required this.profile, required this.fallbackName});

  final Profile? profile;
  final String? fallbackName;

  @override
  ConsumerState<HomeHeader> createState() => _HomeHeaderState();
}

class _HomeHeaderState extends ConsumerState<HomeHeader>
    with SingleTickerProviderStateMixin {
  late final AnimationController _c = AnimationController(
    vsync: this,
    duration: const Duration(seconds: 14),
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

  Widget _chip({required Widget child}) => Container(
        padding: const EdgeInsets.symmetric(horizontal: 11, vertical: 6),
        decoration: BoxDecoration(
          color: Ob.cream.withValues(alpha: 0.14),
          borderRadius: BorderRadius.circular(16),
          border: Border.all(color: Ob.cream.withValues(alpha: 0.28)),
        ),
        child: child,
      );

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final top = MediaQuery.paddingOf(context).top;
    final online = ref.watch(isOnlineProvider).value ?? true;
    final owner = widget.profile?.ownerName ?? widget.fallbackName ?? '';
    final workshop = widget.profile?.workshopName ?? '';
    final firstName = owner.trim().split(' ').first;

    return Stack(
      children: [
        ClipPath(
          clipper: const _WaveClipper(),
          child: Container(
            decoration: const BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
                colors: [Ob.brownDeep, Ob.brown, Color(0xFF7A4528)],
              ),
            ),
            child: Stack(
              children: [
                Positioned.fill(
                  child: RepaintBoundary(
                    child: AnimatedBuilder(
                      animation: _c,
                      builder: (context, _) =>
                          CustomPaint(painter: _ThreadsPainter(_c.value)),
                    ),
                  ),
                ),
                Padding(
                  padding: EdgeInsets.fromLTRB(20, top + 14, 20, 46),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Row(
                        children: [
                          ProfileAvatar(
                            path: widget.profile?.logoLocalPath,
                            size: 60,
                            glow: true,
                          ),
                          const SizedBox(width: 14),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  l10n.homeGreeting(firstName),
                                  maxLines: 1,
                                  overflow: TextOverflow.ellipsis,
                                  style: Ob.title(23, color: Ob.cream),
                                ),
                                if (workshop.isNotEmpty)
                                  Padding(
                                    padding: const EdgeInsets.only(top: 2),
                                    child: Text(
                                      workshop,
                                      maxLines: 1,
                                      overflow: TextOverflow.ellipsis,
                                      style: Ob.body(
                                        15,
                                        weight: FontWeight.w800,
                                        color: Ob.goldLight,
                                      ),
                                    ),
                                  ),
                              ],
                            ),
                          ),
                          const SizedBox(width: 8),
                          _BellButton(
                            onTap: () => ScaffoldMessenger.of(context)
                              ..hideCurrentSnackBar()
                              ..showSnackBar(
                                SnackBar(
                                  content: Text(l10n.comingSoonBadge),
                                  behavior: SnackBarBehavior.floating,
                                ),
                              ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 16),
                      Wrap(
                        spacing: 8,
                        runSpacing: 8,
                        children: [
                          _chip(
                            child: Row(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                const Icon(Icons.event_rounded, size: 15, color: Ob.goldLight),
                                const SizedBox(width: 6),
                                Text(
                                  longDateLabel(l10n, DateTime.now()),
                                  style: Ob.body(12.5, weight: FontWeight.w700, color: Ob.cream, height: 1.1),
                                ),
                              ],
                            ),
                          ),
                          _chip(
                            child: Row(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                Container(
                                  width: 8,
                                  height: 8,
                                  decoration: BoxDecoration(
                                    shape: BoxShape.circle,
                                    color: online ? const Color(0xFF5FD38D) : const Color(0xFFEE7A63),
                                  ),
                                ),
                                const SizedBox(width: 6),
                                Text(
                                  online ? l10n.headerOnline : l10n.headerOffline,
                                  style: Ob.body(12.5, weight: FontWeight.w700, color: Ob.cream, height: 1.1),
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
        // Ruban or le long du bord en vague.
        const Positioned.fill(
          child: IgnorePointer(child: CustomPaint(painter: _RibbonPainter())),
        ),
      ],
    );
  }
}

class _BellButton extends StatelessWidget {
  const _BellButton({required this.onTap});

  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: 44,
        height: 44,
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          color: Ob.cream.withValues(alpha: 0.14),
          border: Border.all(color: Ob.cream.withValues(alpha: 0.30)),
        ),
        child: Stack(
          alignment: Alignment.center,
          children: [
            const Icon(Icons.notifications_none_rounded, color: Ob.cream, size: 24),
            Positioned(
              top: 10,
              right: 11,
              child: Container(
                width: 9,
                height: 9,
                decoration: BoxDecoration(
                  color: Ob.gold,
                  shape: BoxShape.circle,
                  border: Border.all(color: Ob.brown, width: 1.4),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

/// Bord inférieur en vague.
class _WaveClipper extends CustomClipper<Path> {
  const _WaveClipper();

  @override
  Path getClip(Size s) {
    final h = s.height;
    return Path()
      ..lineTo(0, h - 30)
      ..cubicTo(s.width * .30, h + 4, s.width * .62, h - 52, s.width, h - 20)
      ..lineTo(s.width, 0)
      ..close();
  }

  @override
  bool shouldReclip(_WaveClipper old) => false;
}

class _RibbonPainter extends CustomPainter {
  const _RibbonPainter();

  @override
  void paint(Canvas canvas, Size s) {
    final h = s.height;
    final w = s.width;
    final bounds = Rect.fromLTWH(0, h - 60, w, 60);
    canvas.drawPath(
      Path()
        ..moveTo(-8, h - 30 + 5)
        ..cubicTo(w * .30, h + 4 + 5, w * .62, h - 52 + 5, w + 8, h - 20 + 5),
      Paint()
        ..style = PaintingStyle.stroke
        ..strokeWidth = 4.5
        ..strokeCap = StrokeCap.round
        ..shader = const LinearGradient(
          colors: [Ob.goldLight, Ob.gold, Ob.goldDark, Ob.goldLight],
        ).createShader(bounds),
    );
    canvas.drawPath(
      Path()
        ..moveTo(-8, h - 30 + 13)
        ..cubicTo(w * .30, h + 4 + 13, w * .62, h - 52 + 13, w + 8, h - 20 + 13),
      Paint()
        ..style = PaintingStyle.stroke
        ..strokeWidth = 1.2
        ..color = Ob.gold.withValues(alpha: 0.55),
    );
  }

  @override
  bool shouldRepaint(_RibbonPainter old) => false;
}

/// Fils dorés très discrets qui ondulent derrière le contenu.
class _ThreadsPainter extends CustomPainter {
  _ThreadsPainter(this.t);

  final double t;

  @override
  void paint(Canvas canvas, Size size) {
    final w = size.width;
    final h = size.height;
    const gold = Color(0xFFE9A653);

    double yAt(double x, int k) {
      final base = h * (0.52 + 0.12 * k);
      final amp = h * (0.10 - 0.02 * k);
      return base +
          math.sin((x / w) * 2 * math.pi * (1.0 + 0.3 * k) + t * 2 * math.pi + k * 1.9) *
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
          ..strokeWidth = 1.4
          ..color = gold.withValues(alpha: 0.30 - 0.07 * k),
      );
    }

    final hx = w * t;
    final tip = Offset(hx, yAt(hx, 0));
    canvas.drawCircle(
      tip,
      12,
      Paint()
        ..shader = ui.Gradient.radial(
          tip,
          12,
          [gold.withValues(alpha: 0.75), gold.withValues(alpha: 0)],
        ),
    );
    canvas.drawCircle(tip, 2.2, Paint()..color = Colors.white.withValues(alpha: 0.9));
  }

  @override
  bool shouldRepaint(_ThreadsPainter old) => old.t != t;
}
