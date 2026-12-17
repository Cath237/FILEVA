import 'package:flutter/material.dart';

import 'package:fileva/core/utils/date_labels.dart';
import 'package:fileva/core/widgets/stitched_border_card.dart';
import 'package:fileva/features/calendar/domain/calendar_event.dart';
import 'package:fileva/features/calendar/presentation/calendar_style.dart';
import 'package:fileva/features/onboarding/presentation/widgets/onboarding_common.dart';
import 'package:fileva/l10n/app_localizations.dart';

/// Trois cartes de chiffres : aujourd'hui, cette semaine, à livrer.
class CalendarStatsRow extends StatelessWidget {
  const CalendarStatsRow({
    super.key,
    required this.today,
    required this.week,
    required this.deliveries,
  });

  final int today;
  final int week;
  final int deliveries;

  Widget _stat(BuildContext context, IconData icon, Color color, int value, String label) {
    return Expanded(
      child: Container(
        padding: const EdgeInsets.fromLTRB(12, 12, 10, 12),
        decoration: BoxDecoration(
          color: const Color(0xFFFFFAF2),
          borderRadius: BorderRadius.circular(18),
          border: Border.all(color: color.withValues(alpha: 0.45)),
          boxShadow: [
            BoxShadow(color: color.withValues(alpha: 0.16), blurRadius: 10, offset: const Offset(0, 4)),
          ],
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              width: 32,
              height: 32,
              decoration: BoxDecoration(
                color: color.withValues(alpha: 0.16),
                shape: BoxShape.circle,
              ),
              child: Icon(icon, size: 18, color: color),
            ),
            const SizedBox(height: 8),
            TweenAnimationBuilder<double>(
              tween: Tween<double>(begin: 0, end: value.toDouble()),
              duration: const Duration(milliseconds: 700),
              curve: Curves.easeOutCubic,
              builder: (context, v, _) =>
                  Text('${v.round()}', style: Ob.title(26, color: Ob.brownDeep)),
            ),
            Text(
              label,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: Ob.body(12, weight: FontWeight.w700, color: Ob.muted, height: 1.15),
            ),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    return Row(
      children: [
        _stat(context, Icons.today_rounded, CalendarEventType.fitting.color, today, l10n.calStatToday),
        const SizedBox(width: 10),
        _stat(context, Icons.date_range_rounded, CalendarEventType.order.color, week, l10n.calStatWeek),
        const SizedBox(width: 10),
        _stat(context, Icons.local_shipping_rounded, CalendarEventType.delivery.color, deliveries, l10n.calStatDeliveries),
      ],
    );
  }
}

/// Grille du mois : en-tête brun avec flèches, jours, pastilles d'événements.
class MonthCard extends StatelessWidget {
  const MonthCard({
    super.key,
    required this.month,
    required this.selected,
    required this.today,
    required this.byDay,
    required this.onPrev,
    required this.onNext,
    required this.onSelect,
  });

  final DateTime month;
  final DateTime selected;
  final DateTime today;
  final Map<DateTime, List<CalendarEvent>> byDay;
  final VoidCallback onPrev;
  final VoidCallback onNext;
  final ValueChanged<DateTime> onSelect;

  Widget _dayCell(DateTime? day) {
    if (day == null) return const Expanded(child: SizedBox(height: 50));
    final isSelected = day == selected;
    final isToday = day == today;
    final types = <CalendarEventType>{
      for (final e in byDay[day] ?? const <CalendarEvent>[]) e.type,
    }.toList()
      ..sort((a, b) => a.index.compareTo(b.index));

    return Expanded(
      child: GestureDetector(
        behavior: HitTestBehavior.opaque,
        onTap: () => onSelect(day),
        child: SizedBox(
          height: 50,
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              AnimatedContainer(
                duration: const Duration(milliseconds: 220),
                curve: Curves.easeOutCubic,
                width: 36,
                height: 36,
                alignment: Alignment.center,
                decoration: BoxDecoration(
                  color: isSelected ? Ob.brown : const Color(0xFFFFF6EA),
                  borderRadius: BorderRadius.circular(11),
                  border: isToday && !isSelected ? Border.all(color: Ob.gold, width: 2) : null,
                  boxShadow: isSelected
                      ? [BoxShadow(color: Ob.gold.withValues(alpha: 0.55), blurRadius: 10)]
                      : const [BoxShadow(color: Color(0x1F5E331E), blurRadius: 3, offset: Offset(0, 1.5))],
                ),
                child: Text(
                  '${day.day}',
                  style: Ob.body(
                    14,
                    weight: FontWeight.w800,
                    color: isSelected ? Ob.cream : Ob.ink,
                    height: 1.1,
                  ),
                ),
              ),
              const SizedBox(height: 3),
              SizedBox(
                height: 5,
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    for (final t in types)
                      Container(
                        width: 5,
                        height: 5,
                        margin: const EdgeInsets.symmetric(horizontal: 1.2),
                        decoration: BoxDecoration(color: t.color, shape: BoxShape.circle),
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

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final weekdays = l10n.calendarWeekdays.split(',');

    final first = DateTime(month.year, month.month, 1);
    final blanks = first.weekday - 1;
    final daysInMonth = DateTime(month.year, month.month + 1, 0).day;
    final rows = ((blanks + daysInMonth) / 7).ceil();

    return Container(
      decoration: BoxDecoration(
        color: const Color(0xFFFFFAF2),
        borderRadius: BorderRadius.circular(22),
        border: Border.all(color: Ob.gold.withValues(alpha: 0.45)),
        boxShadow: const [
          BoxShadow(color: Color(0x33B9741F), blurRadius: 16, offset: Offset(0, 6)),
        ],
      ),
      child: Column(
        children: [
          Container(
            height: 52,
            padding: const EdgeInsets.symmetric(horizontal: 6),
            decoration: const BoxDecoration(
              gradient: LinearGradient(colors: [Ob.brownDeep, Ob.brown]),
              borderRadius: BorderRadius.vertical(top: Radius.circular(22)),
            ),
            child: Row(
              children: [
                IconButton(
                  onPressed: onPrev,
                  icon: const Icon(Icons.chevron_left_rounded, color: Ob.cream, size: 28),
                ),
                Expanded(
                  child: AnimatedSwitcher(
                    duration: const Duration(milliseconds: 220),
                    child: Text(
                      monthYearLabel(l10n, month),
                      key: ValueKey(month),
                      textAlign: TextAlign.center,
                      style: Ob.title(19, color: Ob.cream),
                    ),
                  ),
                ),
                IconButton(
                  onPressed: onNext,
                  icon: const Icon(Icons.chevron_right_rounded, color: Ob.cream, size: 28),
                ),
              ],
            ),
          ),
          Padding(
            padding: const EdgeInsets.fromLTRB(8, 10, 8, 8),
            child: Column(
              children: [
                Row(
                  children: [
                    for (final w in weekdays)
                      Expanded(
                        child: Text(
                          w,
                          textAlign: TextAlign.center,
                          style: Ob.body(11.5, weight: FontWeight.w800, color: Ob.brownDeep),
                        ),
                      ),
                  ],
                ),
                const SizedBox(height: 4),
                AnimatedSwitcher(
                  duration: const Duration(milliseconds: 260),
                  transitionBuilder: (child, animation) => FadeTransition(
                    opacity: animation,
                    child: SlideTransition(
                      position: Tween<Offset>(
                        begin: const Offset(0.04, 0),
                        end: Offset.zero,
                      ).animate(animation),
                      child: child,
                    ),
                  ),
                  child: Column(
                    key: ValueKey(month),
                    children: [
                      for (var r = 0; r < rows; r++)
                        Row(
                          children: [
                            for (var c = 0; c < 7; c++)
                              _dayCell(() {
                                final n = r * 7 + c - blanks + 1;
                                if (n < 1 || n > daysInMonth) return null;
                                return DateTime(month.year, month.month, n);
                              }()),
                          ],
                        ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

/// Légende : commande, essayage, livraison.
class CalendarLegend extends StatelessWidget {
  const CalendarLegend({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    Widget item(CalendarEventType t) => Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              width: 9,
              height: 9,
              decoration: BoxDecoration(color: t.color, shape: BoxShape.circle),
            ),
            const SizedBox(width: 6),
            Text(t.label(l10n), style: Ob.body(12.5, weight: FontWeight.w700, color: Ob.muted)),
          ],
        );
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        item(CalendarEventType.order),
        const SizedBox(width: 18),
        item(CalendarEventType.fitting),
        const SizedBox(width: 18),
        item(CalendarEventType.delivery),
      ],
    );
  }
}

/// Carte d'un événement : liseré de couleur, pastille, textes, heure.
class EventCard extends StatelessWidget {
  const EventCard({super.key, required this.event});

  final CalendarEvent event;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final color = event.type.color;
    return Container(
      margin: const EdgeInsets.only(bottom: 10),
      decoration: BoxDecoration(
        gradient: const LinearGradient(colors: [Color(0xFFFFF9F0), Color(0xFFFCE9D0)]),
        borderRadius: BorderRadius.circular(18),
        border: Border.all(color: Ob.gold.withValues(alpha: 0.45)),
        boxShadow: const [
          BoxShadow(color: Color(0x26B9741F), blurRadius: 9, offset: Offset(0, 3)),
        ],
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(18),
        child: IntrinsicHeight(
          child: Row(
            children: [
              Container(width: 6, color: color),
              Expanded(
                child: Padding(
                  padding: const EdgeInsets.fromLTRB(12, 12, 12, 12),
                  child: Row(
                    children: [
                      Container(
                        width: 42,
                        height: 42,
                        decoration: BoxDecoration(
                          color: color.withValues(alpha: 0.16),
                          shape: BoxShape.circle,
                        ),
                        child: Icon(event.type.icon, size: 22, color: color),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              event.type.label(l10n),
                              style: Ob.body(15, weight: FontWeight.w800, color: Ob.brownDeep, height: 1.15),
                            ),
                            const SizedBox(height: 2),
                            Text(
                              '${event.client} – ${event.garment}',
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                              style: Ob.body(13, color: Ob.muted, height: 1.2),
                            ),
                          ],
                        ),
                      ),
                      if (event.time != null)
                        Container(
                          padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
                          decoration: BoxDecoration(
                            color: Ob.brown,
                            borderRadius: BorderRadius.circular(12),
                          ),
                          child: Text(
                            event.time!,
                            style: Ob.body(12.5, weight: FontWeight.w800, color: Ob.cream, height: 1.1),
                          ),
                        ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

/// Jour sans événement : carte aux bords cousus.
class EmptyDay extends StatelessWidget {
  const EmptyDay({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    return StitchedBorderCard(
      radius: 20,
      borderColor: Ob.gold,
      fillColor: const Color(0xFFFFF6EA),
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 22),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          const IconBadge(icon: Icons.event_available_rounded, size: 56),
          const SizedBox(height: 12),
          Text(l10n.calNoEvents, textAlign: TextAlign.center, style: Ob.title(17)),
          const SizedBox(height: 6),
          Text(
            l10n.calNoEventsHint,
            textAlign: TextAlign.center,
            style: Ob.body(13.5, color: Ob.muted),
          ),
        ],
      ),
    );
  }
}
