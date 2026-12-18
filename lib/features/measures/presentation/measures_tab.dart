import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'package:fileva/core/widgets/fileva_text_field.dart';
import 'package:fileva/core/widgets/light_scope.dart';
import 'package:fileva/core/widgets/stitched_border_card.dart';
import 'package:fileva/features/measures/application/measures_notifier.dart';
import 'package:fileva/features/measures/domain/measure_models.dart';
import 'package:fileva/features/measures/presentation/type_screen.dart';
import 'package:fileva/features/onboarding/presentation/widgets/onboarding_common.dart';
import 'package:fileva/l10n/app_localizations.dart';

String categoryLabel(AppLocalizations l10n, GarmentCategory c) {
  switch (c) {
    case GarmentCategory.women:
      return l10n.catWomen;
    case GarmentCategory.men:
      return l10n.catMen;
    case GarmentCategory.child:
      return l10n.catChild;
  }
}

IconData categoryIcon(GarmentCategory c) {
  switch (c) {
    case GarmentCategory.women:
      return Icons.woman_rounded;
    case GarmentCategory.men:
      return Icons.man_rounded;
    case GarmentCategory.child:
      return Icons.child_care_rounded;
  }
}

/// Onglet Mesures : catégories, types de vêtements, accès aux gabarits.
class MeasuresTab extends ConsumerStatefulWidget {
  const MeasuresTab({super.key});

  @override
  ConsumerState<MeasuresTab> createState() => _MeasuresTabState();
}

class _MeasuresTabState extends ConsumerState<MeasuresTab> {
  GarmentCategory _cat = GarmentCategory.women;
  String _gender = 'boy';

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (mounted) {
        ref.read(measuresProvider.notifier).seedIfNeeded(AppLocalizations.of(context));
      }
    });
  }

  Future<void> _addType() async {
    final l10n = AppLocalizations.of(context);
    final name = await showDialog<String>(
      context: context,
      builder: (context) => LightScope(
        child: _NameDialog(
          title: l10n.newTypeTitle,
          label: l10n.newTypeName,
          hint: l10n.newTypeHint,
        ),
      ),
    );
    if (name == null || name.trim().isEmpty || !mounted) return;
    final id = ref.read(measuresProvider.notifier).addType(
          _cat,
          name.trim(),
          l10n.templateDefaultName,
          childGender: _cat == GarmentCategory.child ? _gender : null,
        );
    if (!mounted) return;
    Navigator.of(context).push<void>(
      MaterialPageRoute<void>(builder: (_) => TypeScreen(typeId: id)),
    );
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final state = ref.watch(measuresProvider);
    final types = state.typesOf(
      _cat,
      childGender: _cat == GarmentCategory.child ? _gender : null,
    );

    return ListView(
      padding: const EdgeInsets.fromLTRB(16, 6, 16, 28),
      children: [
        Text(l10n.measuresTitle, style: Ob.title(24)),
        const SizedBox(height: 6),
        Text(l10n.measuresSubtitle, style: Ob.body(14.5, color: Ob.muted)),
        const SizedBox(height: 16),
        Row(
          children: [
            for (final c in GarmentCategory.values) ...[
              if (c != GarmentCategory.women) const SizedBox(width: 10),
              Expanded(
                child: _CategoryPill(
                  icon: categoryIcon(c),
                  label: categoryLabel(l10n, c),
                  count: state.typesOf(c).length,
                  selected: _cat == c,
                  onTap: () => setState(() => _cat = c),
                ),
              ),
            ],
          ],
        ),
        AnimatedSize(
          duration: const Duration(milliseconds: 220),
          alignment: Alignment.topCenter,
          child: _cat == GarmentCategory.child
              ? Padding(
                  padding: const EdgeInsets.only(top: 12),
                  child: Row(
                    children: [
                      _GenderChip(
                        label: l10n.childBoy,
                        selected: _gender == 'boy',
                        onTap: () => setState(() => _gender = 'boy'),
                      ),
                      const SizedBox(width: 10),
                      _GenderChip(
                        label: l10n.childGirl,
                        selected: _gender == 'girl',
                        onTap: () => setState(() => _gender = 'girl'),
                      ),
                    ],
                  ),
                )
              : const SizedBox(width: double.infinity),
        ),
        const SizedBox(height: 16),
        AnimatedSwitcher(
          duration: const Duration(milliseconds: 240),
          transitionBuilder: (child, animation) => FadeTransition(
            opacity: animation,
            child: SlideTransition(
              position: Tween<Offset>(begin: const Offset(0, 0.03), end: Offset.zero)
                  .animate(animation),
              child: child,
            ),
          ),
          child: GridView.count(
            key: ValueKey('$_cat$_gender'),
            crossAxisCount: 2,
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            mainAxisSpacing: 12,
            crossAxisSpacing: 12,
            childAspectRatio: 1.42,
            children: [
              for (final t in types)
                _TypeCard(
                  type: t,
                  fieldCount: state
                      .templatesOf(t.id)
                      .fold<int>(0, (n, tpl) => n > tpl.fields.length ? n : tpl.fields.length),
                  onTap: () => Navigator.of(context).push<void>(
                    MaterialPageRoute<void>(builder: (_) => TypeScreen(typeId: t.id)),
                  ),
                ),
              _AddTypeCard(label: l10n.addType, other: l10n.typeOther, onTap: _addType),
            ],
          ),
        ),
        const SizedBox(height: 14),
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Icon(Icons.info_outline_rounded, size: 15, color: Ob.muted),
            const SizedBox(width: 6),
            Flexible(
              child: Text(
                l10n.measuresDemo,
                textAlign: TextAlign.center,
                style: Ob.body(12, color: Ob.muted, height: 1.25),
              ),
            ),
          ],
        ),
      ],
    );
  }
}

class _CategoryPill extends StatelessWidget {
  const _CategoryPill({
    required this.icon,
    required this.label,
    required this.count,
    required this.selected,
    required this.onTap,
  });

  final IconData icon;
  final String label;
  final int count;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 240),
        curve: Curves.easeOutCubic,
        padding: const EdgeInsets.symmetric(vertical: 14),
        decoration: BoxDecoration(
          gradient: selected
              ? const LinearGradient(
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                  colors: [Ob.brownDeep, Ob.brown],
                )
              : null,
          color: selected ? null : const Color(0xFFFFFAF2),
          borderRadius: BorderRadius.circular(20),
          border: Border.all(
            color: selected ? Ob.gold : Ob.gold.withValues(alpha: 0.45),
            width: selected ? 2 : 1.4,
          ),
          boxShadow: selected
              ? [BoxShadow(color: Ob.gold.withValues(alpha: 0.45), blurRadius: 12, offset: const Offset(0, 4))]
              : const [BoxShadow(color: Color(0x1FB9741F), blurRadius: 6, offset: Offset(0, 2))],
        ),
        child: Column(
          children: [
            Icon(icon, size: 30, color: selected ? Ob.goldLight : Ob.brown),
            const SizedBox(height: 4),
            Text(
              label,
              style: Ob.body(14.5, weight: FontWeight.w800, color: selected ? Ob.cream : Ob.brownDeep, height: 1.1),
            ),
            const SizedBox(height: 2),
            Text(
              '$count',
              style: Ob.body(12, weight: FontWeight.w700, color: selected ? Ob.goldLight : Ob.muted, height: 1.1),
            ),
          ],
        ),
      ),
    );
  }
}

class _GenderChip extends StatelessWidget {
  const _GenderChip({required this.label, required this.selected, required this.onTap});

  final String label;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 9),
        decoration: BoxDecoration(
          color: selected ? Ob.gold : Colors.transparent,
          borderRadius: BorderRadius.circular(20),
          border: Border.all(color: selected ? Ob.gold : Ob.muted.withValues(alpha: 0.5), width: 1.4),
        ),
        child: Text(
          label,
          style: Ob.body(14, weight: FontWeight.w800, color: selected ? Ob.brownDeep : Ob.muted, height: 1.1),
        ),
      ),
    );
  }
}

class _TypeCard extends StatelessWidget {
  const _TypeCard({required this.type, required this.fieldCount, required this.onTap});

  final GarmentType type;
  final int fieldCount;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final letter = type.name.isEmpty ? '?' : type.name.characters.first.toUpperCase();
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.all(14),
        decoration: BoxDecoration(
          gradient: const LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [Color(0xFFFFF9F0), Color(0xFFFCE9D0)],
          ),
          borderRadius: BorderRadius.circular(20),
          border: Border.all(color: Ob.gold.withValues(alpha: 0.5)),
          boxShadow: const [BoxShadow(color: Color(0x26B9741F), blurRadius: 10, offset: Offset(0, 4))],
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Container(
                  width: 42,
                  height: 42,
                  alignment: Alignment.center,
                  decoration: const BoxDecoration(
                    shape: BoxShape.circle,
                    gradient: LinearGradient(colors: [Ob.brown, Ob.brownDeep]),
                  ),
                  child: Text(letter, style: Ob.title(20, color: Ob.goldLight)),
                ),
                const Spacer(),
                const Icon(Icons.chevron_right_rounded, color: Ob.goldDark),
              ],
            ),
            const Spacer(),
            Text(
              type.name,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: Ob.title(17),
            ),
            const SizedBox(height: 2),
            Text(
              l10n.fieldsCount(fieldCount),
              style: Ob.body(12.5, weight: FontWeight.w700, color: Ob.muted, height: 1.1),
            ),
          ],
        ),
      ),
    );
  }
}

class _AddTypeCard extends StatelessWidget {
  const _AddTypeCard({required this.label, required this.other, required this.onTap});

  final String label;
  final String other;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: StitchedBorderCard(
        radius: 20,
        borderColor: Ob.gold,
        fillColor: const Color(0xFFFFF6EA),
        padding: const EdgeInsets.all(14),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Container(
              width: 42,
              height: 42,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: Ob.gold.withValues(alpha: 0.25),
              ),
              child: const Icon(Icons.add_rounded, color: Ob.brownDeep, size: 26),
            ),
            const SizedBox(height: 8),
            Text(other, style: Ob.title(16)),
            Text(
              label,
              style: Ob.body(12.5, weight: FontWeight.w700, color: Ob.muted, height: 1.1),
            ),
          ],
        ),
      ),
    );
  }
}

/// Petite boîte de dialogue « un nom ».
class _NameDialog extends StatefulWidget {
  const _NameDialog({required this.title, required this.label, required this.hint, this.initial = ''});

  final String title;
  final String label;
  final String hint;
  final String initial;

  @override
  State<_NameDialog> createState() => _NameDialogState();
}

class _NameDialogState extends State<_NameDialog> {
  late final TextEditingController _c = TextEditingController(text: widget.initial);

  @override
  void dispose() {
    _c.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    return AlertDialog(
      backgroundColor: const Color(0xFFFFFAF2),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(22)),
      title: Text(widget.title, style: Ob.title(20)),
      content: FilevaTextField(
        controller: _c,
        label: widget.label,
        hint: widget.hint,
        textInputAction: TextInputAction.done,
        onSubmitted: (v) => Navigator.of(context).pop(v),
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.of(context).pop(),
          child: Text(l10n.cancel),
        ),
        FilledButton(
          onPressed: () => Navigator.of(context).pop(_c.text),
          style: FilledButton.styleFrom(minimumSize: const Size(100, 44)),
          child: Text(l10n.fieldSave),
        ),
      ],
    );
  }
}

/// Ouvre la boîte « nom » (réutilisée par l'écran d'un type).
Future<String?> askName(
  BuildContext context, {
  required String title,
  required String label,
  String hint = '',
  String initial = '',
}) {
  return showDialog<String>(
    context: context,
    builder: (context) => LightScope(
      child: _NameDialog(title: title, label: label, hint: hint, initial: initial),
    ),
  );
}
