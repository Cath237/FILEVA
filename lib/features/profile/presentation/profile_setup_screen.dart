import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:image_picker/image_picker.dart';
import 'package:path/path.dart' as p;
import 'package:path_provider/path_provider.dart';

import 'package:fileva/core/widgets/fileva_text_field.dart';
import 'package:fileva/core/widgets/light_scope.dart';
import 'package:fileva/core/widgets/primary_button.dart';
import 'package:fileva/core/widgets/thread_page_route.dart';
import 'package:fileva/features/auth/domain/auth_repository.dart';
import 'package:fileva/features/home/presentation/home_shell.dart';
import 'package:fileva/features/onboarding/presentation/widgets/onboarding_common.dart';
import 'package:fileva/features/onboarding/presentation/widgets/onboarding_painters.dart';
import 'package:fileva/features/profile/application/profile_providers.dart';
import 'package:fileva/l10n/app_localizations.dart';

enum _LogoAction { gallery, camera, remove }

/// Saisie du profil de l'atelier (nom, nom de l'atelier, logo, téléphone,
/// adresse). Sert aussi à modifier le profil depuis les Paramètres.
class ProfileSetupScreen extends ConsumerStatefulWidget {
  const ProfileSetupScreen({super.key, required this.user, this.editing = false});

  final AuthUser user;
  final bool editing;

  @override
  ConsumerState<ProfileSetupScreen> createState() => _ProfileSetupScreenState();
}

class _ProfileSetupScreenState extends ConsumerState<ProfileSetupScreen> {
  final _owner = TextEditingController();
  final _workshop = TextEditingController();
  final _phone = TextEditingController();
  final _address = TextEditingController();

  String? _logoPath;
  String? _ownerError;
  String? _workshopError;
  bool _saving = false;

  @override
  void initState() {
    super.initState();
    _prefill();
  }

  @override
  void dispose() {
    _owner.dispose();
    _workshop.dispose();
    _phone.dispose();
    _address.dispose();
    super.dispose();
  }

  Future<void> _prefill() async {
    if (widget.editing) {
      final existing = await ref.read(profileRepositoryProvider).find(widget.user.uid);
      if (existing != null && mounted) {
        setState(() {
          _owner.text = existing.ownerName;
          _workshop.text = existing.workshopName ?? '';
          _phone.text = existing.phone ?? '';
          _address.text = existing.address ?? '';
          _logoPath = existing.logoLocalPath;
        });
      }
    } else {
      _owner.text = widget.user.displayName ?? '';
      _phone.text = widget.user.phone ?? '';
    }
  }

  void _snack(String text) {
    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(SnackBar(content: Text(text), behavior: SnackBarBehavior.floating));
  }

  Future<void> _pickLogo() async {
    final l10n = AppLocalizations.of(context);
    final action = await showModalBottomSheet<_LogoAction>(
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
              onTap: () => Navigator.of(context).pop(_LogoAction.gallery),
            ),
            ListTile(
              leading: const Icon(Icons.photo_camera_rounded, color: Ob.brown),
              title: Text(l10n.profileLogoCamera, style: Ob.body(16, weight: FontWeight.w700)),
              onTap: () => Navigator.of(context).pop(_LogoAction.camera),
            ),
            if (_logoPath != null)
              ListTile(
                leading: const Icon(Icons.delete_outline_rounded, color: Color(0xFFD9573F)),
                title: Text(
                  l10n.profileLogoRemove,
                  style: Ob.body(16, weight: FontWeight.w700, color: const Color(0xFFD9573F)),
                ),
                onTap: () => Navigator.of(context).pop(_LogoAction.remove),
              ),
            const SizedBox(height: 8),
          ],
        ),
      ),
    );
    if (action == null) return;
    if (action == _LogoAction.remove) {
      setState(() => _logoPath = null);
      return;
    }
    try {
      // L'image est réduite et compressée dès le choix (économise l'espace et les données).
      final picked = await ImagePicker().pickImage(
        source: action == _LogoAction.camera ? ImageSource.camera : ImageSource.gallery,
        maxWidth: 900,
        maxHeight: 900,
        imageQuality: 82,
      );
      if (picked == null) return;
      final docs = await getApplicationDocumentsDirectory();
      final dir = Directory(p.join(docs.path, 'logos'));
      if (!dir.existsSync()) dir.createSync(recursive: true);
      final dest = p.join(dir.path, 'logo_${DateTime.now().millisecondsSinceEpoch}.jpg');
      await File(picked.path).copy(dest);
      if (mounted) setState(() => _logoPath = dest);
    } catch (_) {
      if (mounted) _snack(l10n.errImagePick);
    }
  }

  String? _nullIfEmpty(String s) => s.trim().isEmpty ? null : s.trim();

  Future<void> _save() async {
    final l10n = AppLocalizations.of(context);
    setState(() {
      _ownerError = _owner.text.trim().length < 2 ? l10n.errNameShort : null;
      _workshopError = _workshop.text.trim().length < 2 ? l10n.errWorkshopNameShort : null;
    });
    if (_ownerError != null || _workshopError != null) return;

    FocusScope.of(context).unfocus();
    setState(() => _saving = true);
    try {
      await ref.read(profileRepositoryProvider).save(
            uid: widget.user.uid,
            ownerName: _owner.text.trim(),
            workshopName: _workshop.text.trim(),
            phone: _nullIfEmpty(_phone.text),
            address: _nullIfEmpty(_address.text),
            logoLocalPath: _logoPath,
          );
      if (!mounted) return;
      if (widget.editing) {
        Navigator.of(context).pop(true);
      } else {
        Navigator.of(context).pushAndRemoveUntil<void>(
          ThreadPageRoute<void>(page: HomeShell(user: widget.user)),
          (_) => false,
        );
      }
    } catch (_) {
      if (mounted) {
        setState(() => _saving = false);
        _snack(l10n.errUnknown);
      }
    }
  }

  @override
  Widget build(BuildContext context) =>
      LightScope(child: Builder(builder: _buildBody));

  Widget _buildBody(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final inset = MediaQuery.paddingOf(context).top;

    return Scaffold(
      backgroundColor: Ob.cream,
      body: Stack(
        children: [
          Positioned.fill(
            child: CustomPaint(painter: WavesBackgroundPainter(inset: inset)),
          ),
          if (widget.editing)
            Positioned(
              top: inset + 4,
              left: 4,
              child: IconButton(
                icon: const Icon(Icons.arrow_back_rounded, color: Ob.cream),
                onPressed: () => Navigator.of(context).maybePop(),
              ),
            ),
          Positioned.fill(
            child: SingleChildScrollView(
              keyboardDismissBehavior: ScrollViewKeyboardDismissBehavior.onDrag,
              padding: EdgeInsets.fromLTRB(26, inset + 84, 26, 110),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Text(
                    widget.editing ? l10n.settingsEditProfile : l10n.profileTitle,
                    textAlign: TextAlign.center,
                    style: Ob.title(27),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    l10n.profileSubtitle,
                    textAlign: TextAlign.center,
                    style: Ob.body(14.5, color: Ob.muted),
                  ),
                  const SizedBox(height: 22),
                  Center(child: _LogoPicker(path: _logoPath, onTap: _pickLogo)),
                  const SizedBox(height: 6),
                  Text(
                    l10n.profileLogoHint,
                    textAlign: TextAlign.center,
                    style: Ob.body(12.5, weight: FontWeight.w700, color: Ob.muted),
                  ),
                  const SizedBox(height: 20),
                  FilevaTextField(
                    controller: _owner,
                    label: l10n.profileOwnerLabel,
                    hint: l10n.authHintName,
                    icon: Icons.person_outline_rounded,
                    textInputAction: TextInputAction.next,
                    errorText: _ownerError,
                    enabled: !_saving,
                    onChanged: (_) => setState(() => _ownerError = null),
                  ),
                  const SizedBox(height: 14),
                  FilevaTextField(
                    controller: _workshop,
                    label: l10n.profileWorkshopLabel,
                    hint: l10n.profileWorkshopHint,
                    icon: Icons.storefront_rounded,
                    textInputAction: TextInputAction.next,
                    errorText: _workshopError,
                    enabled: !_saving,
                    onChanged: (_) => setState(() => _workshopError = null),
                  ),
                  const SizedBox(height: 14),
                  FilevaTextField(
                    controller: _phone,
                    label: l10n.profilePhoneLabel,
                    hint: l10n.profilePhoneHint,
                    icon: Icons.phone_rounded,
                    keyboardType: TextInputType.phone,
                    textInputAction: TextInputAction.next,
                    enabled: !_saving,
                  ),
                  const SizedBox(height: 14),
                  FilevaTextField(
                    controller: _address,
                    label: l10n.profileAddressLabel,
                    hint: l10n.profileAddressHint,
                    icon: Icons.place_outlined,
                    textInputAction: TextInputAction.done,
                    enabled: !_saving,
                    onSubmitted: (_) => _save(),
                  ),
                  const SizedBox(height: 24),
                  PrimaryButton(
                    label: widget.editing ? l10n.profileSaveEdit : l10n.profileSave,
                    isLoading: _saving,
                    onPressed: _save,
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

/// Pastille ronde du logo, cerclée de points de couture dorés.
class _LogoPicker extends StatelessWidget {
  const _LogoPicker({required this.path, required this.onTap});

  final String? path;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: SizedBox(
        width: 128,
        height: 128,
        child: Stack(
          children: [
            const Positioned.fill(child: CustomPaint(painter: _DashedCirclePainter())),
            Center(
              child: ClipOval(
                child: SizedBox(
                  width: 106,
                  height: 106,
                  child: path != null
                      ? Image.file(File(path!), fit: BoxFit.cover)
                      : const ColoredBox(
                          color: Ob.peach,
                          child: Icon(Icons.storefront_rounded, size: 46, color: Ob.brown),
                        ),
                ),
              ),
            ),
            const Positioned(
              right: 4,
              bottom: 4,
              child: CircleAvatar(
                radius: 18,
                backgroundColor: Ob.gold,
                child: Icon(Icons.photo_camera_rounded, size: 19, color: Ob.brownDeep),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _DashedCirclePainter extends CustomPainter {
  const _DashedCirclePainter();

  @override
  void paint(Canvas canvas, Size size) {
    final path = Path()..addOval(Rect.fromLTWH(2, 2, size.width - 4, size.height - 4));
    final paint = Paint()
      ..color = Ob.gold
      ..style = PaintingStyle.stroke
      ..strokeWidth = 2.2
      ..strokeCap = StrokeCap.round;
    for (final m in path.computeMetrics()) {
      for (double d = 0; d < m.length; d += 12) {
        canvas.drawPath(m.extractPath(d, (d + 7).clamp(0, m.length).toDouble()), paint);
      }
    }
  }

  @override
  bool shouldRepaint(_DashedCirclePainter old) => false;
}
