import 'package:flutter/material.dart';

import 'package:fileva/core/widgets/fileva_text_field.dart';
import 'package:fileva/core/widgets/light_scope.dart';
import 'package:fileva/features/measures/domain/measure_models.dart';
import 'package:fileva/features/onboarding/presentation/widgets/onboarding_common.dart';
import 'package:fileva/l10n/app_localizations.dart';

/// Symboles proposés en un geste (on peut aussi taper les siens).
const measureSymbols = ['↔', '↕', 'Ø', '∠', '⌒', '○', '□', '△', '◇', '★', '♦', '➜'];

/// Crée ou modifie un champ de mesure. Renvoie null si l'utilisatrice annule.
Future<MeasureField?> showFieldSheet(
  BuildContext context, {
  required String id,
  MeasureField? field,
}) {
  return showModalBottomSheet<MeasureField>(
    context: context,
    isScrollControlled: true,
    useSafeArea: true,
    backgroundColor: const Color(0xFFFFFAF2),
    shape: const RoundedRectangleBorder(
      borderRadius: BorderRadius.vertical(top: Radius.circular(26)),
    ),
    builder: (context) => LightScope(child: _FieldSheet(id: id, initial: field)),
  );
}

class _FieldSheet extends StatefulWidget {
  const _FieldSheet({required this.id, required this.initial});

  final String id;
  final MeasureField? initial;

  @override
  State<_FieldSheet> createState() => _FieldSheetState();
}

class _FieldSheetState extends State<_FieldSheet> {
  late final TextEditingController _label =
      TextEditingController(text: widget.initial?.label ?? '');
  late final TextEditingController _abbr =
      TextEditingController(text: widget.initial?.abbreviation ?? '');
  late final TextEditingController _symbol =
      TextEditingController(text: widget.initial?.symbol ?? '');
  late final TextEditingController _note =
      TextEditingController(text: widget.initial?.note ?? '');
  String? _error;

  @override
  void dispose() {
    _label.dispose();
    _abbr.dispose();
    _symbol.dispose();
    _note.dispose();
    super.dispose();
  }

  void _save() {
    final l10n = AppLocalizations.of(context);
    if (_label.text.trim().isEmpty) {
      setState(() => _error = l10n.errFieldLabel);
      return;
    }
    Navigator.of(context).pop(
      MeasureField(
        id: widget.id,
        label: _label.text.trim(),
        abbreviation: _abbr.text.trim(),
        symbol: _symbol.text.trim(),
        note: _note.text.trim(),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final bottom = MediaQuery.viewInsetsOf(context).bottom;

    return Padding(
      padding: EdgeInsets.only(bottom: bottom),
      child: SingleChildScrollView(
        padding: const EdgeInsets.fromLTRB(22, 14, 22, 22),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          mainAxisSize: MainAxisSize.min,
          children: [
            Center(
              child: Container(
                width: 44,
                height: 5,
                decoration: BoxDecoration(
                  color: Ob.muted.withValues(alpha: 0.35),
                  borderRadius: BorderRadius.circular(3),
                ),
              ),
            ),
            const SizedBox(height: 14),
            Text(l10n.fieldEditTitle, style: Ob.title(22)),
            const SizedBox(height: 14),
            // Aperçu en direct du champ tel qu'il apparaîtra.
            AnimatedBuilder(
              animation: Listenable.merge([_label, _abbr, _symbol]),
              builder: (context, _) => _Preview(
                label: _label.text.trim(),
                abbr: _abbr.text.trim(),
                symbol: _symbol.text.trim(),
              ),
            ),
            const SizedBox(height: 16),
            FilevaTextField(
              controller: _label,
              label: l10n.fieldLabel,
              hint: l10n.fieldLabelHint,
              icon: Icons.straighten_rounded,
              errorText: _error,
              textInputAction: TextInputAction.next,
              onChanged: (_) => setState(() => _error = null),
            ),
            const SizedBox(height: 12),
            FilevaTextField(
              controller: _abbr,
              label: l10n.fieldAbbr,
              hint: l10n.fieldAbbrHint,
              icon: Icons.short_text_rounded,
              textInputAction: TextInputAction.next,
            ),
            const SizedBox(height: 12),
            FieldLabel(l10n.fieldSymbol),
            Wrap(
              spacing: 8,
              runSpacing: 8,
              children: [
                for (final s in measureSymbols)
                  GestureDetector(
                    onTap: () => setState(() => _symbol.text = _symbol.text == s ? '' : s),
                    child: AnimatedContainer(
                      duration: const Duration(milliseconds: 160),
                      width: 42,
                      height: 42,
                      alignment: Alignment.center,
                      decoration: BoxDecoration(
                        color: _symbol.text == s ? Ob.brown : Colors.white,
                        borderRadius: BorderRadius.circular(12),
                        border: Border.all(
                          color: _symbol.text == s ? Ob.brown : Ob.muted.withValues(alpha: 0.45),
                          width: 1.4,
                        ),
                      ),
                      child: Text(
                        s,
                        style: TextStyle(
                          fontSize: 20,
                          color: _symbol.text == s ? Ob.cream : Ob.ink,
                        ),
                      ),
                    ),
                  ),
              ],
            ),
            const SizedBox(height: 10),
            FilevaTextField(
              controller: _symbol,
              hint: '↔ ↕ Ø …',
              icon: Icons.emoji_symbols_rounded,
              onChanged: (_) => setState(() {}),
            ),
            const SizedBox(height: 12),
            FilevaTextField(
              controller: _note,
              label: l10n.fieldNote,
              hint: l10n.fieldNoteHint,
              icon: Icons.sticky_note_2_outlined,
              textInputAction: TextInputAction.done,
              onSubmitted: (_) => _save(),
            ),
            const SizedBox(height: 18),
            Row(
              children: [
                Expanded(
                  child: OutlinedButton(
                    onPressed: () => Navigator.of(context).pop(),
                    style: OutlinedButton.styleFrom(
                      minimumSize: const Size.fromHeight(52),
                      side: const BorderSide(color: Ob.brown, width: 1.5),
                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
                    ),
                    child: Text(
                      l10n.cancel,
                      style: Ob.body(15.5, weight: FontWeight.w800, color: Ob.brown),
                    ),
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  flex: 2,
                  child: FilledButton(
                    onPressed: _save,
                    child: Text(l10n.fieldSave),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

class _Preview extends StatelessWidget {
  const _Preview({required this.label, required this.abbr, required this.symbol});

  final String label;
  final String abbr;
  final String symbol;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
      decoration: BoxDecoration(
        gradient: const LinearGradient(colors: [Color(0xFFFFF9F0), Color(0xFFFCE9D0)]),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: Ob.gold.withValues(alpha: 0.5)),
      ),
      child: Row(
        children: [
          if (abbr.isNotEmpty) AbbrChip(text: abbr),
          if (abbr.isNotEmpty) const SizedBox(width: 10),
          Expanded(
            child: Text(
              label.isEmpty ? '…' : label,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: Ob.body(16, weight: FontWeight.w800, color: Ob.brownDeep),
            ),
          ),
          if (symbol.isNotEmpty)
            Text(symbol, style: const TextStyle(fontSize: 24, color: Ob.brown)),
        ],
      ),
    );
  }
}

/// Pastille dorée d'abréviation (CD, TP, TT…).
class AbbrChip extends StatelessWidget {
  const AbbrChip({super.key, required this.text});

  final String text;

  @override
  Widget build(BuildContext context) {
    return Container(
      constraints: const BoxConstraints(minWidth: 40),
      padding: const EdgeInsets.symmetric(horizontal: 9, vertical: 6),
      alignment: Alignment.center,
      decoration: BoxDecoration(
        color: Ob.gold,
        borderRadius: BorderRadius.circular(11),
      ),
      child: Text(
        text,
        style: Ob.body(13, weight: FontWeight.w900, color: Ob.brownDeep, height: 1.1),
      ),
    );
  }
}
