import 'package:fileva/features/calendar/domain/calendar_event.dart';

/// Événements d'exemple, répartis autour d'aujourd'hui, pour juger le visuel
/// avant le branchement des vraies commandes.
List<CalendarEvent> demoEvents(DateTime now) {
  DateTime d(int offset) => DateTime(now.year, now.month, now.day + offset);
  return [
    CalendarEvent(
      day: d(0),
      type: CalendarEventType.fitting,
      client: 'Mme Assatou',
      garment: 'Robe longue',
      time: '14:00',
    ),
    CalendarEvent(
      day: d(0),
      type: CalendarEventType.delivery,
      client: 'M. Pierre',
      garment: 'Boubou',
      time: '17:30',
    ),
    CalendarEvent(
      day: d(1),
      type: CalendarEventType.order,
      client: 'Mme Nadège',
      garment: 'Ensemble pagne',
    ),
    CalendarEvent(
      day: d(2),
      type: CalendarEventType.fitting,
      client: 'M. Samuel',
      garment: 'Costume 3 pièces',
      time: '10:30',
    ),
    CalendarEvent(
      day: d(2),
      type: CalendarEventType.fitting,
      client: 'Mlle Joëlle',
      garment: 'Robe de soirée',
      time: '15:00',
    ),
    CalendarEvent(
      day: d(3),
      type: CalendarEventType.delivery,
      client: 'Mme Carine',
      garment: 'Kaba',
      time: '11:00',
    ),
    CalendarEvent(
      day: d(5),
      type: CalendarEventType.order,
      client: 'M. Alain',
      garment: 'Chemise bazin',
    ),
    CalendarEvent(
      day: d(6),
      type: CalendarEventType.delivery,
      client: 'Mme Assatou',
      garment: 'Robe longue',
      time: '16:00',
    ),
    CalendarEvent(
      day: d(-2),
      type: CalendarEventType.delivery,
      client: 'Mme Flore',
      garment: 'Tailleur',
      time: '09:30',
    ),
    CalendarEvent(
      day: d(-4),
      type: CalendarEventType.order,
      client: 'Mme Assatou',
      garment: 'Robe longue',
    ),
    CalendarEvent(
      day: d(-5),
      type: CalendarEventType.fitting,
      client: 'M. Pierre',
      garment: 'Boubou',
      time: '13:00',
    ),
  ];
}
