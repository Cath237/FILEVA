import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

import 'package:fileva/core/widgets/fileva_logo.dart';
import 'package:fileva/l10n/app_localizations.dart';

import 'onboarding_common.dart';
import 'onboarding_painters.dart';

/// Page 1 : logo, FILÉVA, slogan, puis « Bienvenue » sur le panneau brun.
class WelcomePage extends StatelessWidget {
  const WelcomePage({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final sloganStyle = GoogleFonts.playfairDisplay(
      fontStyle: FontStyle.italic,
      fontSize: 20,
      fontWeight: FontWeight.w500,
      color: Ob.brownDeep,
      height: 1.3,
    );
    Widget goldLine() => Padding(
          padding: const EdgeInsets.only(top: 13),
          child: Container(width: 34, height: 1.6, color: Ob.gold),
        );

    return PageFrame(
      background: (inset, scale) =>
          WelcomeBackgroundPainter(inset: inset, scale: scale),
      child: Stack(
        children: [
          const Positioned(
            top: 10,
            left: 52,
            child: FilevaLogo(size: 256, onLightBackground: true),
          ),
          Positioned(
            top: 280,
            left: 0,
            right: 0,
            child: Center(
              child: Text(
                'FILÉVA',
                style: Ob.title(58).copyWith(letterSpacing: 1.5),
              ),
            ),
          ),
          Positioned(
            top: 360,
            left: 18,
            right: 18,
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                goldLine(),
                Expanded(
                  child: Column(
                    children: [
                      Text(l10n.sloganLine1, textAlign: TextAlign.center, style: sloganStyle),
                      Text(l10n.sloganLine2, textAlign: TextAlign.center, style: sloganStyle),
                    ],
                  ),
                ),
                goldLine(),
              ],
            ),
          ),
          Positioned(
            top: 566,
            left: 26,
            right: 26,
            child: Column(
              children: [
                Text(
                  l10n.onbWelcomeTitle,
                  textAlign: TextAlign.center,
                  style: GoogleFonts.playfairDisplay(
                    fontSize: 25,
                    fontWeight: FontWeight.w700,
                    color: Ob.cream,
                  ),
                ),
                const SizedBox(height: 10),
                Text(
                  l10n.onbWelcomeBody,
                  textAlign: TextAlign.center,
                  style: Ob.body(15.5, color: Ob.cream.withValues(alpha: 0.92)),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
