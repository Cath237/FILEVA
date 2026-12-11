import 'package:flutter/material.dart';

import 'package:fileva/core/theme/fileva_palette.dart';
import 'package:fileva/features/onboarding/presentation/widgets/onboarding_common.dart';
import 'package:fileva/l10n/app_localizations.dart';

class Country {
  const Country(this.flag, this.nameFr, this.nameEn, this.dial);

  final String flag;
  final String nameFr;
  final String nameEn;
  final String dial;

  String name(String languageCode) => languageCode == 'en' ? nameEn : nameFr;
}

const countries = <Country>[
  Country('🇨🇲', 'Cameroun', 'Cameroon', '+237'),
  Country('🇫🇷', 'France', 'France', '+33'),
  Country('🇸🇳', 'Sénégal', 'Senegal', '+221'),
  Country('🇨🇮', 'Côte d’Ivoire', 'Côte d’Ivoire', '+225'),
  Country('🇬🇦', 'Gabon', 'Gabon', '+241'),
  Country('🇨🇬', 'Congo', 'Congo', '+242'),
  Country('🇨🇩', 'RD Congo', 'DR Congo', '+243'),
  Country('🇧🇯', 'Bénin', 'Benin', '+229'),
  Country('🇹🇬', 'Togo', 'Togo', '+228'),
  Country('🇲🇱', 'Mali', 'Mali', '+223'),
  Country('🇧🇫', 'Burkina Faso', 'Burkina Faso', '+226'),
  Country('🇳🇬', 'Nigéria', 'Nigeria', '+234'),
  Country('🇬🇭', 'Ghana', 'Ghana', '+233'),
  Country('🇲🇦', 'Maroc', 'Morocco', '+212'),
  Country('🇧🇪', 'Belgique', 'Belgium', '+32'),
  Country('🇨🇦', 'Canada', 'Canada', '+1'),
];

/// Feuille de sélection de l'indicatif pays.
Future<Country?> showCountryPicker(BuildContext context, Country current) {
  final l10n = AppLocalizations.of(context);
  final lang = Localizations.localeOf(context).languageCode;
  return showModalBottomSheet<Country>(
    context: context,
    isScrollControlled: true,
    backgroundColor: FilevaPalette.light.surface,
    shape: const RoundedRectangleBorder(
      borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
    ),
    builder: (context) => SafeArea(
      child: ConstrainedBox(
        constraints: BoxConstraints(
          maxHeight: MediaQuery.sizeOf(context).height * 0.7,
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const SizedBox(height: 14),
            Text(l10n.countryPickerTitle, style: Ob.title(20)),
            const SizedBox(height: 8),
            Flexible(
              child: ListView(
                shrinkWrap: true,
                children: [
                  for (final c in countries)
                    ListTile(
                      leading: Text(c.flag, style: const TextStyle(fontSize: 24)),
                      title: Text(
                        c.name(lang),
                        style: Ob.body(16, weight: FontWeight.w700),
                      ),
                      trailing: Text(
                        c.dial,
                        style: Ob.body(15, weight: FontWeight.w700, color: Ob.muted),
                      ),
                      selected: c.dial == current.dial,
                      selectedTileColor: Ob.gold.withValues(alpha: 0.16),
                      onTap: () => Navigator.of(context).pop(c),
                    ),
                ],
              ),
            ),
          ],
        ),
      ),
    ),
  );
}

/// Bouton « 🇨🇲 +237 ⌄ » placé devant le champ du numéro.
class CountryChip extends StatelessWidget {
  const CountryChip({super.key, required this.country, required this.onTap});

  final Country country;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final p = FilevaPalette.of(context);
    return Material(
      color: p.surface,
      borderRadius: BorderRadius.circular(16),
      child: InkWell(
        borderRadius: BorderRadius.circular(16),
        onTap: onTap,
        child: Container(
          height: 56,
          padding: const EdgeInsets.symmetric(horizontal: 12),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(16),
            border: Border.all(color: p.muted.withValues(alpha: 0.45), width: 1.4),
          ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(country.flag, style: const TextStyle(fontSize: 22)),
              const SizedBox(width: 6),
              Text(country.dial, style: Ob.body(15, weight: FontWeight.w800)),
              Icon(Icons.keyboard_arrow_down_rounded, color: p.muted, size: 20),
            ],
          ),
        ),
      ),
    );
  }
}
