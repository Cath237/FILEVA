import 'dart:io';
import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:image_picker/image_picker.dart';

import 'package:fileva/core/utils/date_labels.dart';
import 'package:fileva/core/utils/money.dart';
import 'package:fileva/core/widgets/fileva_text_field.dart';
import 'package:fileva/core/widgets/light_scope.dart';
import 'package:fileva/core/widgets/stitched_divider.dart';
import 'package:fileva/features/measures/application/measures_notifier.dart';
import 'package:fileva/features/measures/domain/measure_models.dart';
import 'package:fileva/features/measures/presentation/field_sheet.dart';
import 'package:fileva/features/measures/presentation/measures_tab.dart';
import 'package:fileva/features/onboarding/presentation/widgets/onboarding_common.dart';
import 'package:fileva/l10n/app_localizations.dart';

class _Advance {
  const _Advance(this.amount, this.date);

  final int amount;
  final DateTime date;
}

/// Écran « Nouvelle commande » (aperçu visuel) : client, vêtement, photos,
/// mesures (gabarit de l'onglet Mesures), rendez-vous, paiement, statut, notes.
/// Rien n'est encore enregistré : le branchement au backend viendra ensuite.
class NewOrderScreen extends ConsumerStatefulWidget {
  const NewOrderScreen({super.key});

  @override
  ConsumerState<NewOrderScreen> createState() => _NewOrderScreenState();
}

class _NewOrderScreenState extends ConsumerState<NewOrderScreen> {
  static const int _maxPhotos = 8;

  final _name = TextEditingController();
  final _phone = TextEditingController();
  final _total = TextEditingController();
  final _notes = TextEditingController();
  final Map<String, TextEditingController> _values = {};

  GarmentCategory _cat = GarmentCategory.women;
  String _gender = 'boy';
  String? _typeId;
  String? _templateId;

  final List<String> _photos = [];
  DateTime? _delivery;
  final List<DateTime> _fittings = [];
  final List<_Advance> _advances = [];
  int _status = 0;
  String? _nameError;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (mounted) {
        ref.read(measuresProvider.notifier).seedIfNeeded(AppLocalizations.of(context));
      }
    });
  }

  @override
  void dispose() {
    _name.dispose();
    _phone.dispose();
    _total.dispose();
    _notes.dispose();
    for (final c in _values.values) {
      c.dispose();
    }
    super.dispose();
  }

  TextEditingController _valueCtrl(String fieldId) =>
      _values.putIfAbsent(fieldId, TextEditingController.new);

  int get _totalInt => parseAmount(_total.text);
  int get _paid => _advances.fold<int>(0, (s, a) => s + a.amount);
  int get _remaining => _totalInt - _paid;

  void _snack(String text) {
    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(SnackBar(content: Text(text), behavior: SnackBarBehavior.floating));
  }

  // ---------- dates ----------
  Widget _lightPicker(BuildContext context, Widget? child) =>
      LightScope(child: child ?? const SizedBox.shrink());

  Future<DateTime?> _pickDate({DateTime? initial}) {
    final now = DateTime.now();
    final today = DateTime(now.year, now.month, now.day);
    return showDatePicker(
      context: context,
      initialDate: initial ?? today,
      firstDate: today,
      lastDate: DateTime(today.year + 2, today.month, today.day),
      builder: _lightPicker,
    );
  }

  String _short(AppLocalizations l10n, DateTime d) =>
      '${weekdayName(l10n, d.weekday).substring(0, 3)} ${d.day} ${monthName(l10n, d.month).substring(0, 3)}';

  String _hhmm(DateTime d) =>
      '${d.hour.toString().padLeft(2, '0')}:${d.minute.toString().padLeft(2, '0')}';

  Future<void> _addFitting() async {
    final date = await _pickDate();
    if (date == null || !mounted) return;
    final time = await showTimePicker(
      context: context,
      initialTime: const TimeOfDay(hour: 10, minute: 0),
      builder: _lightPicker,
    );
    if (time == null || !mounted) return;
    setState(() {
      _fittings
        ..add(DateTime(date.year, date.month, date.day, time.hour, time.minute))
        ..sort();
    });
  }

  Future<void> _addAdvance() async {
    final adv = await showDialog<_Advance>(
      context: context,
      builder: (context) => LightScope(child: const _AdvanceDialog()),
    );
    if (adv != null && adv.amount > 0) setState(() => _advances.add(adv));
  }

  // ---------- photos ----------
  Future<void> _addPhotos() async {
    final l10n = AppLocalizations.of(context);
    final source = await showModalBottomSheet<ImageSource>(
      context: context,
      backgroundColor: const Color(0xFFFFFAF2),
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
      ),
      builder: (context) => SafeArea(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const SizedBox(height: 10),
            ListTile(
              leading: const Icon(Icons.photo_library_rounded, color: Ob.brown),
              title: Text(l10n.profileLogoGallery, style: Ob.body(16, weight: FontWeight.w700)),
              onTap: () => Navigator.of(context).pop(ImageSource.gallery),
            ),
            ListTile(
              leading: const Icon(Icons.photo_camera_rounded, color: Ob.brown),
              title: Text(l10n.profileLogoCamera, style: Ob.body(16, weight: FontWeight.w700)),
              onTap: () => Navigator.of(context).pop(ImageSource.camera),
            ),
            const SizedBox(height: 8),
          ],
        ),
      ),
    );
    if (source == null) return;
    try {
      final picker = ImagePicker();
      if (source == ImageSource.gallery) {
        final files = await picker.pickMultiImage(
          maxWidth: 1400,
          maxHeight: 1400,
          imageQuality: 80,
        );
        final room = math.max(0, _maxPhotos - _photos.length);
        if (mounted) setState(() => _photos.addAll(files.map((f) => f.path).take(room)));
      } else {
        final file = await picker.pickImage(
          source: source,
          maxWidth: 1400,
          maxHeight: 1400,
          imageQuality: 80,
        );
        if (file != null && mounted) setState(() => _photos.add(file.path));
      }
    } catch (_) {
      if (mounted) _snack(l10n.errImagePick);
    }
  }

  // ---------- enregistrement (aperçu) ----------
  void _save() {
    final l10n = AppLocalizations.of(context);
    if (_name.text.trim().length < 2) {
      setState(() => _nameError = l10n.errClientName);
      return;
    }
    FocusScope.of(context).unfocus();
    final messenger = ScaffoldMessenger.of(context);
    Navigator.of(context).pop();
    messenger
      ..hideCurrentSnackBar()
      ..showSnackBar(
        SnackBar(
          content: Text(l10n.orderSavedPreview),
          behavior: SnackBarBehavior.floating,
        ),
      );
  }

  @override
  Widget build(BuildContext context) =>
      LightScope(child: Builder(builder: _buildBody));

  // ---------- sections ----------
  Widget _section(int n, String title, Widget child) {
    return Container(
      margin: const EdgeInsets.only(bottom: 14),
      padding: const EdgeInsets.fromLTRB(16, 14, 16, 16),
      decoration: BoxDecoration(
        color: const Color(0xFFFFFAF2),
        borderRadius: BorderRadius.circular(22),
        border: Border.all(color: Ob.gold.withValues(alpha: 0.45)),
        boxShadow: const [BoxShadow(color: Color(0x26B9741F), blurRadius: 12, offset: Offset(0, 4))],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Row(
            children: [
              Container(
                width: 28,
                height: 28,
                alignment: Alignment.center,
                decoration: const BoxDecoration(
                  shape: BoxShape.circle,
                  gradient: LinearGradient(colors: [Ob.goldLight, Ob.gold]),
                ),
                child: Text('$n', style: Ob.body(14, weight: FontWeight.w900, color: Ob.brownDeep, height: 1)),
              ),
              const SizedBox(width: 10),
              Text(title, style: Ob.title(19)),
            ],
          ),
          const SizedBox(height: 8),
          const StitchedDivider(),
          const SizedBox(height: 14),
          child,
        ],
      ),
    );
  }

  Widget _roundButton(IconData icon, Color color, String tooltip) {
    return Tooltip(
      message: tooltip,
      child: GestureDetector(
        onTap: () => _snack(AppLocalizations.of(context).comingSoonBadge),
        child: Container(
          width: 50,
          height: 50,
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            color: color.withValues(alpha: 0.16),
            border: Border.all(color: color, width: 1.5),
          ),
          child: Icon(icon, color: color, size: 24),
        ),
      ),
    );
  }

  Widget _pill(String label, bool selected, VoidCallback onTap, {Color? color}) {
    final c = color ?? Ob.brown;
    return GestureDetector(
      onTap: onTap,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 9),
        decoration: BoxDecoration(
          color: selected ? c : Colors.transparent,
          borderRadius: BorderRadius.circular(20),
          border: Border.all(color: selected ? c : Ob.muted.withValues(alpha: 0.5), width: 1.4),
        ),
        child: Text(
          label,
          style: Ob.body(13.5, weight: FontWeight.w800, color: selected ? Colors.white : Ob.muted, height: 1.1),
        ),
      ),
    );
  }

  Widget _dateTile({
    required IconData icon,
    required String text,
    required bool filled,
    required VoidCallback onTap,
  }) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        height: 54,
        padding: const EdgeInsets.symmetric(horizontal: 14),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(16),
          border: Border.all(color: filled ? Ob.gold : Ob.muted.withValues(alpha: 0.55), width: filled ? 2 : 1.5),
        ),
        child: Row(
          children: [
            Icon(icon, color: filled ? Ob.goldDark : Ob.muted, size: 22),
            const SizedBox(width: 10),
            Expanded(
              child: Text(
                text,
                style: Ob.body(15, weight: FontWeight.w700, color: filled ? Ob.ink : Ob.muted, height: 1.1),
              ),
            ),
            const Icon(Icons.expand_more_rounded, color: Ob.muted),
          ],
        ),
      ),
    );
  }

  Widget _buildMeasures(AppLocalizations l10n, MeasuresState state) {
    final typeId = _typeId;
    if (typeId == null) {
      return Text(l10n.orderChooseGarment, style: Ob.body(13.5, color: Ob.muted));
    }
    final templates = state.templatesOf(typeId);
    if (templates.isEmpty) return const SizedBox.shrink();
    final tpl = templates.firstWhere((t) => t.id == _templateId, orElse: () => templates.first);
    final unit = tpl.unit == 'in' ? l10n.unitIn : l10n.unitCm;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        if (templates.length > 1) ...[
          SizedBox(
            height: 40,
            child: ListView(
              scrollDirection: Axis.horizontal,
              children: [
                for (final t in templates)
                  Padding(
                    padding: const EdgeInsets.only(right: 8),
                    child: _pill(t.name, t.id == tpl.id, () => setState(() => _templateId = t.id)),
                  ),
              ],
            ),
          ),
          const SizedBox(height: 12),
        ],
        if (tpl.fields.isEmpty)
          Text(l10n.orderNoMeasuresHint, style: Ob.body(13.5, color: Ob.muted))
        else
          for (final f in tpl.fields)
            Padding(
              padding: const EdgeInsets.only(bottom: 10),
              child: Row(
                children: [
                  SizedBox(
                    width: 48,
                    child: f.abbreviation.isNotEmpty
                        ? AbbrChip(text: f.abbreviation)
                        : const Icon(Icons.straighten_rounded, color: Ob.goldDark),
                  ),
                  const SizedBox(width: 10),
                  Expanded(
                    child: Row(
                      children: [
                        Flexible(
                          child: Text(
                            f.label,
                            maxLines: 2,
                            overflow: TextOverflow.ellipsis,
                            style: Ob.body(14.5, weight: FontWeight.w700, height: 1.15),
                          ),
                        ),
                        if (f.symbol.isNotEmpty) ...[
                          const SizedBox(width: 6),
                          Text(f.symbol, style: const TextStyle(fontSize: 18, color: Ob.brown)),
                        ],
                      ],
                    ),
                  ),
                  SizedBox(
                    width: 104,
                    child: TextField(
                      controller: _valueCtrl(f.id),
                      keyboardType: const TextInputType.numberWithOptions(decimal: true),
                      textAlign: TextAlign.end,
                      cursorColor: Ob.gold,
                      style: Ob.body(16, weight: FontWeight.w800, color: Ob.brownDeep),
                      inputFormatters: [FilteringTextInputFormatter.allow(RegExp(r'[0-9.,]'))],
                      decoration: InputDecoration(
                        isDense: true,
                        filled: true,
                        fillColor: Colors.white,
                        suffixText: ' $unit',
                        suffixStyle: Ob.body(12.5, weight: FontWeight.w700, color: Ob.muted),
                        contentPadding: const EdgeInsets.symmetric(horizontal: 12, vertical: 12),
                        enabledBorder: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(14),
                          borderSide: BorderSide(color: Ob.muted.withValues(alpha: 0.55), width: 1.5),
                        ),
                        focusedBorder: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(14),
                          borderSide: const BorderSide(color: Ob.gold, width: 2.2),
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
      ],
    );
  }

  Widget _buildBody(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final state = ref.watch(measuresProvider);
    final top = MediaQuery.paddingOf(context).top;
    final types = state.typesOf(_cat, childGender: _cat == GarmentCategory.child ? _gender : null);
    final remaining = _remaining;
    final statuses = <(String, Color)>[
      (l10n.statusPending, Ob.muted),
      (l10n.statusInProgress, const Color(0xFF3B82E0)),
      (l10n.statusFitting, const Color(0xFFE5A02A)),
      (l10n.statusReady, const Color(0xFF3E9B5B)),
      (l10n.statusDelivered, Ob.brown),
      (l10n.statusCancelled, const Color(0xFFD9573F)),
    ];

    return Scaffold(
      backgroundColor: Ob.cream,
      body: Column(
        children: [
          Container(
            padding: EdgeInsets.fromLTRB(6, top + 6, 16, 18),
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
                  icon: const Icon(Icons.close_rounded, color: Ob.cream),
                ),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(l10n.orderNewTitle, style: Ob.title(25, color: Ob.cream)),
                      Text(
                        '${l10n.orderOrderDate} ${longDateLabel(l10n, DateTime.now()).toLowerCase()}',
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: Ob.body(12.5, weight: FontWeight.w700, color: Ob.goldLight, height: 1.25),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
          Expanded(
            child: ListView(
              keyboardDismissBehavior: ScrollViewKeyboardDismissBehavior.onDrag,
              padding: const EdgeInsets.fromLTRB(16, 16, 16, 24),
              children: [
                // 1. Client
                _section(
                  1,
                  l10n.orderSecClient,
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      FilevaTextField(
                        controller: _name,
                        label: l10n.orderClientName,
                        hint: l10n.orderClientNameHint,
                        icon: Icons.person_outline_rounded,
                        textInputAction: TextInputAction.next,
                        errorText: _nameError,
                        onChanged: (_) => setState(() => _nameError = null),
                      ),
                      const SizedBox(height: 12),
                      FieldLabel(l10n.orderClientPhone),
                      Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Expanded(
                            child: FilevaTextField(
                              controller: _phone,
                              hint: l10n.profilePhoneHint,
                              icon: Icons.phone_rounded,
                              keyboardType: TextInputType.phone,
                              textInputAction: TextInputAction.done,
                            ),
                          ),
                          const SizedBox(width: 10),
                          _roundButton(Icons.call_rounded, Ob.brown, l10n.orderCall),
                          const SizedBox(width: 8),
                          _roundButton(Icons.chat_rounded, const Color(0xFF25A244), l10n.orderWhatsapp),
                        ],
                      ),
                      const SizedBox(height: 4),
                      TextButton.icon(
                        onPressed: () => _snack(l10n.comingSoonBadge),
                        icon: const Icon(Icons.group_outlined, color: Ob.goldDark, size: 20),
                        label: Text(
                          l10n.orderPickExisting,
                          style: Ob.body(14, weight: FontWeight.w800, color: Ob.goldDark),
                        ),
                      ),
                    ],
                  ),
                ),
                // 2. Vêtement
                _section(
                  2,
                  l10n.orderSecGarment,
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      Wrap(
                        spacing: 8,
                        runSpacing: 8,
                        children: [
                          for (final c in GarmentCategory.values)
                            _pill(categoryLabel(l10n, c), _cat == c, () {
                              setState(() {
                                _cat = c;
                                _typeId = null;
                                _templateId = null;
                              });
                            }),
                        ],
                      ),
                      if (_cat == GarmentCategory.child) ...[
                        const SizedBox(height: 10),
                        Wrap(
                          spacing: 8,
                          children: [
                            _pill(l10n.childBoy, _gender == 'boy', () => setState(() {
                                  _gender = 'boy';
                                  _typeId = null;
                                }), color: Ob.goldDark),
                            _pill(l10n.childGirl, _gender == 'girl', () => setState(() {
                                  _gender = 'girl';
                                  _typeId = null;
                                }), color: Ob.goldDark),
                          ],
                        ),
                      ],
                      const SizedBox(height: 14),
                      Wrap(
                        spacing: 8,
                        runSpacing: 8,
                        children: [
                          for (final t in types)
                            _pill(
                              t.name,
                              _typeId == t.id,
                              () => setState(() {
                                _typeId = t.id;
                                final tpls = state.templatesOf(t.id);
                                _templateId = tpls.isEmpty ? null : tpls.first.id;
                              }),
                              color: Ob.goldDark,
                            ),
                        ],
                      ),
                    ],
                  ),
                ),
                // 3. Photos
                _section(
                  3,
                  l10n.orderSecPhotos,
                  Wrap(
                    spacing: 10,
                    runSpacing: 10,
                    children: [
                      for (var i = 0; i < _photos.length; i++)
                        Stack(
                          clipBehavior: Clip.none,
                          children: [
                            ClipRRect(
                              borderRadius: BorderRadius.circular(16),
                              child: Image.file(
                                File(_photos[i]),
                                width: 84,
                                height: 84,
                                fit: BoxFit.cover,
                                errorBuilder: (_, _, _) => Container(
                                  width: 84,
                                  height: 84,
                                  color: Ob.peach,
                                  child: const Icon(Icons.image_not_supported_outlined, color: Ob.brown),
                                ),
                              ),
                            ),
                            Positioned(
                              top: -6,
                              right: -6,
                              child: GestureDetector(
                                onTap: () => setState(() => _photos.removeAt(i)),
                                child: Container(
                                  width: 24,
                                  height: 24,
                                  decoration: BoxDecoration(
                                    shape: BoxShape.circle,
                                    color: const Color(0xFFD9573F),
                                    border: Border.all(color: Colors.white, width: 2),
                                  ),
                                  child: const Icon(Icons.close_rounded, size: 14, color: Colors.white),
                                ),
                              ),
                            ),
                          ],
                        ),
                      if (_photos.length < _maxPhotos)
                        GestureDetector(
                          onTap: _addPhotos,
                          child: Container(
                            width: 84,
                            height: 84,
                            decoration: BoxDecoration(
                              color: const Color(0xFFFFF6EA),
                              borderRadius: BorderRadius.circular(16),
                              border: Border.all(color: Ob.gold, width: 1.6),
                            ),
                            child: Column(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                const Icon(Icons.add_a_photo_outlined, color: Ob.goldDark, size: 26),
                                const SizedBox(height: 4),
                                Text(
                                  l10n.orderAddPhoto,
                                  style: Ob.body(12, weight: FontWeight.w800, color: Ob.goldDark, height: 1.1),
                                ),
                              ],
                            ),
                          ),
                        ),
                    ],
                  ),
                ),
                // 4. Mesures
                _section(4, l10n.orderSecMeasures, _buildMeasures(l10n, state)),
                // 5. Rendez-vous
                _section(
                  5,
                  l10n.orderSecDates,
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      FieldLabel(l10n.orderDeliveryDate),
                      _dateTile(
                        icon: Icons.local_shipping_rounded,
                        text: _delivery == null ? l10n.orderPickDate : longDateLabel(l10n, _delivery!),
                        filled: _delivery != null,
                        onTap: () async {
                          final d = await _pickDate(
                            initial: _delivery ?? DateTime.now().add(const Duration(days: 7)),
                          );
                          if (d != null) setState(() => _delivery = d);
                        },
                      ),
                      const SizedBox(height: 14),
                      FieldLabel(l10n.orderFittings),
                      Wrap(
                        spacing: 8,
                        runSpacing: 8,
                        children: [
                          for (var i = 0; i < _fittings.length; i++)
                            Container(
                              padding: const EdgeInsets.fromLTRB(12, 8, 6, 8),
                              decoration: BoxDecoration(
                                color: const Color(0xFFE5A02A).withValues(alpha: 0.18),
                                borderRadius: BorderRadius.circular(18),
                                border: Border.all(color: const Color(0xFFE5A02A)),
                              ),
                              child: Row(
                                mainAxisSize: MainAxisSize.min,
                                children: [
                                  const Icon(Icons.checkroom_rounded, size: 17, color: Ob.goldDark),
                                  const SizedBox(width: 6),
                                  Text(
                                    '${_short(l10n, _fittings[i])} · ${_hhmm(_fittings[i])}',
                                    style: Ob.body(13, weight: FontWeight.w800, color: Ob.brownDeep, height: 1.1),
                                  ),
                                  IconButton(
                                    visualDensity: VisualDensity.compact,
                                    padding: EdgeInsets.zero,
                                    constraints: const BoxConstraints(minWidth: 30, minHeight: 30),
                                    onPressed: () => setState(() => _fittings.removeAt(i)),
                                    icon: const Icon(Icons.close_rounded, size: 17, color: Ob.brownDeep),
                                  ),
                                ],
                              ),
                            ),
                          GestureDetector(
                            onTap: _addFitting,
                            child: Container(
                              padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
                              decoration: BoxDecoration(
                                color: Ob.gold.withValues(alpha: 0.22),
                                borderRadius: BorderRadius.circular(18),
                                border: Border.all(color: Ob.gold, width: 1.4),
                              ),
                              child: Row(
                                mainAxisSize: MainAxisSize.min,
                                children: [
                                  const Icon(Icons.add_rounded, size: 18, color: Ob.brownDeep),
                                  const SizedBox(width: 4),
                                  Text(
                                    l10n.orderAddFitting,
                                    style: Ob.body(13, weight: FontWeight.w800, color: Ob.brownDeep, height: 1.1),
                                  ),
                                ],
                              ),
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
                // 6. Paiement
                _section(
                  6,
                  l10n.orderSecPayment,
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      FieldLabel(l10n.orderTotal),
                      TextField(
                        controller: _total,
                        keyboardType: TextInputType.number,
                        cursorColor: Ob.gold,
                        inputFormatters: [FilteringTextInputFormatter.digitsOnly],
                        onChanged: (_) => setState(() {}),
                        style: Ob.title(22, color: Ob.brownDeep),
                        decoration: InputDecoration(
                          hintText: '0',
                          suffixText: l10n.currencyFcfa,
                          suffixStyle: Ob.body(14, weight: FontWeight.w800, color: Ob.muted),
                          prefixIcon: const Icon(Icons.payments_outlined, color: Ob.muted),
                          filled: true,
                          fillColor: Colors.white,
                          contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
                          enabledBorder: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(16),
                            borderSide: BorderSide(color: Ob.muted.withValues(alpha: 0.55), width: 1.5),
                          ),
                          focusedBorder: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(16),
                            borderSide: const BorderSide(color: Ob.gold, width: 2.2),
                          ),
                        ),
                      ),
                      const SizedBox(height: 14),
                      FieldLabel(l10n.orderAdvances),
                      for (var i = 0; i < _advances.length; i++)
                        Container(
                          margin: const EdgeInsets.only(bottom: 8),
                          padding: const EdgeInsets.fromLTRB(12, 8, 4, 8),
                          decoration: BoxDecoration(
                            color: const Color(0xFF3E9B5B).withValues(alpha: 0.12),
                            borderRadius: BorderRadius.circular(14),
                            border: Border.all(color: const Color(0xFF3E9B5B).withValues(alpha: 0.6)),
                          ),
                          child: Row(
                            children: [
                              const Icon(Icons.south_west_rounded, size: 18, color: Color(0xFF2E7D46)),
                              const SizedBox(width: 8),
                              Expanded(
                                child: Text(
                                  '${formatAmount(_advances[i].amount)} ${l10n.currencyFcfa}',
                                  style: Ob.body(15, weight: FontWeight.w800, color: Ob.brownDeep, height: 1.1),
                                ),
                              ),
                              Text(
                                _short(l10n, _advances[i].date),
                                style: Ob.body(12.5, weight: FontWeight.w700, color: Ob.muted),
                              ),
                              IconButton(
                                onPressed: () => setState(() => _advances.removeAt(i)),
                                icon: const Icon(Icons.close_rounded, size: 18, color: Ob.muted),
                              ),
                            ],
                          ),
                        ),
                      Align(
                        alignment: Alignment.centerLeft,
                        child: TextButton.icon(
                          onPressed: _addAdvance,
                          icon: const Icon(Icons.add_circle_outline_rounded, color: Ob.goldDark, size: 20),
                          label: Text(
                            l10n.orderAddAdvance,
                            style: Ob.body(14, weight: FontWeight.w800, color: Ob.goldDark),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
                // 7. Statut
                _section(
                  7,
                  l10n.orderSecStatus,
                  Wrap(
                    spacing: 8,
                    runSpacing: 8,
                    children: [
                      for (var i = 0; i < statuses.length; i++)
                        _pill(statuses[i].$1, _status == i, () => setState(() => _status = i), color: statuses[i].$2),
                    ],
                  ),
                ),
                // 8. Notes
                _section(
                  8,
                  l10n.orderSecNotes,
                  FilevaTextField(
                    controller: _notes,
                    hint: l10n.orderNotesHint,
                    icon: Icons.edit_note_rounded,
                    keyboardType: TextInputType.multiline,
                  ),
                ),
              ],
            ),
          ),
          // Barre du bas : reste à payer + enregistrer.
          Container(
            padding: EdgeInsets.fromLTRB(18, 12, 18, 12 + MediaQuery.paddingOf(context).bottom),
            decoration: const BoxDecoration(
              color: Color(0xFFFFFAF2),
              borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
              boxShadow: [BoxShadow(color: Color(0x33B9741F), blurRadius: 16, offset: Offset(0, -4))],
            ),
            child: Row(
              children: [
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Text(
                        l10n.orderRemaining,
                        style: Ob.body(12.5, weight: FontWeight.w700, color: Ob.muted, height: 1.1),
                      ),
                      const SizedBox(height: 2),
                      AnimatedSwitcher(
                        duration: const Duration(milliseconds: 200),
                        child: Text(
                          _totalInt > 0 && remaining <= 0
                              ? l10n.orderPaidInFull
                              : '${formatAmount(math.max(remaining, 0))} ${l10n.currencyFcfa}',
                          key: ValueKey(remaining),
                          style: Ob.title(
                            21,
                            color: _totalInt > 0 && remaining <= 0
                                ? const Color(0xFF2E7D46)
                                : const Color(0xFFD9573F),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
                SizedBox(
                  width: 190,
                  child: FilledButton(
                    onPressed: _save,
                    child: Text(l10n.orderSave, textAlign: TextAlign.center),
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

/// Saisie d'une avance : montant + date.
class _AdvanceDialog extends StatefulWidget {
  const _AdvanceDialog();

  @override
  State<_AdvanceDialog> createState() => _AdvanceDialogState();
}

class _AdvanceDialogState extends State<_AdvanceDialog> {
  final _amount = TextEditingController();
  DateTime _date = DateTime.now();

  @override
  void dispose() {
    _amount.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    return AlertDialog(
      backgroundColor: const Color(0xFFFFFAF2),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(22)),
      title: Text(l10n.orderAddAdvance, style: Ob.title(20)),
      content: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          FieldLabel(l10n.orderAdvanceAmount),
          TextField(
            controller: _amount,
            autofocus: true,
            keyboardType: TextInputType.number,
            inputFormatters: [FilteringTextInputFormatter.digitsOnly],
            cursorColor: Ob.gold,
            style: Ob.title(20, color: Ob.brownDeep),
            decoration: InputDecoration(
              suffixText: l10n.currencyFcfa,
              filled: true,
              fillColor: Colors.white,
              enabledBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(14),
                borderSide: BorderSide(color: Ob.muted.withValues(alpha: 0.55), width: 1.5),
              ),
              focusedBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(14),
                borderSide: const BorderSide(color: Ob.gold, width: 2.2),
              ),
            ),
          ),
          const SizedBox(height: 12),
          OutlinedButton.icon(
            onPressed: () async {
              final d = await showDatePicker(
                context: context,
                initialDate: _date,
                firstDate: DateTime(_date.year - 1),
                lastDate: DateTime(_date.year + 1),
              );
              if (d != null) setState(() => _date = d);
            },
            icon: const Icon(Icons.event_rounded, color: Ob.brown),
            label: Text(
              longDateLabel(l10n, _date),
              style: Ob.body(14, weight: FontWeight.w800, color: Ob.brown),
            ),
            style: OutlinedButton.styleFrom(
              minimumSize: const Size.fromHeight(48),
              side: const BorderSide(color: Ob.brown, width: 1.4),
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
            ),
          ),
        ],
      ),
      actions: [
        TextButton(onPressed: () => Navigator.of(context).pop(), child: Text(l10n.cancel)),
        FilledButton(
          onPressed: () => Navigator.of(context).pop(_Advance(parseAmount(_amount.text), _date)),
          style: FilledButton.styleFrom(minimumSize: const Size(100, 44)),
          child: Text(l10n.fieldSave),
        ),
      ],
    );
  }
}
