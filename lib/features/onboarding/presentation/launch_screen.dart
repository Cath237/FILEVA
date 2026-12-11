import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'package:fileva/core/config/dev_flags.dart';
import 'package:fileva/core/providers/app_providers.dart';
import 'package:fileva/core/theme/fileva_palette.dart';
import 'package:fileva/core/widgets/fileva_logo.dart';
import 'package:fileva/core/widgets/stitch_reveal.dart';
import 'package:fileva/data/local/settings_repository.dart';
import 'package:fileva/features/auth/presentation/auth_screen.dart';
import 'package:fileva/features/onboarding/presentation/onboarding_screen.dart';
import 'package:fileva/l10n/app_localizations.dart';

/// Premier écran Flutter : prolonge l'écran de lancement natif (crème + logo).
/// 1er lancement : le logo glisse vers les pages d'accueil.
/// Lancements suivants : courte ouverture (logo, FILÉVA, slogan) puis suite.
class LaunchScreen extends ConsumerStatefulWidget {
  const LaunchScreen({super.key});

  @override
  ConsumerState<LaunchScreen> createState() => _LaunchScreenState();
}

class _LaunchScreenState extends ConsumerState<LaunchScreen>
    with SingleTickerProviderStateMixin {
  // Même taille que le logo du lancement natif : aucune différence au passage.
  static const double _logoSize = 168;
  static const double _rise = 72;

  late final AnimationController _controller = AnimationController(
    vsync: this,
    duration: const Duration(milliseconds: 2400),
  );
  late final Animation<double> _glide = CurvedAnimation(
    parent: _controller,
    curve: const Interval(0.05, 0.35, curve: Curves.easeInOutCubic),
  );
  late final Animation<double> _word = CurvedAnimation(
    parent: _controller,
    curve: const Interval(0.20, 0.45, curve: Curves.easeOutCubic),
  );
  late final Animation<double> _line1 = CurvedAnimation(
    parent: _controller,
    curve: const Interval(0.40, 0.70),
  );
  late final Animation<double> _line2 = CurvedAnimation(
    parent: _controller,
    curve: const Interval(0.62, 0.92),
  );

  bool _returning = false;
  bool _navigated = false;

  @override
  void initState() {
    super.initState();
    unawaited(_boot());
  }

  Future<void> _boot() async {
    try {
      final done = await ref
          .read(settingsRepositoryProvider)
          .getString(SettingsKeys.onboardingDone);
      // Phase de conception : les 3 pages d'accueil restent visibles à chaque
      // lancement (voir core/config/dev_flags.dart).
      _returning = done == 'true' && !kAlwaysShowOnboarding;
    } catch (_) {
      _returning = false;
    }
    if (!mounted) return;

    // Parcours : ouverture (logo + slogan) → 3 pages → authentification → application.
    final reduceMotion = WidgetsBinding
        .instance.platformDispatcher.accessibilityFeatures.disableAnimations;
    if (reduceMotion) {
      _controller.value = 1;
      await Future<void>.delayed(const Duration(milliseconds: 1000));
    } else {
      _controller.duration =
          Duration(milliseconds: _returning ? 2400 : 3200);
      await _controller.forward();
      await Future<void>.delayed(const Duration(milliseconds: 350));
    }
    _go();
  }

  void _go() {
    if (_navigated || !mounted) return;
    _navigated = true;
    final Widget next =
        _returning ? const AuthScreen() : const OnboardingScreen();
    Navigator.of(context).pushReplacement(
      PageRouteBuilder<void>(
        transitionDuration: const Duration(milliseconds: 800),
        pageBuilder: (_, _, _) => next,
        transitionsBuilder: (_, animation, _, child) => FadeTransition(
          opacity: CurvedAnimation(parent: animation, curve: Curves.easeInOut),
          child: child,
        ),
      ),
    );
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final text = Theme.of(context).textTheme;
    final light = FilevaPalette.light;
    final sloganStyle = text.titleLarge?.copyWith(
      color: light.ink,
      fontSize: 21,
      fontWeight: FontWeight.w500,
    );
    final stitch = light.muted.withValues(alpha: 0.6);

    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: SystemUiOverlayStyle.dark,
      child: Scaffold(
        backgroundColor: FilevaPalette.logoCream,
        body: LayoutBuilder(
          builder: (context, constraints) {
            final h = constraints.maxHeight;
            return Semantics(
              label: 'FILÉVA – ${l10n.appSlogan}',
              child: Stack(
                children: [
                  Positioned.fill(
                    child: AnimatedBuilder(
                      animation: _glide,
                      builder: (context, child) => Transform.translate(
                        offset: Offset(0, -_rise * _glide.value),
                        child: child,
                      ),
                      child: const Center(
                        child: FilevaLogo(size: _logoSize, onLightBackground: true),
                      ),
                    ),
                  ),
                  Positioned(
                    left: 24,
                    right: 24,
                    top: h / 2 - _rise + _logoSize / 2 + 14,
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        FadeTransition(
                          opacity: _word,
                          child: Text(
                            'FILÉVA',
                            style: text.displaySmall?.copyWith(
                              color: light.ink,
                              fontSize: 32,
                              letterSpacing: 7,
                            ),
                          ),
                        ),
                        const SizedBox(height: 30),
                        StitchReveal(
                          progress: _line1,
                          stitchColor: stitch,
                          threadColor: light.ocre,
                          child: Text(
                            l10n.sloganLine1,
                            textAlign: TextAlign.center,
                            style: sloganStyle,
                          ),
                        ),
                        const SizedBox(height: 10),
                        StitchReveal(
                          progress: _line2,
                          stitchColor: stitch,
                          threadColor: light.ocre,
                          child: Text(
                            l10n.sloganLine2,
                            textAlign: TextAlign.center,
                            style: sloganStyle,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            );
          },
        ),
      ),
    );
  }
}
