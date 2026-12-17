enum CalendarEventType { order, fitting, delivery }

/// Événement du calendrier : commande reçue, essayage ou livraison.
class CalendarEvent {
  const CalendarEvent({
    required this.day,
    required this.type,
    required this.client,
    required this.garment,
    this.time,
  });

  /// Jour (sans heure).
  final DateTime day;
  final CalendarEventType type;
  final String client;
  final String garment;

  /// 'HH:mm' (facultatif).
  final String? time;
}
