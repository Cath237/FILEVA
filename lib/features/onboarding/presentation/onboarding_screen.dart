import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'package:fileva/core/providers/app_providers.dart';
import 'package:fileva/data/local/settings_repository.dart';
import 'package:fileva/features/auth/presentation/auth_placeholder_screen.dart';
import 'package:fileva/features/onboarding/presentation/widgets/measure_page.dart';
import 'package:fileva/features/onboarding/presentation/widgets/onboarding_common.dart';
import 'package:fileva/features/onboarding/presentation/widgets/plan_page.dart';
import 'package:fileva/features/onboarding/presentation/widgets/welcome_page.dart';
import 'package:fileva/l10n/app_localizations.dart';

/// Les 3 pages d'accueil (maquette) : Bienvenue, Mesures, Organisation.
/// La langue est celle de l'appareil ; aucun écran de choix.
class OnboardingScreen extends ConsumerStatefulWidget {
  const OnboardingScreen({super.key});

  @override
  ConsumerState<OnboardingScreen> createState() => _OnboardingScreenState();
}

class _OnboardingScreenState extends ConsumerState<OnboardingScreen> {
  static const int _count = 3;

  final PageController _pages = PageController();
  int _index = 0;

  @override
  void dispose() {
    _pages.dispose();
    super.dispose();
  }

  void _next() {
    HapticFeedback.selectionClick();
    if (_index < _count - 1) {
      _pages.nextPage(
        duration: const Duration(milliseconds: 380),
        curve: Curves.easeOutCubic,
      );
    } else {
      _finish();
    }
  }

  Future<void> _finish() async {
    await ref
        .read(settingsRepositoryProvider)
        .setString(SettingsKeys.onboardingDone, 'true');
    if (!mounted) return;
    Navigator.of(context).pushReplacement(
      PageRouteBuilder<void>(
        transitionDuration: const Duration(milliseconds: 600),
        pageBuilder: (_, _, _) => const AuthPlaceholderScreen(),
        transitionsBuilder: (_, animation, _, child) =>
            FadeTransition(opacity: animation, child: child),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final bottomInset = MediaQuery.paddingOf(context).bottom;
    final last = _index == _count - 1;

    return PopScope(
      canPop: _index == 0,
      onPopInvokedWithResult: (didPop, _) {
        if (!didPop) {
          _pages.previousPage(
            duration: const Duration(milliseconds: 300),
            curve: Curves.easeOutCubic,
          );
        }
      },
      child: AnnotatedRegion<SystemUiOverlayStyle>(
        value: _index == 0 ? SystemUiOverlayStyle.dark : SystemUiOverlayStyle.light,
        child: Scaffold(
          backgroundColor: Ob.cream,
          body: Stack(
            children: [
              PageView(
                controller: _pages,
                onPageChanged: (i) => setState(() => _index = i),
                children: const [WelcomePage(), MeasurePage(), PlanPage()],
              ),
              Positioned(
                left: 0,
                right: 0,
                bottom: 0,
                child: AnimatedBuilder(
                  animation: _pages,
                  builder: (context, _) {
                    final page = (_pages.hasClients && _pages.position.haveDimensions)
                        ? (_pages.page ?? 0.0)
                        : 0.0;
                    final t = page.clamp(0.0, 1.0).toDouble();
                    final btnBg = Color.lerp(Ob.gold, Ob.brown, t)!;
                    final btnFg = Color.lerp(Ob.ink, Ob.cream, t)!;
                    final ring = Color.lerp(Ob.cream, Ob.gold, t)!;

                    return Padding(
                      padding: EdgeInsets.fromLTRB(28, 0, 28, bottomInset + 20),
                      child: Column(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              for (var i = 0; i < _count; i++)
                                AnimatedContainer(
                                  duration: const Duration(milliseconds: 250),
                                  margin: const EdgeInsets.symmetric(horizontal: 6),
                                  width: 12,
                                  height: 12,
                                  decoration: BoxDecoration(
                                    shape: BoxShape.circle,
                                    color: page.round() == i ? Ob.gold : Colors.transparent,
                                    border: Border.all(
                                      color: page.round() == i ? Ob.gold : ring,
                                      width: 1.6,
                                    ),
                                  ),
                                ),
                            ],
                          ),
                          const SizedBox(height: 18),
                          Semantics(
                            button: true,
                            child: Material(
                              color: btnBg,
                              elevation: 4,
                              shadowColor: Colors.black45,
                              borderRadius: BorderRadius.circular(28),
                              child: InkWell(
                                borderRadius: BorderRadius.circular(28),
                                onTap: _next,
                                child: SizedBox(
                                  height: 56,
                                  width: double.infinity,
                                  child: Row(
                                    mainAxisAlignment: MainAxisAlignment.center,
                                    children: [
                                      Text(
                                        last ? l10n.onbStart : l10n.onbNext,
                                        style: Ob.body(
                                          17,
                                          weight: FontWeight.w800,
                                          color: btnFg,
                                        ),
                                      ),
                                      const SizedBox(width: 10),
                                      Icon(
                                        last
                                            ? Icons.rocket_launch_rounded
                                            : Icons.arrow_forward_rounded,
                                        size: 20,
                                        color: last ? Ob.gold : btnFg,
                                      ),
                                    ],
                                  ),
                                ),
                              ),
                            ),
                          ),
                        ],
                      ),
                    );
                  },
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
