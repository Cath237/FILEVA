enum GarmentCategory { women, men, child }

/// Un champ de mesure libre : mots, abréviation, symbole, note.
class MeasureField {
  const MeasureField({
    required this.id,
    required this.label,
    this.abbreviation = '',
    this.symbol = '',
    this.note = '',
  });

  final String id;
  final String label;
  final String abbreviation;
  final String symbol;
  final String note;

  MeasureField copyWith({
    String? id,
    String? label,
    String? abbreviation,
    String? symbol,
    String? note,
  }) =>
      MeasureField(
        id: id ?? this.id,
        label: label ?? this.label,
        abbreviation: abbreviation ?? this.abbreviation,
        symbol: symbol ?? this.symbol,
        note: note ?? this.note,
      );
}

/// Gabarit de mesures d'un type de vêtement (plusieurs variantes possibles).
class MeasureTemplate {
  const MeasureTemplate({
    required this.id,
    required this.typeId,
    required this.name,
    this.unit = 'cm',
    this.note = '',
    this.reusable = true,
    this.fields = const [],
  });

  final String id;
  final String typeId;
  final String name;

  /// 'cm' ou 'in'.
  final String unit;
  final String note;
  final bool reusable;
  final List<MeasureField> fields;

  MeasureTemplate copyWith({
    String? name,
    String? unit,
    String? note,
    bool? reusable,
    List<MeasureField>? fields,
  }) =>
      MeasureTemplate(
        id: id,
        typeId: typeId,
        name: name ?? this.name,
        unit: unit ?? this.unit,
        note: note ?? this.note,
        reusable: reusable ?? this.reusable,
        fields: fields ?? this.fields,
      );
}

class GarmentType {
  const GarmentType({
    required this.id,
    required this.category,
    required this.name,
    this.childGender,
  });

  final String id;
  final GarmentCategory category;
  final String name;

  /// 'boy' ou 'girl' (catégorie enfant).
  final String? childGender;
}

class MeasuresState {
  const MeasuresState({
    this.seeded = false,
    this.types = const [],
    this.templates = const [],
  });

  final bool seeded;
  final List<GarmentType> types;
  final List<MeasureTemplate> templates;

  List<GarmentType> typesOf(GarmentCategory c, {String? childGender}) => types
      .where((t) =>
          t.category == c &&
          (c != GarmentCategory.child ||
              childGender == null ||
              t.childGender == childGender))
      .toList();

  List<MeasureTemplate> templatesOf(String typeId) =>
      templates.where((t) => t.typeId == typeId).toList();

  GarmentType? typeById(String id) {
    for (final t in types) {
      if (t.id == id) return t;
    }
    return null;
  }

  MeasuresState copyWith({
    bool? seeded,
    List<GarmentType>? types,
    List<MeasureTemplate>? templates,
  }) =>
      MeasuresState(
        seeded: seeded ?? this.seeded,
        types: types ?? this.types,
        templates: templates ?? this.templates,
      );
}
