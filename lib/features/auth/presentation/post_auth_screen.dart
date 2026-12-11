import 'package:flutter/material.dart';

import 'package:fileva/core/widgets/fileva_logo.dart';
import 'package:fileva/core/widgets/light_scope.dart';
import 'package:fileva/features/onboarding/presentation/widgets/onboarding_common.dart';
import 'package:fileva/l10n/app_localizations.dart';

/// Écran provisoire affiché une fois connecté : la configuration du profil
/// de l'atelier le remplacera.
class PostAuthScreen extends StatelessWidget {
  const PostAuthScreen({super.key});

  @override
  Widget build(BuildContext context) => LightScope(
        child: Builder(builder: _buildBody),
      );

  Widget _buildBody(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    return Scaffold(
      backgroundColor: Ob.cream,
      body: SafeArea(
        child: Center(
          child: Padding(
            padding: const EdgeInsets.all(28),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                const FilevaLogo(size: 150, onLightBackground: true, hero: false),
                const SizedBox(height: 18),
                Text(l10n.postAuthTitle, style: Ob.title(28)),
                const SizedBox(height: 10),
                Text(
                  l10n.postAuthBody,
                  textAlign: TextAlign.center,
                  style: Ob.body(15.5, color: Ob.muted),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
