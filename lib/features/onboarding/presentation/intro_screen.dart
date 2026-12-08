import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'package:fileva/core/providers/app_providers.dart';
import 'package:fileva/core/theme/fileva_palette.dart';
import 'package:fileva/core/widgets/fileva_logo.dart';
import 'package:fileva/core/widgets/stitch_reveal.dart';
import 'package:fileva/data/local/settings_repository.dart';
import 'package:fileva/features/auth/presentation/auth_placeholder_screen.dart';
import 'package:fileva/features/onboarding/presentation/language_screen.dart';
import 'package:fileva/l10n/app_localizations.dart';

/// Ouverture : le logo apparaît, le fond prend progressivement la teinte du
/// fond du logo (il s'y fond), puis le slogan est cousu à l'aiguille.
/// Ensuite : choix de la langue (1er lancement) ou suite du parcours.
class IntroScreen extends ConsumerStatefulWidget {
  const IntroScreen({super.key});

  @override
  ConsumerState<IntroScreen> createState() => _IntroScreenState();
}

class _IntroScreenState extends ConsumerState<IntroScreen>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller =
      AnimationController(vsync: this, duration: const Duration(milliseconds: 4400));

  late final Animation<double> _bg = CurvedAnimation(
    parent: _controller,
    curve: const Interval(0.0, 0.40, curve: Curves.easeInOut),
  );
  late final Animation<double> _logo = CurvedAnimation(
    parent: _controller,
    curve: const Interval(0.02, 0.26, curve: Curves.easeOutCubic),
  );
  late final Animation<double> _word = CurvedAnimation(
    parent: _controller,
    curve: const Interval(0.20, 0.38, curve: Curves.easeOutCubic),
  );
  late final Animation<double> _line1 = CurvedAnimation(
    parent: _controller,
    curve: const Interval(0.36, 0.64),
  );
  late final Animation<double> _line2 = CurvedAnimation(
    parent: _controller,
    curve: const Interval(0.62, 0.90),
  );

  String? _savedLanguage;
  late final Future<void> _loaded = _loadSaved();
  bool _navigated = false;

  @override
  void initState() {
    super.initState();
    unawaited(_play());
  }

  Future<void> _loadSaved() async {
    try {
      final saved =
          await ref.read(settingsRepositoryProvider).getString(SettingsKeys.language);
      if (saved != null && mounted) {
        _savedLanguage = saved;
        // Le slogan s'affiche déjà dans la langue choisie.
        ref.read(localeProvider.notifier).preview(Locale(saved));
      }
    } catch (_) {
      // Lecture impossible : on se comporte comme un premier lancement.
    }
  }

  Future<void> _play() async {
    await _loaded;
    if (!mounted) return;

    final reduceMotion =
        WidgetsBinding.instance.platformDispatcher.accessibilityFeatures.disableAnimations;
    if (reduceMotion) {
      _controller.value = 1;
      await Future<void>.delayed(const Duration(milliseconds: 1500));
    } else {
      // Lancements suivants : même séquence, plus rapide.
      if (_savedLanguage != null) {
        _controller.duration = const Duration(milliseconds: 2600);
      }
      await _controller.forward();
      await Future<void>.delayed(const Duration(milliseconds: 450));
    }
    _go();
  }

  Future<void> _skip() async {
    await _loaded;
    if (!mounted) return;
    _controller.value = 1;
    _go();
  }

  void _go() {
    if (_navigated || !mounted) return;
    _navigated = true;
    final Widget next = _savedLanguage != null
        ? const AuthPlaceholderScreen()
        : const LanguageScreen();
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
    // L'ouverture est toujours sur fond clair (le fond du logo), même en mode sombre.
    final light = FilevaPalette.light;
    final sloganStyle = text.titleLarge?.copyWith(
      color: light.ink,
      fontSize: 22,
      fontWeight: FontWeight.w500,
    );

    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: SystemUiOverlayStyle.dark,
      child: GestureDetector(
        behavior: HitTestBehavior.opaque,
        onTap: _skip,
        child: AnimatedBuilder(
          animation: _bg,
          builder: (context, child) {
            final bg = ColorTween(
              begin: Colors.white,
              end: FilevaPalette.logoCream,
            ).transform(_bg.value)!;
            return Scaffold(backgroundColor: bg, body: child);
          },
          child: SafeArea(
            child: Center(
              child: Semantics(
                label: 'FILÉVA – ${l10n.appSlogan}',
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    FadeTransition(
                      opacity: _logo,
                      child: ScaleTransition(
                        scale: Tween<double>(begin: 0.92, end: 1.0).animate(_logo),
                        child: const FilevaLogo(size: 176, onLightBackground: true),
                      ),
                    ),
                    const SizedBox(height: 14),
                    FadeTransition(
                      opacity: _word,
                      child: SlideTransition(
                        position: Tween<Offset>(
                          begin: const Offset(0, 0.25),
                          end: Offset.zero,
                        ).animate(_word),
                        child: Text(
                          'FILÉVA',
                          style: text.displaySmall?.copyWith(
                            color: light.ink,
                            fontSize: 30,
                            letterSpacing: 9,
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(height: 34),
                    StitchReveal(
                      progress: _line1,
                      stitchColor: light.muted.withValues(alpha: 0.6),
                      needleColor: light.ocre,
                      child: Text(
                        l10n.sloganLine1,
                        textAlign: TextAlign.center,
                        style: sloganStyle,
                      ),
                    ),
                    const SizedBox(height: 10),
                    StitchReveal(
                      progress: _line2,
                      stitchColor: light.muted.withValues(alpha: 0.6),
                      needleColor: light.ocre,
                      child: Text(
                        l10n.sloganLine2,
                        textAlign: TextAlign.center,
                        style: sloganStyle,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
