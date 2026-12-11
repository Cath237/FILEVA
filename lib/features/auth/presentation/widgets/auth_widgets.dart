import 'package:flutter/material.dart';

import 'package:fileva/core/theme/fileva_palette.dart';
import 'package:fileva/core/widgets/stitched_divider.dart';
import 'package:fileva/features/onboarding/presentation/widgets/onboarding_common.dart';

/// Onglets Connexion / Créer un compte, soulignés par un fil doré qui glisse.
class AuthTabs extends StatelessWidget {
  const AuthTabs({
    super.key,
    required this.index,
    required this.onChanged,
    required this.labels,
  });

  final int index;
  final ValueChanged<int> onChanged;
  final List<String> labels;

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, c) {
        final half = c.maxWidth / 2;
        Widget tab(int i) => InkWell(
              onTap: () => onChanged(i),
              child: Padding(
                padding: const EdgeInsets.symmetric(vertical: 12),
                child: Center(
                  child: AnimatedDefaultTextStyle(
                    duration: const Duration(milliseconds: 200),
                    style: Ob.body(
                      16,
                      weight: index == i ? FontWeight.w800 : FontWeight.w600,
                      color: index == i ? Ob.brownDeep : Ob.muted,
                    ),
                    child: Text(labels[i]),
                  ),
                ),
              ),
            );
        return Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Row(children: [Expanded(child: tab(0)), Expanded(child: tab(1))]),
            SizedBox(
              height: 4,
              child: Stack(
                children: [
                  const Positioned.fill(child: Center(child: StitchedDivider())),
                  AnimatedPositioned(
                    duration: const Duration(milliseconds: 280),
                    curve: Curves.easeOutCubic,
                    left: index * half,
                    width: half,
                    top: 0,
                    bottom: 0,
                    child: Container(
                      decoration: BoxDecoration(
                        color: Ob.gold,
                        borderRadius: BorderRadius.circular(2),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ],
        );
      },
    );
  }
}

/// Pastilles « Téléphone / Email ».
class MethodPills extends StatelessWidget {
  const MethodPills({
    super.key,
    required this.index,
    required this.onChanged,
    required this.phoneLabel,
    required this.emailLabel,
  });

  final int index;
  final ValueChanged<int> onChanged;
  final String phoneLabel;
  final String emailLabel;

  @override
  Widget build(BuildContext context) {
    Widget pill(int i, IconData icon, String label) {
      final selected = index == i;
      return Expanded(
        child: GestureDetector(
          onTap: () => onChanged(i),
          child: AnimatedContainer(
            duration: const Duration(milliseconds: 220),
            height: 44,
            decoration: BoxDecoration(
              color: selected ? Ob.brown : Colors.transparent,
              borderRadius: BorderRadius.circular(22),
              border: Border.all(
                color: selected ? Ob.brown : Ob.muted.withValues(alpha: 0.5),
                width: 1.4,
              ),
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(icon, size: 18, color: selected ? Ob.cream : Ob.muted),
                const SizedBox(width: 8),
                Text(
                  label,
                  style: Ob.body(
                    14.5,
                    weight: FontWeight.w800,
                    color: selected ? Ob.cream : Ob.muted,
                  ),
                ),
              ],
            ),
          ),
        ),
      );
    }

    return Row(
      children: [
        pill(0, Icons.phone_android_rounded, phoneLabel),
        const SizedBox(width: 10),
        pill(1, Icons.mail_outline_rounded, emailLabel),
      ],
    );
  }
}

/// Fil de robustesse du mot de passe : plus il est solide, plus le fil est long.
class PasswordStrength extends StatelessWidget {
  const PasswordStrength({
    super.key,
    required this.password,
    required this.weak,
    required this.medium,
    required this.strong,
  });

  final String password;
  final String weak;
  final String medium;
  final String strong;

  static int score(String p) {
    if (p.length < 8) return p.isEmpty ? 0 : 1;
    final hasLetter = RegExp(r'[A-Za-z]').hasMatch(p);
    final hasDigit = RegExp(r'\d').hasMatch(p);
    final hasOther = RegExp(r'[^A-Za-z\d]').hasMatch(p) ||
        (RegExp(r'[a-z]').hasMatch(p) && RegExp(r'[A-Z]').hasMatch(p));
    if (hasLetter && hasDigit && hasOther && p.length >= 10) return 3;
    if (hasLetter && hasDigit) return 2;
    return 1;
  }

  @override
  Widget build(BuildContext context) {
    final p = FilevaPalette.of(context);
    final s = score(password);
    final color = s <= 1 ? p.coral : (s == 2 ? p.ocre : const Color(0xFF3E9B5B));
    final label = s <= 1 ? weak : (s == 2 ? medium : strong);
    return Row(
      children: [
        Expanded(
          child: Container(
            height: 5,
            alignment: Alignment.centerLeft,
            decoration: BoxDecoration(
              color: p.muted.withValues(alpha: 0.18),
              borderRadius: BorderRadius.circular(3),
            ),
            child: AnimatedFractionallySizedBox(
              duration: const Duration(milliseconds: 260),
              curve: Curves.easeOutCubic,
              widthFactor: s / 3,
              child: Container(
                decoration: BoxDecoration(
                  color: color,
                  borderRadius: BorderRadius.circular(3),
                ),
              ),
            ),
          ),
        ),
        const SizedBox(width: 10),
        SizedBox(
          width: 52,
          child: Text(
            password.isEmpty ? '' : label,
            style: Ob.body(12.5, weight: FontWeight.w800, color: color),
          ),
        ),
      ],
    );
  }
}

/// Bouton « Continuer avec Google » (le « G » sera remplacé par le logo officiel).
class GoogleButton extends StatelessWidget {
  const GoogleButton({super.key, required this.label, required this.onPressed});

  final String label;
  final VoidCallback? onPressed;

  @override
  Widget build(BuildContext context) {
    final enabled = onPressed != null;
    return Opacity(
      opacity: enabled ? 1 : 0.5,
      child: Material(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        child: InkWell(
          borderRadius: BorderRadius.circular(16),
          onTap: onPressed,
          child: Container(
            height: 52,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(16),
              border: Border.all(color: Ob.muted.withValues(alpha: 0.45), width: 1.4),
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                ShaderMask(
                  blendMode: BlendMode.srcIn,
                  shaderCallback: (r) => const SweepGradient(
                    colors: [
                      Color(0xFF4285F4),
                      Color(0xFF34A853),
                      Color(0xFFFBBC05),
                      Color(0xFFEA4335),
                      Color(0xFF4285F4),
                    ],
                  ).createShader(r),
                  child: Text(
                    'G',
                    style: Ob.body(24, weight: FontWeight.w900, height: 1),
                  ),
                ),
                const SizedBox(width: 12),
                Text(label, style: Ob.body(15.5, weight: FontWeight.w800)),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

/// Séparateur « ——— ou ——— » en points de couture.
class OrDivider extends StatelessWidget {
  const OrDivider({super.key, required this.label});

  final String label;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        const Expanded(child: StitchedDivider()),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 12),
          child: Text(label, style: Ob.body(13.5, weight: FontWeight.w700, color: Ob.muted)),
        ),
        const Expanded(child: StitchedDivider()),
      ],
    );
  }
}

/// Bandeau « hors ligne ».
class OfflineBanner extends StatelessWidget {
  const OfflineBanner({super.key, required this.text});

  final String text;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: Ob.gold.withValues(alpha: 0.22),
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: Ob.gold.withValues(alpha: 0.8)),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Icon(Icons.wifi_off_rounded, size: 20, color: Ob.brownDeep),
          const SizedBox(width: 10),
          Expanded(
            child: Text(
              text,
              style: Ob.body(13, weight: FontWeight.w700, color: Ob.brownDeep, height: 1.3),
            ),
          ),
        ],
      ),
    );
  }
}
