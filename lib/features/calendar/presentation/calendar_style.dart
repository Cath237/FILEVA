import 'package:flutter/material.dart';

import 'package:fileva/features/calendar/domain/calendar_event.dart';
import 'package:fileva/l10n/app_localizations.dart';

/// Couleur, pictogramme et libellé de chaque type d'événement
/// (commande = vert, essayage = or, livraison = corail).
extension CalendarEventTypeStyle on CalendarEventType {
  Color get color {
    switch (this) {
      case CalendarEventType.order:
        return const Color(0xFF3E9B5B);
      case CalendarEventType.fitting:
        return const Color(0xFFE5A02A);
      case CalendarEventType.delivery:
        return const Color(0xFFD9573F);
    }
  }

  IconData get icon {
    switch (this) {
      case CalendarEventType.order:
        return Icons.receipt_long_rounded;
      case CalendarEventType.fitting:
        return Icons.checkroom_rounded;
      case CalendarEventType.delivery:
        return Icons.local_shipping_rounded;
    }
  }

  String label(AppLocalizations l10n) {
    switch (this) {
      case CalendarEventType.order:
        return l10n.eventTypeOrder;
      case CalendarEventType.fitting:
        return l10n.eventTypeFitting;
      case CalendarEventType.delivery:
        return l10n.eventTypeDelivery;
    }
  }
}
