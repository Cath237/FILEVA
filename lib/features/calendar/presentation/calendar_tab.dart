import 'package:flutter/material.dart';

import 'package:fileva/core/utils/date_labels.dart';
import 'package:fileva/features/calendar/data/demo_events.dart';
import 'package:fileva/features/calendar/domain/calendar_event.dart';
import 'package:fileva/features/calendar/presentation/calendar_widgets.dart';
import 'package:fileva/features/onboarding/presentation/widgets/onboarding_common.dart';
import 'package:fileva/l10n/app_localizations.dart';

/// Onglet Calendrier : chiffres clés, grille du mois, événements du jour.
/// Les événements sont des données d'exemple pour l'instant.
class CalendarTab extends StatefulWidget {
  const CalendarTab({super.key});

  @override
  State<CalendarTab> createState() => _CalendarTabState();
}

class _CalendarTabState extends State<CalendarTab> {
  late final DateTime _today = dateOnly(DateTime.now());
  late DateTime _month = DateTime(_today.year, _today.month);
  late DateTime _selected = _today;

  late final List<CalendarEvent> _events = demoEvents(DateTime.now());
  late final Map<DateTime, List<CalendarEvent>> _byDay = () {
    final m = <DateTime, List<CalendarEvent>>{};
    for (final e in _events) {
      (m[e.day] ??= []).add(e);
    }
    for (final list in m.values) {
      list.sort((a, b) => (a.time ?? '99:99').compareTo(b.time ?? '99:99'));
    }
    return m;
  }();

  int get _todayCount => _byDay[_today]?.length ?? 0;

  int get _weekCount {
    final start = DateTime(_today.year, _today.month, _today.day - (_today.weekday - 1));
    var n = 0;
    for (var i = 0; i < 7; i++) {
      n += _byDay[DateTime(start.year, start.month, start.day + i)]?.length ?? 0;
    }
    return n;
  }

  int get _deliveriesCount => _events
      .where((e) => e.type == CalendarEventType.delivery && !e.day.isBefore(_today))
      .length;

  void _changeMonth(int delta) {
    setState(() {
      _month = DateTime(_month.year, _month.month + delta);
      // Le jour sélectionné suit le mois affiché.
      final lastDay = DateTime(_month.year, _month.month + 1, 0).day;
      _selected = DateTime(
        _month.year,
        _month.month,
        _selected.day > lastDay ? lastDay : _selected.day,
      );
    });
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final dayEvents = _byDay[_selected] ?? const <CalendarEvent>[];

    return Stack(
      children: [
        ListView(
          padding: const EdgeInsets.fromLTRB(16, 4, 16, 104),
          children: [
            CalendarStatsRow(
              today: _todayCount,
              week: _weekCount,
              deliveries: _deliveriesCount,
            ),
            const SizedBox(height: 16),
            MonthCard(
              month: _month,
              selected: _selected,
              today: _today,
              byDay: _byDay,
              onPrev: () => _changeMonth(-1),
              onNext: () => _changeMonth(1),
              onSelect: (d) => setState(() => _selected = d),
            ),
            const SizedBox(height: 12),
            const CalendarLegend(),
            const SizedBox(height: 20),
            Row(
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(longDateLabel(l10n, _selected), style: Ob.title(19)),
                      const SizedBox(height: 2),
                      Text(
                        l10n.calEventsCount(dayEvents.length),
                        style: Ob.body(13.5, weight: FontWeight.w700, color: Ob.muted),
                      ),
                    ],
                  ),
                ),
                if (_selected == _today)
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 5),
                    decoration: BoxDecoration(
                      color: Ob.brown,
                      borderRadius: BorderRadius.circular(14),
                    ),
                    child: Text(
                      l10n.onbToday,
                      style: Ob.body(12.5, weight: FontWeight.w800, color: Ob.cream, height: 1.1),
                    ),
                  ),
              ],
            ),
            const SizedBox(height: 12),
            AnimatedSwitcher(
              duration: const Duration(milliseconds: 260),
              transitionBuilder: (child, animation) => FadeTransition(
                opacity: animation,
                child: SlideTransition(
                  position: Tween<Offset>(
                    begin: const Offset(0, 0.04),
                    end: Offset.zero,
                  ).animate(animation),
                  child: child,
                ),
              ),
              child: Column(
                key: ValueKey(_selected),
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: dayEvents.isEmpty
                    ? const [EmptyDay()]
                    : [for (final e in dayEvents) EventCard(event: e)],
              ),
            ),
            const SizedBox(height: 10),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                const Icon(Icons.info_outline_rounded, size: 15, color: Ob.muted),
                const SizedBox(width: 6),
                Flexible(
                  child: Text(
                    l10n.calDemoBadge,
                    textAlign: TextAlign.center,
                    style: Ob.body(12, color: Ob.muted, height: 1.25),
                  ),
                ),
              ],
            ),
          ],
        ),
        Positioned(
          right: 16,
          bottom: 16,
          child: FloatingActionButton.extended(
            onPressed: () => ScaffoldMessenger.of(context)
              ..hideCurrentSnackBar()
              ..showSnackBar(
                SnackBar(
                  content: Text(l10n.calSoon),
                  behavior: SnackBarBehavior.floating,
                ),
              ),
            backgroundColor: Ob.gold,
            foregroundColor: Ob.brownDeep,
            elevation: 4,
            icon: const Icon(Icons.add_rounded),
            label: Text(
              l10n.calNewOrder,
              style: Ob.body(15, weight: FontWeight.w800, color: Ob.brownDeep, height: 1.1),
            ),
          ),
        ),
      ],
    );
  }
}
