import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'package:fileva/core/widgets/light_scope.dart';
import 'package:fileva/core/widgets/stitched_border_card.dart';
import 'package:fileva/features/measures/application/measures_notifier.dart';
import 'package:fileva/features/measures/domain/measure_models.dart';
import 'package:fileva/features/measures/presentation/field_sheet.dart';
import 'package:fileva/features/measures/presentation/measures_tab.dart';
import 'package:fileva/features/onboarding/presentation/widgets/onboarding_common.dart';
import 'package:fileva/l10n/app_localizations.dart';

enum _TemplateAction { rename, duplicate, delete }

/// Gabarit d'un type de vêtement : variantes, unité, champs de mesure libres
/// (ajout, modification, glisser pour réordonner, glisser de côté pour supprimer).
class TypeScreen extends ConsumerStatefulWidget {
  const TypeScreen({super.key, required this.typeId});

  final String typeId;

  @override
  ConsumerState<TypeScreen> createState() => _TypeScreenState();
}

class _TypeScreenState extends ConsumerState<TypeScreen> {
  String? _templateId;

  MeasureTemplate _current(List<MeasureTemplate> list) {
    for (final t in list) {
      if (t.id == _templateId) return t;
    }
    return list.first;
  }

  Future<void> _addField(MeasureTemplate tpl) async {
    final notifier = ref.read(measuresProvider.notifier);
    final field = await showFieldSheet(context, id: notifier.newId());
    if (field != null) notifier.addField(tpl.id, field);
  }

  Future<void> _editField(MeasureTemplate tpl, MeasureField f) async {
    final field = await showFieldSheet(context, id: f.id, field: f);
    if (field != null) ref.read(measuresProvider.notifier).updateField(tpl.id, field);
  }

  Future<void> _newTemplate(String typeId) async {
    final l10n = AppLocalizations.of(context);
    final name = await askName(
      context,
      title: l10n.templateNew,
      label: l10n.templateNameLabel,
      initial: l10n.templateNew,
    );
    if (name == null || name.trim().isEmpty || !mounted) return;
    final id = ref.read(measuresProvider.notifier).addTemplate(typeId, name.trim());
    setState(() => _templateId = id);
  }

  Future<void> _onAction(_TemplateAction a, MeasureTemplate tpl) async {
    final l10n = AppLocalizations.of(context);
    final notifier = ref.read(measuresProvider.notifier);
    switch (a) {
      case _TemplateAction.rename:
        final name = await askName(
          context,
          title: l10n.templateRename,
          label: l10n.templateNameLabel,
          initial: tpl.name,
        );
        if (name != null && name.trim().isNotEmpty) notifier.renameTemplate(tpl.id, name.trim());
      case _TemplateAction.duplicate:
        final id = notifier.duplicateTemplate(tpl.id, l10n.templateCopyName(tpl.name));
        setState(() => _templateId = id);
      case _TemplateAction.delete:
        notifier.deleteTemplate(tpl.id);
        setState(() => _templateId = null);
    }
  }

  Future<void> _editNote(MeasureTemplate tpl) async {
    final l10n = AppLocalizations.of(context);
    final note = await askName(
      context,
      title: l10n.templateNoteLabel,
      label: l10n.templateNoteLabel,
      initial: tpl.note,
    );
    if (note != null) ref.read(measuresProvider.notifier).setNote(tpl.id, note.trim());
  }

  @override
  Widget build(BuildContext context) =>
      LightScope(child: Builder(builder: _buildBody));

  Widget _buildBody(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final state = ref.watch(measuresProvider);
    final notifier = ref.read(measuresProvider.notifier);
    final type = state.typeById(widget.typeId);
    final templates = state.templatesOf(widget.typeId);
    if (type == null || templates.isEmpty) {
      return const Scaffold(backgroundColor: Ob.cream);
    }
    final tpl = _current(templates);
    final top = MediaQuery.paddingOf(context).top;

    final subtitle = type.category == GarmentCategory.child
        ? '${categoryLabel(l10n, type.category)} · ${type.childGender == 'girl' ? l10n.childGirl : l10n.childBoy}'
        : categoryLabel(l10n, type.category);

    return Scaffold(
      backgroundColor: Ob.cream,
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () => _addField(tpl),
        backgroundColor: Ob.gold,
        foregroundColor: Ob.brownDeep,
        icon: const Icon(Icons.add_rounded),
        label: Text(
          l10n.fieldAdd,
          style: Ob.body(15, weight: FontWeight.w800, color: Ob.brownDeep, height: 1.1),
        ),
      ),
      body: Column(
        children: [
          Container(
            padding: EdgeInsets.fromLTRB(6, top + 6, 16, 20),
            decoration: const BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
                colors: [Ob.brownDeep, Ob.brown, Color(0xFF7A4528)],
              ),
              borderRadius: BorderRadius.vertical(bottom: Radius.circular(28)),
            ),
            child: Row(
              children: [
                IconButton(
                  onPressed: () => Navigator.of(context).pop(),
                  icon: const Icon(Icons.arrow_back_rounded, color: Ob.cream),
                ),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(type.name, style: Ob.title(25, color: Ob.cream)),
                      Text(
                        subtitle,
                        style: Ob.body(14, weight: FontWeight.w800, color: Ob.goldLight, height: 1.2),
                      ),
                    ],
                  ),
                ),
                Container(
                  width: 46,
                  height: 46,
                  alignment: Alignment.center,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: Ob.cream.withValues(alpha: 0.14),
                    border: Border.all(color: Ob.gold, width: 1.6),
                  ),
                  child: Text(
                    type.name.characters.first.toUpperCase(),
                    style: Ob.title(22, color: Ob.goldLight),
                  ),
                ),
              ],
            ),
          ),
          Expanded(
            child: CustomScrollView(
              slivers: [
                SliverToBoxAdapter(
                  child: Padding(
                    padding: const EdgeInsets.fromLTRB(16, 16, 16, 0),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [
                        // Variantes du gabarit.
                        Row(
                          children: [
                            Expanded(
                              child: SizedBox(
                                height: 44,
                                child: ListView(
                                  scrollDirection: Axis.horizontal,
                                  children: [
                                    for (final t in templates)
                                      Padding(
                                        padding: const EdgeInsets.only(right: 8),
                                        child: _TemplateChip(
                                          label: t.name,
                                          selected: t.id == tpl.id,
                                          onTap: () => setState(() => _templateId = t.id),
                                        ),
                                      ),
                                    _AddChip(onTap: () => _newTemplate(type.id)),
                                  ],
                                ),
                              ),
                            ),
                            PopupMenuButton<_TemplateAction>(
                              icon: const Icon(Icons.more_vert_rounded, color: Ob.brown),
                              color: const Color(0xFFFFFAF2),
                              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
                              onSelected: (a) => _onAction(a, tpl),
                              itemBuilder: (context) => [
                                PopupMenuItem(
                                  value: _TemplateAction.rename,
                                  child: Text(l10n.templateRename, style: Ob.body(15, weight: FontWeight.w700)),
                                ),
                                PopupMenuItem(
                                  value: _TemplateAction.duplicate,
                                  child: Text(l10n.templateDuplicate, style: Ob.body(15, weight: FontWeight.w700)),
                                ),
                                if (templates.length > 1)
                                  PopupMenuItem(
                                    value: _TemplateAction.delete,
                                    child: Text(
                                      l10n.templateDelete,
                                      style: Ob.body(15, weight: FontWeight.w700, color: const Color(0xFFD9573F)),
                                    ),
                                  ),
                              ],
                            ),
                          ],
                        ),
                        const SizedBox(height: 12),
                        _TemplateInfoCard(
                          template: tpl,
                          onUnit: (u) => notifier.setUnit(tpl.id, u),
                          onReusable: (v) => notifier.setReusable(tpl.id, v),
                          onNote: () => _editNote(tpl),
                        ),
                        const SizedBox(height: 12),
                        StitchedBorderCard(
                          radius: 18,
                          borderColor: Ob.gold,
                          fillColor: const Color(0xFFFFF6EA),
                          padding: const EdgeInsets.all(14),
                          child: Row(
                            children: [
                              const Icon(Icons.draw_outlined, color: Ob.goldDark),
                              const SizedBox(width: 12),
                              Expanded(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      l10n.templateSchema,
                                      style: Ob.body(14.5, weight: FontWeight.w800, color: Ob.brownDeep, height: 1.15),
                                    ),
                                    Text(
                                      l10n.templateSchemaSoon,
                                      style: Ob.body(12, color: Ob.muted, height: 1.25),
                                    ),
                                  ],
                                ),
                              ),
                            ],
                          ),
                        ),
                        const SizedBox(height: 18),
                        Row(
                          children: [
                            Expanded(
                              child: Text(
                                l10n.fieldsCount(tpl.fields.length),
                                style: Ob.title(19),
                              ),
                            ),
                            if (tpl.fields.length > 1)
                              Flexible(
                                child: Text(
                                  l10n.reorderHint,
                                  textAlign: TextAlign.end,
                                  style: Ob.body(11.5, color: Ob.muted, height: 1.2),
                                ),
                              ),
                          ],
                        ),
                        const SizedBox(height: 10),
                      ],
                    ),
                  ),
                ),
                if (tpl.fields.isEmpty)
                  SliverToBoxAdapter(
                    child: Padding(
                      padding: const EdgeInsets.fromLTRB(16, 0, 16, 120),
                      child: StitchedBorderCard(
                        radius: 20,
                        borderColor: Ob.gold,
                        fillColor: const Color(0xFFFFF6EA),
                        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 24),
                        child: Column(
                          children: [
                            const IconBadge(icon: Icons.straighten_rounded, size: 58),
                            const SizedBox(height: 12),
                            Text(l10n.fieldsEmptyTitle, style: Ob.title(18), textAlign: TextAlign.center),
                            const SizedBox(height: 6),
                            Text(
                              l10n.fieldsEmptyBody,
                              textAlign: TextAlign.center,
                              style: Ob.body(13.5, color: Ob.muted),
                            ),
                          ],
                        ),
                      ),
                    ),
                  )
                else
                  SliverPadding(
                    padding: const EdgeInsets.fromLTRB(16, 0, 16, 120),
                    sliver: SliverReorderableList(
                      itemCount: tpl.fields.length,
                      onReorderItem: (o, n) => notifier.reorderFields(tpl.id, o, n),
                      proxyDecorator: (child, index, animation) =>
                          Material(color: Colors.transparent, child: child),
                      itemBuilder: (context, i) {
                        final f = tpl.fields[i];
                        return Dismissible(
                          key: ValueKey(f.id),
                          direction: DismissDirection.endToStart,
                          background: Container(
                            margin: const EdgeInsets.only(bottom: 10),
                            alignment: Alignment.centerRight,
                            padding: const EdgeInsets.only(right: 22),
                            decoration: BoxDecoration(
                              color: const Color(0xFFD9573F),
                              borderRadius: BorderRadius.circular(18),
                            ),
                            child: const Icon(Icons.delete_outline_rounded, color: Colors.white),
                          ),
                          onDismissed: (_) {
                            final idx = notifier.removeField(tpl.id, f.id);
                            ScaffoldMessenger.of(context)
                              ..hideCurrentSnackBar()
                              ..showSnackBar(
                                SnackBar(
                                  content: Text(l10n.fieldDeleted),
                                  behavior: SnackBarBehavior.floating,
                                  action: SnackBarAction(
                                    label: l10n.undo,
                                    onPressed: () => notifier.insertField(tpl.id, idx, f),
                                  ),
                                ),
                              );
                          },
                          child: _FieldCard(
                            field: f,
                            index: i,
                            unit: tpl.unit == 'in' ? l10n.unitIn : l10n.unitCm,
                            onTap: () => _editField(tpl, f),
                          ),
                        );
                      },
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

class _TemplateChip extends StatelessWidget {
  const _TemplateChip({required this.label, required this.selected, required this.onTap});

  final String label;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        padding: const EdgeInsets.symmetric(horizontal: 16),
        alignment: Alignment.center,
        decoration: BoxDecoration(
          color: selected ? Ob.brown : Colors.transparent,
          borderRadius: BorderRadius.circular(22),
          border: Border.all(color: selected ? Ob.brown : Ob.muted.withValues(alpha: 0.5), width: 1.4),
        ),
        child: Text(
          label,
          style: Ob.body(14, weight: FontWeight.w800, color: selected ? Ob.cream : Ob.muted, height: 1.1),
        ),
      ),
    );
  }
}

class _AddChip extends StatelessWidget {
  const _AddChip({required this.onTap});

  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: 44,
        alignment: Alignment.center,
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          color: Ob.gold.withValues(alpha: 0.25),
          border: Border.all(color: Ob.gold, width: 1.4),
        ),
        child: const Icon(Icons.add_rounded, color: Ob.brownDeep),
      ),
    );
  }
}

class _TemplateInfoCard extends StatelessWidget {
  const _TemplateInfoCard({
    required this.template,
    required this.onUnit,
    required this.onReusable,
    required this.onNote,
  });

  final MeasureTemplate template;
  final ValueChanged<String> onUnit;
  final ValueChanged<bool> onReusable;
  final VoidCallback onNote;

  Widget _unitButton(String code, String label) {
    final selected = template.unit == code;
    return Expanded(
      child: GestureDetector(
        onTap: () => onUnit(code),
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 200),
          padding: const EdgeInsets.symmetric(vertical: 9),
          alignment: Alignment.center,
          decoration: BoxDecoration(
            color: selected ? Ob.brown : Colors.transparent,
            borderRadius: BorderRadius.circular(12),
          ),
          child: Text(
            label,
            style: Ob.body(14, weight: FontWeight.w800, color: selected ? Ob.cream : Ob.muted, height: 1.1),
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: const Color(0xFFFFFAF2),
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: Ob.gold.withValues(alpha: 0.45)),
        boxShadow: const [BoxShadow(color: Color(0x26B9741F), blurRadius: 10, offset: Offset(0, 4))],
      ),
      child: Column(
        children: [
          Row(
            children: [
              Text(l10n.templateUnit, style: Ob.body(14.5, weight: FontWeight.w800)),
              const Spacer(),
              Container(
                width: 190,
                padding: const EdgeInsets.all(3),
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(14),
                  border: Border.all(color: Ob.muted.withValues(alpha: 0.45)),
                ),
                child: Row(
                  children: [_unitButton('cm', l10n.unitCm), _unitButton('in', l10n.unitIn)],
                ),
              ),
            ],
          ),
          const SizedBox(height: 4),
          Row(
            children: [
              Expanded(
                child: Text(l10n.templateReusable, style: Ob.body(14.5, weight: FontWeight.w800)),
              ),
              Switch(
                value: template.reusable,
                activeThumbColor: Ob.brownDeep,
                activeTrackColor: Ob.gold,
                onChanged: onReusable,
              ),
            ],
          ),
          InkWell(
            borderRadius: BorderRadius.circular(10),
            onTap: onNote,
            child: Padding(
              padding: const EdgeInsets.symmetric(vertical: 6),
              child: Row(
                children: [
                  const Icon(Icons.sticky_note_2_outlined, size: 19, color: Ob.goldDark),
                  const SizedBox(width: 10),
                  Expanded(
                    child: Text(
                      template.note.isEmpty ? l10n.templateNoteAdd : template.note,
                      style: Ob.body(
                        13.5,
                        weight: template.note.isEmpty ? FontWeight.w700 : FontWeight.w500,
                        color: template.note.isEmpty ? Ob.goldDark : Ob.ink,
                      ),
                    ),
                  ),
                  const Icon(Icons.edit_rounded, size: 17, color: Ob.muted),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _FieldCard extends StatelessWidget {
  const _FieldCard({
    required this.field,
    required this.index,
    required this.unit,
    required this.onTap,
  });

  final MeasureField field;
  final int index;
  final String unit;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 10),
      decoration: BoxDecoration(
        gradient: const LinearGradient(colors: [Color(0xFFFFF9F0), Color(0xFFFCE9D0)]),
        borderRadius: BorderRadius.circular(18),
        border: Border.all(color: Ob.gold.withValues(alpha: 0.45)),
        boxShadow: const [BoxShadow(color: Color(0x26B9741F), blurRadius: 8, offset: Offset(0, 3))],
      ),
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          borderRadius: BorderRadius.circular(18),
          onTap: onTap,
          child: Padding(
            padding: const EdgeInsets.fromLTRB(6, 10, 14, 10),
            child: Row(
              children: [
                ReorderableDragStartListener(
                  index: index,
                  child: const Padding(
                    padding: EdgeInsets.all(8),
                    child: Icon(Icons.drag_indicator_rounded, color: Ob.goldDark),
                  ),
                ),
                if (field.abbreviation.isNotEmpty) ...[
                  AbbrChip(text: field.abbreviation),
                  const SizedBox(width: 10),
                ],
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        field.label,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: Ob.body(15.5, weight: FontWeight.w800, color: Ob.brownDeep, height: 1.15),
                      ),
                      if (field.note.isNotEmpty)
                        Text(
                          field.note,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: Ob.body(12, color: Ob.muted, height: 1.25),
                        ),
                    ],
                  ),
                ),
                if (field.symbol.isNotEmpty)
                  Padding(
                    padding: const EdgeInsets.only(right: 10),
                    child: Text(field.symbol, style: const TextStyle(fontSize: 22, color: Ob.brown)),
                  ),
                Text(unit, style: Ob.body(12.5, weight: FontWeight.w700, color: Ob.muted)),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
