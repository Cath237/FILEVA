import 'package:fileva/l10n/app_localizations.dart';

String capitalize(String s) =>
    s.isEmpty ? s : s[0].toUpperCase() + s.substring(1);

DateTime dateOnly(DateTime d) => DateTime(d.year, d.month, d.day);

String monthName(AppLocalizations l10n, int month) =>
    l10n.monthNames.split(',')[month - 1];

String weekdayName(AppLocalizations l10n, int weekday) =>
    l10n.weekdayNamesLong.split(',')[weekday - 1];

/// « Mercredi 16 décembre 2026 » / « Wednesday, December 16, 2026 ».
String longDateLabel(AppLocalizations l10n, DateTime d) => l10n.dateFormatLong(
      weekdayName(l10n, d.weekday),
      d.day,
      monthName(l10n, d.month),
      d.year,
    );

/// « Décembre 2026 ».
String monthYearLabel(AppLocalizations l10n, DateTime d) =>
    '${capitalize(monthName(l10n, d.month))} ${d.year}';
