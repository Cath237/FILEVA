import 'package:flutter/material.dart';

import 'package:fileva/core/widgets/thread_loader.dart';

/// Bouton principal (52 dp, coins 16 dp). `onPressed == null` = désactivé.
/// En chargement, le texte laisse place au fil doré qui coud.
class PrimaryButton extends StatelessWidget {
  const PrimaryButton({
    super.key,
    required this.label,
    required this.onPressed,
    this.isLoading = false,
  });

  final String label;
  final VoidCallback? onPressed;
  final bool isLoading;

  @override
  Widget build(BuildContext context) {
    final onPrimary = Theme.of(context).colorScheme.onPrimary;
    return SizedBox(
      width: double.infinity,
      height: 52,
      child: FilledButton(
        onPressed: isLoading ? null : onPressed,
        style: isLoading
            ? FilledButton.styleFrom(
                disabledBackgroundColor: Theme.of(context).colorScheme.primary,
              )
            : null,
        child: isLoading ? ThreadLoader(color: onPrimary) : Text(label),
      ),
    );
  }
}
