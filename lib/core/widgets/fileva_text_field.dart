import 'package:flutter/material.dart';

import 'package:fileva/core/theme/fileva_palette.dart';

/// Libellé placé au-dessus d'un champ (toujours lisible, jamais coupé).
class FieldLabel extends StatelessWidget {
  const FieldLabel(this.text, {super.key, this.isError = false});

  final String text;
  final bool isError;

  @override
  Widget build(BuildContext context) {
    final p = FilevaPalette.of(context);
    return Padding(
      padding: const EdgeInsets.only(left: 4, bottom: 6),
      child: Text(
        text,
        style: Theme.of(context).textTheme.bodyMedium?.copyWith(
              fontSize: 14,
              fontWeight: FontWeight.w800,
              color: isError ? p.coral : p.ink,
            ),
      ),
    );
  }
}

/// Champ de saisie FILÉVA : libellé au-dessus, exemple grisé dans le champ,
/// fond blanc, bordure dorée au focus, erreur corail avec icône sous le champ.
class FilevaTextField extends StatelessWidget {
  const FilevaTextField({
    super.key,
    required this.controller,
    this.label,
    this.hint,
    this.icon,
    this.keyboardType,
    this.textInputAction,
    this.autofillHints,
    this.obscure = false,
    this.suffix,
    this.errorText,
    this.enabled = true,
    this.onChanged,
    this.onSubmitted,
  });

  final TextEditingController controller;

  /// Libellé affiché au-dessus du champ (null = pas de libellé).
  final String? label;

  /// Exemple affiché en gris dans le champ vide.
  final String? hint;
  final IconData? icon;
  final TextInputType? keyboardType;
  final TextInputAction? textInputAction;
  final Iterable<String>? autofillHints;
  final bool obscure;
  final Widget? suffix;
  final String? errorText;
  final bool enabled;
  final ValueChanged<String>? onChanged;
  final ValueChanged<String>? onSubmitted;

  @override
  Widget build(BuildContext context) {
    final p = FilevaPalette.of(context);
    final hasError = errorText != null;
    OutlineInputBorder border(Color c, double w) => OutlineInputBorder(
          borderRadius: BorderRadius.circular(16),
          borderSide: BorderSide(color: c, width: w),
        );
    final normal = hasError ? p.coral : p.muted.withValues(alpha: 0.55);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisSize: MainAxisSize.min,
      children: [
        if (label != null) FieldLabel(label!, isError: hasError),
        TextField(
          controller: controller,
          enabled: enabled,
          obscureText: obscure,
          keyboardType: keyboardType,
          textInputAction: textInputAction,
          autofillHints: autofillHints,
          onChanged: onChanged,
          onSubmitted: onSubmitted,
          cursorColor: p.ocre,
          // Garde le champ actif bien au-dessus du clavier.
          scrollPadding: const EdgeInsets.fromLTRB(20, 20, 20, 150),
          style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                fontWeight: FontWeight.w600,
                color: p.ink,
              ),
          decoration: InputDecoration(
            hintText: hint,
            hintStyle: Theme.of(context).textTheme.bodyLarge?.copyWith(
                  color: p.muted.withValues(alpha: 0.65),
                  fontWeight: FontWeight.w500,
                ),
            prefixIcon: icon == null ? null : Icon(icon, color: p.muted, size: 22),
            suffixIcon: suffix,
            filled: true,
            fillColor: Colors.white,
            contentPadding:
                const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
            enabledBorder: border(normal, 1.5),
            disabledBorder: border(p.muted.withValues(alpha: 0.25), 1.2),
            focusedBorder: border(hasError ? p.coral : p.ocre, 2.2),
            border: border(normal, 1.5),
          ),
        ),
        AnimatedSize(
          duration: const Duration(milliseconds: 180),
          alignment: Alignment.topCenter,
          child: hasError
              ? Padding(
                  padding: const EdgeInsets.fromLTRB(6, 6, 6, 0),
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Icon(Icons.error_outline_rounded, size: 16, color: p.coral),
                      const SizedBox(width: 6),
                      Expanded(
                        child: Text(
                          errorText!,
                          style: Theme.of(context).textTheme.bodySmall?.copyWith(
                                color: p.coral,
                                fontWeight: FontWeight.w700,
                                height: 1.25,
                              ),
                        ),
                      ),
                    ],
                  ),
                )
              : const SizedBox(width: double.infinity),
        ),
      ],
    );
  }
}
