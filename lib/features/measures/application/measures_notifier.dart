import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'package:fileva/features/measures/domain/measure_models.dart';
import 'package:fileva/l10n/app_localizations.dart';

/// Gabarits de mesures, gardés en mémoire pour l'instant (aperçu visuel).
/// Ils seront enregistrés dans SQLite avec le branchement du backend.
class MeasuresNotifier extends Notifier<MeasuresState> {
  static int _seq = 0;

  String newId() => '${DateTime.now().microsecondsSinceEpoch}_${_seq++}';

  @override
  MeasuresState build() => const MeasuresState();

  // ---------- exemples de départ ----------
  List<MeasureField> _parseSeed(String seed) {
    if (seed.isEmpty) return const [];
    return [
      for (final part in seed.split(';'))
        () {
          final p = part.split('|');
          return MeasureField(
            id: newId(),
            label: p[0],
            abbreviation: p.length > 1 ? p[1] : '',
            symbol: p.length > 2 ? p[2] : '',
          );
        }(),
    ];
  }

  void seedIfNeeded(AppLocalizations l10n) {
    if (state.seeded) return;
    final types = <GarmentType>[];
    final templates = <MeasureTemplate>[];

    void add(GarmentCategory cat, String name, String seed, {String? gender}) {
      final id = newId();
      types.add(GarmentType(id: id, category: cat, name: name, childGender: gender));
      templates.add(
        MeasureTemplate(
          id: newId(),
          typeId: id,
          name: l10n.templateDefaultName,
          fields: _parseSeed(seed),
        ),
      );
    }

    const w = GarmentCategory.women;
    const m = GarmentCategory.men;
    const c = GarmentCategory.child;
    add(w, l10n.garmentDress, l10n.seedFieldsDress);
    add(w, l10n.garmentSkirt, '');
    add(w, l10n.garmentPants, l10n.seedFieldsPants);
    add(w, l10n.garmentShorts, '');
    add(w, l10n.garmentShirt, l10n.seedFieldsShirt);
    add(w, l10n.garmentKaba, '');
    add(w, l10n.garmentGang, '');
    add(m, l10n.garmentShirt, l10n.seedFieldsShirt);
    add(m, l10n.garmentBoubou, l10n.seedFieldsBoubou);
    add(m, l10n.garmentPants, l10n.seedFieldsPants);
    add(m, l10n.garmentShorts, '');
    add(m, l10n.garmentJacket, '');
    add(c, l10n.garmentShirt, '', gender: 'boy');
    add(c, l10n.garmentPants, '', gender: 'boy');
    add(c, l10n.garmentDress, '', gender: 'girl');
    add(c, l10n.garmentSkirt, '', gender: 'girl');

    state = MeasuresState(seeded: true, types: types, templates: templates);
  }

  // ---------- types ----------
  String addType(
    GarmentCategory category,
    String name,
    String templateName, {
    String? childGender,
  }) {
    final id = newId();
    state = state.copyWith(
      types: [
        ...state.types,
        GarmentType(id: id, category: category, name: name, childGender: childGender),
      ],
      templates: [
        ...state.templates,
        MeasureTemplate(id: newId(), typeId: id, name: templateName),
      ],
    );
    return id;
  }

  // ---------- gabarits ----------
  void _updateTemplate(String id, MeasureTemplate Function(MeasureTemplate) fn) {
    state = state.copyWith(
      templates: [for (final t in state.templates) t.id == id ? fn(t) : t],
    );
  }

  String addTemplate(String typeId, String name) {
    final id = newId();
    state = state.copyWith(
      templates: [...state.templates, MeasureTemplate(id: id, typeId: typeId, name: name)],
    );
    return id;
  }

  String duplicateTemplate(String templateId, String newName) {
    final src = state.templates.firstWhere((t) => t.id == templateId);
    final id = newId();
    final copy = MeasureTemplate(
      id: id,
      typeId: src.typeId,
      name: newName,
      unit: src.unit,
      note: src.note,
      reusable: src.reusable,
      fields: [for (final f in src.fields) f.copyWith(id: newId())],
    );
    state = state.copyWith(templates: [...state.templates, copy]);
    return id;
  }

  void renameTemplate(String id, String name) =>
      _updateTemplate(id, (t) => t.copyWith(name: name));

  void deleteTemplate(String id) {
    state = state.copyWith(templates: state.templates.where((t) => t.id != id).toList());
  }

  void setUnit(String id, String unit) =>
      _updateTemplate(id, (t) => t.copyWith(unit: unit));

  void setReusable(String id, bool value) =>
      _updateTemplate(id, (t) => t.copyWith(reusable: value));

  void setNote(String id, String note) =>
      _updateTemplate(id, (t) => t.copyWith(note: note));

  // ---------- champs ----------
  void addField(String templateId, MeasureField field) =>
      _updateTemplate(templateId, (t) => t.copyWith(fields: [...t.fields, field]));

  void updateField(String templateId, MeasureField field) => _updateTemplate(
        templateId,
        (t) => t.copyWith(fields: [for (final f in t.fields) f.id == field.id ? field : f]),
      );

  /// Retire un champ ; renvoie sa position pour permettre « Annuler ».
  int removeField(String templateId, String fieldId) {
    var index = -1;
    _updateTemplate(templateId, (t) {
      index = t.fields.indexWhere((f) => f.id == fieldId);
      return t.copyWith(fields: t.fields.where((f) => f.id != fieldId).toList());
    });
    return index;
  }

  void insertField(String templateId, int index, MeasureField field) =>
      _updateTemplate(templateId, (t) {
        final list = [...t.fields];
        list.insert(index.clamp(0, list.length).toInt(), field);
        return t.copyWith(fields: list);
      });

  void reorderFields(String templateId, int oldIndex, int newIndex) =>
      _updateTemplate(templateId, (t) {
        final list = [...t.fields];
        if (newIndex > oldIndex) newIndex -= 1;
        final item = list.removeAt(oldIndex);
        list.insert(newIndex, item);
        return t.copyWith(fields: list);
      });
}

final measuresProvider =
    NotifierProvider<MeasuresNotifier, MeasuresState>(MeasuresNotifier.new);
