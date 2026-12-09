import 'package:flutter/material.dart';

import 'package:fileva/l10n/app_localizations.dart';

import 'onboarding_common.dart';
import 'onboarding_painters.dart';

/// Page 2 : fiches de mesures personnalisables.
class MeasurePage extends StatelessWidget {
  const MeasurePage({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final rows = [
      l10n.onbMeasureRow1,
      l10n.onbMeasureRow2,
      l10n.onbMeasureRow3,
      l10n.onbMeasureRow4,
      l10n.onbMeasureRow5,
    ];

    return PageFrame(
      background: (inset, scale) => WavesBackgroundPainter(inset: inset),
      child: Stack(
        children: [
          // Titre abaissé : il reste sous la vague brune du haut.
          Positioned(
            top: 76,
            left: 24,
            right: 24,
            child: Text(
              l10n.onbMeasureTitle,
              textAlign: TextAlign.center,
              style: Ob.title(28),
            ),
          ),
          Positioned(
            top: 152,
            left: 30,
            right: 30,
            child: Text(
              l10n.onbMeasureBody,
              textAlign: TextAlign.center,
              style: Ob.body(15),
            ),
          ),
          // Photo de la robe sur son buste.
          const Positioned(
            left: 16,
            top: 214,
            width: 196,
            height: 306,
            child: PhotoFrame(asset: 'assets/images/onboarding_robe.jpg'),
          ),
          // Fiche de mesures « Robe Femme », posée sur la photo.
          Positioned(
            left: 160,
            top: 232,
            width: 184,
            child: _MeasureCard(title: l10n.onbMeasureCardTitle, rows: rows),
          ),
          Positioned(
            left: 8,
            right: 8,
            top: 552,
            child: FeatureRow(
              items: [
                (Icons.straighten_rounded, l10n.onbFeature1),
                (Icons.checkroom_rounded, l10n.onbFeature2),
                (Icons.verified_user_rounded, l10n.onbFeature3),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _MeasureCard extends StatelessWidget {
  const _MeasureCard({required this.title, required this.rows});

  final String title;
  final List<String> rows;

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: const Color(0xFFFFFAF2),
        borderRadius: BorderRadius.circular(18),
        border: Border.all(color: Ob.gold.withValues(alpha: 0.6)),
        boxShadow: const [
          BoxShadow(color: Color(0x33B9741F), blurRadius: 16, offset: Offset(0, 6)),
        ],
      ),
      child: Column(
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(12, 12, 12, 10),
            child: Row(
              children: [
                const Icon(Icons.checkroom_rounded, size: 22, color: Ob.brownDeep),
                const SizedBox(width: 10),
                Expanded(
                  child: Text(
                    title,
                    style: Ob.body(15.5, weight: FontWeight.w800, color: Ob.brownDeep),
                  ),
                ),
                const Icon(Icons.keyboard_arrow_down_rounded, size: 22, color: Ob.brownDeep),
              ],
            ),
          ),
          for (final r in rows)
            Container(
              height: 38,
              padding: const EdgeInsets.symmetric(horizontal: 10),
              decoration: BoxDecoration(
                border: Border(
                  top: BorderSide(color: Ob.gold.withValues(alpha: 0.30)),
                ),
              ),
              child: Row(
                children: [
                  Container(
                    width: 22,
                    height: 22,
                    decoration: BoxDecoration(
                      color: Ob.peach,
                      borderRadius: BorderRadius.circular(6),
                    ),
                    child: const Icon(Icons.edit_rounded, size: 13, color: Ob.brownDeep),
                  ),
                  const SizedBox(width: 8),
                  Expanded(
                    child: Text(
                      r,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: Ob.body(12.5, weight: FontWeight.w700),
                    ),
                  ),
                  Text('cm', style: Ob.body(12.5, color: Ob.muted)),
                ],
              ),
            ),
        ],
      ),
    );
  }
}
