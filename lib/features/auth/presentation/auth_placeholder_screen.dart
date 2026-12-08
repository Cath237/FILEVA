import 'package:flutter/material.dart';

import 'package:fileva/l10n/app_localizations.dart';

/// Écran provisoire : sera remplacé par l'écran d'authentification.
class AuthPlaceholderScreen extends StatelessWidget {
  const AuthPlaceholderScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final text = Theme.of(context).textTheme;
    return Scaffold(
      body: SafeArea(
        child: Center(
          child: Padding(
            padding: const EdgeInsets.all(24),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(l10n.authPlaceholderTitle, style: text.headlineMedium),
                const SizedBox(height: 8),
                Text(
                  l10n.authPlaceholderBody,
                  textAlign: TextAlign.center,
                  style: text.bodyLarge,
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
