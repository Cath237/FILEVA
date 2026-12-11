import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'package:fileva/core/widgets/fileva_text_field.dart';
import 'package:fileva/core/widgets/light_scope.dart';
import 'package:fileva/core/widgets/primary_button.dart';
import 'package:fileva/features/auth/application/auth_providers.dart';
import 'package:fileva/features/auth/domain/auth_repository.dart';
import 'package:fileva/features/auth/presentation/auth_messages.dart';
import 'package:fileva/features/onboarding/presentation/widgets/onboarding_common.dart';
import 'package:fileva/features/onboarding/presentation/widgets/onboarding_painters.dart';
import 'package:fileva/l10n/app_localizations.dart';

/// Réinitialisation du mot de passe : email, puis confirmation avec une
/// enveloppe cousue.
class ForgotPasswordScreen extends ConsumerStatefulWidget {
  const ForgotPasswordScreen({super.key, this.initialEmail = ''});

  final String initialEmail;

  @override
  ConsumerState<ForgotPasswordScreen> createState() => _ForgotPasswordScreenState();
}

class _ForgotPasswordScreenState extends ConsumerState<ForgotPasswordScreen> {
  late final TextEditingController _email =
      TextEditingController(text: widget.initialEmail);
  String? _error;
  bool _loading = false;
  bool _sent = false;

  @override
  void dispose() {
    _email.dispose();
    super.dispose();
  }

  bool get _emailOk =>
      RegExp(r'^[^@\s]+@[^@\s]+\.[^@\s]{2,}$').hasMatch(_email.text.trim());

  Future<void> _send() async {
    final l10n = AppLocalizations.of(context);
    if (!_emailOk) {
      setState(() => _error = l10n.errEmailInvalid);
      return;
    }
    FocusScope.of(context).unfocus();
    setState(() {
      _loading = true;
      _error = null;
    });
    try {
      await ref.read(authRepositoryProvider).sendPasswordReset(_email.text.trim());
      if (mounted) setState(() => _sent = true);
    } on AuthFailure catch (f) {
      if (mounted) setState(() => _error = authFailureMessage(l10n, f.type));
    } catch (_) {
      if (mounted) setState(() => _error = l10n.errUnknown);
    } finally {
      if (mounted) setState(() => _loading = false);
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
              padding: EdgeInsets.fromLTRB(28, inset + 110, 28, 24),
              child: AnimatedSwitcher(
                duration: const Duration(milliseconds: 320),
                child: _sent ? _sentView(l10n) : _formView(l10n),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _formView(AppLocalizations l10n) {
    return Column(
      key: const ValueKey('form'),
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Text(l10n.forgotTitle, textAlign: TextAlign.center, style: Ob.title(28)),
        const SizedBox(height: 12),
        Text(
          l10n.forgotBody,
          textAlign: TextAlign.center,
          style: Ob.body(15, color: Ob.muted),
        ),
        const SizedBox(height: 26),
        FilevaTextField(
          controller: _email,
          label: l10n.authEmailLabel,
          hint: l10n.authHintEmail,
          icon: Icons.mail_outline_rounded,
          keyboardType: TextInputType.emailAddress,
          textInputAction: TextInputAction.done,
          autofillHints: const [AutofillHints.email],
          errorText: _error,
          enabled: !_loading,
          onChanged: (_) => setState(() => _error = null),
          onSubmitted: (_) => _send(),
        ),
        const SizedBox(height: 20),
        PrimaryButton(label: l10n.forgotSend, isLoading: _loading, onPressed: _send),
      ],
    );
  }

  Widget _sentView(AppLocalizations l10n) {
    return Column(
      key: const ValueKey('sent'),
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        const Center(
          child: SizedBox(
            width: 170,
            height: 120,
            child: CustomPaint(painter: _EnvelopePainter()),
          ),
        ),
        const SizedBox(height: 22),
        Text(l10n.forgotSentTitle, textAlign: TextAlign.center, style: Ob.title(26)),
        const SizedBox(height: 12),
        Text(
          l10n.forgotSentBody(_email.text.trim()),
          textAlign: TextAlign.center,
          style: Ob.body(15, color: Ob.muted),
        ),
        const SizedBox(height: 26),
        PrimaryButton(
          label: l10n.forgotBack,
          onPressed: () => Navigator.of(context).maybePop(),
        ),
      ],
    );
  }
}

/// Enveloppe aux bords cousus (points dorés) avec une coche.
class _EnvelopePainter extends CustomPainter {
  const _EnvelopePainter();

  void _dashed(Canvas canvas, Path path, Paint paint) {
    for (final m in path.computeMetrics()) {
      for (double d = 0; d < m.length; d += 11) {
        canvas.drawPath(m.extractPath(d, math.min(d + 6, m.length)), paint);
      }
    }
  }

  @override
  void paint(Canvas canvas, Size size) {
    final r = RRect.fromRectAndRadius(
      Rect.fromLTWH(8, 14, size.width - 16, size.height - 24),
      const Radius.circular(14),
    );
    canvas.drawRRect(
      r,
      Paint()..color = const Color(0xFFFFF3E2),
    );
    canvas.drawRRect(
      r,
      Paint()
        ..color = Ob.gold.withValues(alpha: 0.35)
        ..style = PaintingStyle.stroke
        ..strokeWidth = 8
        ..maskFilter = const MaskFilter.blur(BlurStyle.normal, 8),
    );
    final stitch = Paint()
      ..color = Ob.goldDark
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1.8
      ..strokeCap = StrokeCap.round;
    _dashed(canvas, Path()..addRRect(r.deflate(6)), stitch);

    // Rabat.
    final flap = Path()
      ..moveTo(r.left + 6, r.top + 8)
      ..lineTo(size.width / 2, size.height * 0.52)
      ..lineTo(r.right - 6, r.top + 8);
    _dashed(canvas, flap, stitch);

    // Coche.
    final c = Offset(size.width - 22, 18);
    canvas.drawCircle(c, 15, Paint()..color = const Color(0xFF3E9B5B));
    canvas.drawPath(
      Path()
        ..moveTo(c.dx - 6, c.dy)
        ..lineTo(c.dx - 1.5, c.dy + 5)
        ..lineTo(c.dx + 7, c.dy - 5),
      Paint()
        ..color = Colors.white
        ..style = PaintingStyle.stroke
        ..strokeWidth = 3
        ..strokeCap = StrokeCap.round
        ..strokeJoin = StrokeJoin.round,
    );
  }

  @override
  bool shouldRepaint(_EnvelopePainter old) => false;
}
