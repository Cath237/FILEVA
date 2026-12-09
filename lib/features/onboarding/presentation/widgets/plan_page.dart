import 'package:flutter/material.dart';

import 'package:fileva/l10n/app_localizations.dart';

import 'onboarding_common.dart';
import 'onboarding_painters.dart';

/// Page 3 : calendrier, rappel d'essayage, livraison, fonctions clés.
class PlanPage extends StatelessWidget {
  const PlanPage({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);

    return PageFrame(
      background: (inset, scale) => WavesBackgroundPainter(inset: inset),
      overlay: (inset) => Positioned(
        top: inset * 0.3 + 4,
        right: 10,
        width: 114,
        height: 78,
        child: const PhotoFrame(
          asset: 'assets/images/onboarding_machine.jpg',
          radius: 16,
        ),
      ),
      child: Stack(
        children: [
          Positioned(
            top: 66,
            left: 24,
            right: 24,
            child: Text(
              l10n.onbPlanTitle,
              textAlign: TextAlign.center,
              style: Ob.title(28),
            ),
          ),
          Positioned(
            top: 142,
            left: 30,
            right: 30,
            child: Text(
              l10n.onbPlanBody,
              textAlign: TextAlign.center,
              style: Ob.body(15),
            ),
          ),
          Positioned(
            top: 198,
            left: 28,
            width: 304,
            child: _CalendarCard(
              monthYear: l10n.calendarMonthYear,
              weekdays: l10n.calendarWeekdays.split(','),
            ),
          ),
          Positioned(
            top: 480,
            left: 28,
            width: 304,
            child: _InfoCard(
              leading: Container(
                width: 36,
                height: 36,
                decoration: const BoxDecoration(color: Ob.gold, shape: BoxShape.circle),
                child: const Icon(Icons.notifications_rounded, size: 20, color: Ob.brownDeep),
              ),
              title: l10n.onbFittingTitle,
              subtitle: l10n.onbFittingSubtitle,
              trailing: Column(
                crossAxisAlignment: CrossAxisAlignment.end,
                mainAxisSize: MainAxisSize.min,
                children: [
                  _Chip(text: l10n.onbToday, bg: Ob.brown, fg: Ob.cream),
                  const SizedBox(height: 4),
                  Text('14:00', style: Ob.body(12.5, weight: FontWeight.w700)),
                ],
              ),
            ),
          ),
          Positioned(
            top: 540,
            left: 28,
            width: 304,
            child: _InfoCard(
              leading: const Icon(Icons.local_shipping_rounded, size: 28, color: Ob.brownDeep),
              title: l10n.onbDeliveryTitle,
              subtitle: l10n.onbDeliverySubtitle,
              trailing: _Chip(
                text: l10n.onbDeliveryDate,
                bg: const Color(0xFFDDE3EE),
                fg: Ob.ink,
              ),
            ),
          ),
          Positioned(
            left: 8,
            right: 8,
            top: 604,
            child: FeatureRow(
              badgeSize: 46,
              items: [
                (Icons.bar_chart_rounded, l10n.onbStat1),
                (Icons.groups_rounded, l10n.onbStat2),
                (Icons.star_rounded, l10n.onbStat3),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _Chip extends StatelessWidget {
  const _Chip({required this.text, required this.bg, required this.fg});

  final String text;
  final Color bg;
  final Color fg;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 3),
      decoration: BoxDecoration(color: bg, borderRadius: BorderRadius.circular(12)),
      child: Text(text, style: Ob.body(11.5, weight: FontWeight.w800, color: fg, height: 1.2)),
    );
  }
}

class _InfoCard extends StatelessWidget {
  const _InfoCard({
    required this.leading,
    required this.title,
    required this.subtitle,
    required this.trailing,
  });

  final Widget leading;
  final String title;
  final String subtitle;
  final Widget trailing;

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 52,
      padding: const EdgeInsets.symmetric(horizontal: 12),
      decoration: BoxDecoration(
        gradient: const LinearGradient(colors: [Color(0xFFFFF7EC), Color(0xFFFBE7CC)]),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: Ob.gold.withValues(alpha: 0.55)),
        boxShadow: const [
          BoxShadow(color: Color(0x26B9741F), blurRadius: 8, offset: Offset(0, 3)),
        ],
      ),
      child: Row(
        children: [
          SizedBox(width: 38, child: Center(child: leading)),
          const SizedBox(width: 10),
          Expanded(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: Ob.body(14, weight: FontWeight.w800, color: Ob.brownDeep, height: 1.15),
                ),
                Text(
                  subtitle,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: Ob.body(11.5, color: Ob.muted, height: 1.2),
                ),
              ],
            ),
          ),
          const SizedBox(width: 6),
          trailing,
        ],
      ),
    );
  }
}

class _CalendarCard extends StatelessWidget {
  const _CalendarCard({required this.monthYear, required this.weekdays});

  final String monthYear;
  final List<String> weekdays;

  // Décembre 2026 : le 1er est un mardi, un jour vide en tête de grille.
  static final List<int?> _cells = [null, for (var d = 1; d <= 31; d++) d];

  Widget _day(int? d) {
    var bg = const Color(0xFFFFF6EA);
    var fg = Ob.ink;
    if (d == 8) {
      bg = const Color(0xFF3B82E0);
      fg = Colors.white;
    } else if (d == 10) {
      bg = const Color(0xFFE5A02A);
      fg = Colors.white;
    } else if (d == 12) {
      bg = const Color(0xFF4CA85A);
      fg = Colors.white;
    }
    return SizedBox(
      width: 40,
      height: 40,
      child: Stack(
        clipBehavior: Clip.none,
        children: [
          Center(
            child: Container(
              width: 34,
              height: 34,
              alignment: Alignment.center,
              decoration: BoxDecoration(
                color: bg,
                borderRadius: BorderRadius.circular(9),
                boxShadow: const [
                  BoxShadow(color: Color(0x1F5E331E), blurRadius: 4, offset: Offset(0, 2)),
                ],
              ),
              child: Text(
                d == null ? '·' : '$d',
                style: Ob.body(14, weight: FontWeight.w800, color: fg, height: 1.1),
              ),
            ),
          ),
          if (d == 10)
            const Positioned(
              bottom: -4,
              left: 0,
              right: 0,
              child: Icon(Icons.notifications_rounded, size: 13, color: Ob.goldDark),
            ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: const Color(0xFFFFFAF2),
        borderRadius: BorderRadius.circular(18),
        border: Border.all(color: Ob.gold.withValues(alpha: 0.45)),
        boxShadow: const [
          BoxShadow(color: Color(0x33B9741F), blurRadius: 14, offset: Offset(0, 5)),
        ],
      ),
      child: Column(
        children: [
          Container(
            height: 36,
            padding: const EdgeInsets.symmetric(horizontal: 10),
            decoration: const BoxDecoration(
              color: Ob.brownHeader,
              borderRadius: BorderRadius.vertical(top: Radius.circular(18)),
            ),
            child: Row(
              children: [
                const Icon(Icons.chevron_left_rounded, color: Ob.cream, size: 22),
                Expanded(
                  child: Text(
                    monthYear,
                    textAlign: TextAlign.center,
                    style: Ob.body(15, weight: FontWeight.w800, color: Ob.cream),
                  ),
                ),
                const Icon(Icons.chevron_right_rounded, color: Ob.cream, size: 22),
              ],
            ),
          ),
          const SizedBox(height: 6),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              for (final w in weekdays)
                SizedBox(
                  width: 40,
                  child: Text(
                    w,
                    textAlign: TextAlign.center,
                    style: Ob.body(11.5, weight: FontWeight.w700, color: Ob.brownDeep),
                  ),
                ),
            ],
          ),
          const SizedBox(height: 4),
          for (var r = 0; r < 5; r++)
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                for (var c = 0; c < 7; c++)
                  if (r * 7 + c < _cells.length)
                    _day(_cells[r * 7 + c])
                  else
                    const SizedBox(width: 40, height: 40),
              ],
            ),
          const SizedBox(height: 6),
        ],
      ),
    );
  }
}
