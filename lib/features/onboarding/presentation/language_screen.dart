import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'package:fileva/core/providers/app_providers.dart';
import 'package:fileva/core/theme/fileva_palette.dart';
import 'package:fileva/core/widgets/fileva_logo.dart';
import 'package:fileva/core/widgets/primary_button.dart';
import 'package:fileva/core/widgets/stitch_reveal.dart';
import 'package:fileva/data/local/settings_repository.dart';
import 'package:fileva/features/auth/presentation/auth_placeholder_screen.dart';
import 'package:fileva/features/onboarding/domain/app_language.dart';
import 'package:fileva/features/onboarding/presentation/widgets/language_card.dart';
import 'package:fileva/l10n/app_localizations.dart';

/// Écran de choix de la langue (cahier visuel, section 3).
class LanguageScreen extends ConsumerWidget {
  const LanguageScreen({super.key});

  Future<void> _continue(
    BuildContext context,
    WidgetRef ref,
    Locale locale,
  ) async {
    await ref
        .read(settingsRepositoryProvider)
        .setString(SettingsKeys.language, locale.languageCode);
    if (!context.mounted) return;
    Navigator.of(context).pushReplacement(
      PageRouteBuilder<void>(
        transitionDuration: const Duration(milliseconds: 500),
        pageBuilder: (_, _, _) => const AuthPlaceholderScreen(),
        transitionsBuilder: (_, animation, _, child) =>
            FadeTransition(opacity: animation, child: child),
      ),
    );
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context);
    final locale = ref.watch(localeProvider);
    final p = FilevaPalette.of(context);
    final text = Theme.of(context).textTheme;

    return Scaffold(
      body: SafeArea(
        child: Column(
          children: [
            Expanded(
              child: ListView(
                padding: const EdgeInsets.fromLTRB(24, 20, 24, 8),
                children: [
                  const Center(child: FilevaLogo(size: 112)),
                  const SizedBox(height: 8),
                  Text(
                    'FILÉVA',
                    textAlign: TextAlign.center,
                    style: text.displaySmall?.copyWith(
                      fontSize: 26,
                      letterSpacing: 7,
                    ),
                  ),
                  const SizedBox(height: 28),
                  _FadeUp(
                    child: Column(
                      children: [
                        // Titre bilingue : volontairement identique dans les deux langues.
                        Text(
                          'Choisissez votre langue',
                          textAlign: TextAlign.center,
                          style: text.headlineSmall,
                        ),
                        const SizedBox(height: 4),
                        Text(
                          'Choose your language',
                          textAlign: TextAlign.center,
                          style: text.titleMedium?.copyWith(
                            color: p.muted,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                        const SizedBox(height: 24),
                        for (final lang in supportedLanguages)
                          Padding(
                            padding: const EdgeInsets.only(bottom: 12),
                            child: LanguageCard(
                              badge: lang.badge,
                              name: lang.name,
                              subtitle: lang.subtitle,
                              selected: lang.code == locale.languageCode,
                              onTap: () => ref
                                  .read(localeProvider.notifier)
                                  .preview(Locale(lang.code)),
                            ),
                          ),
                        const SizedBox(height: 16),
                        // La phrase est cousue à l'aiguille, au-dessus du bouton.
                        Center(
                          child: _StitchedNote(text: l10n.languageChangeLaterNote),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
            Padding(
              padding: const EdgeInsets.fromLTRB(24, 8, 24, 16),
              child: PrimaryButton(
                label: l10n.continueButton,
                onPressed: () => _continue(context, ref, locale),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

/// Apparition douce : fondu + léger glissement vers le haut.
class _FadeUp extends StatelessWidget {
  const _FadeUp({required this.child});

  final Widget child;

  @override
  Widget build(BuildContext context) {
    return TweenAnimationBuilder<double>(
      tween: Tween<double>(begin: 0, end: 1),
      duration: const Duration(milliseconds: 700),
      curve: Curves.easeOutCubic,
      builder: (context, v, child) => Opacity(
        opacity: v,
        child: Transform.translate(offset: Offset(0, (1 - v) * 16), child: child),
      ),
      child: child,
    );
  }
}

/// Phrase d'information, cousue à l'aiguille (ligne de points qui se dessine).
class _StitchedNote extends StatefulWidget {
  const _StitchedNote({required this.text});

  final String text;

  @override
  State<_StitchedNote> createState() => _StitchedNoteState();
}

class _StitchedNoteState extends State<_StitchedNote>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller = AnimationController(
    vsync: this,
    duration: const Duration(milliseconds: 1700),
  );

  @override
  void initState() {
    super.initState();
    final reduceMotion =
        WidgetsBinding.instance.platformDispatcher.accessibilityFeatures.disableAnimations;
    if (reduceMotion) {
      _controller.value = 1;
    } else {
      Future<void>.delayed(const Duration(milliseconds: 800), () {
        if (mounted) _controller.forward();
      });
    }
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return StitchReveal(
      progress: _controller,
      child: Text(
        widget.text,
        textAlign: TextAlign.center,
        style: Theme.of(context).textTheme.bodySmall,
      ),
    );
  }
}
