import 'dart:async';
import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'package:fileva/core/widgets/light_scope.dart';
import 'package:fileva/core/widgets/thread_page_route.dart';
import 'package:fileva/features/auth/application/auth_providers.dart';
import 'package:fileva/features/auth/domain/auth_repository.dart';
import 'package:fileva/features/auth/presentation/auth_messages.dart';
import 'package:fileva/features/auth/presentation/post_auth_screen.dart';
import 'package:fileva/features/onboarding/presentation/widgets/onboarding_common.dart';
import 'package:fileva/features/onboarding/presentation/widgets/onboarding_painters.dart';
import 'package:fileva/l10n/app_localizations.dart';

/// Saisie du code SMS à 6 chiffres : validation automatique, secousse en cas
/// d'erreur, renvoi possible après 60 secondes.
class OtpScreen extends ConsumerStatefulWidget {
  const OtpScreen({
    super.key,
    required this.phoneE164,
    required this.phoneDisplay,
    required this.verificationId,
    this.displayName,
  });

  final String phoneE164;
  final String phoneDisplay;
  final String verificationId;
  final String? displayName;

  @override
  ConsumerState<OtpScreen> createState() => _OtpScreenState();
}

class _OtpScreenState extends ConsumerState<OtpScreen>
    with SingleTickerProviderStateMixin {
  static const int _length = 6;

  final _code = TextEditingController();
  final _focus = FocusNode();
  late final AnimationController _shake = AnimationController(
    vsync: this,
    duration: const Duration(milliseconds: 420),
  );

  late String _verificationId = widget.verificationId;
  Timer? _timer;
  StreamSubscription<bool>? _authSub;
  bool _navigated = false;
  int _seconds = 60;
  bool _error = false;
  bool _loading = false;

  @override
  void initState() {
    super.initState();
    _startTimer();
    // Android peut détecter le SMS et connecter tout seul.
    _authSub = ref.read(authRepositoryProvider).authStateChanges().listen((signedIn) {
      if (signedIn) _goHome();
    });
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (mounted) _focus.requestFocus();
    });
  }

  @override
  void dispose() {
    _timer?.cancel();
    _authSub?.cancel();
    _shake.dispose();
    _code.dispose();
    _focus.dispose();
    super.dispose();
  }

  void _startTimer() {
    _timer?.cancel();
    setState(() => _seconds = 60);
    _timer = Timer.periodic(const Duration(seconds: 1), (t) {
      if (!mounted) return;
      if (_seconds <= 1) {
        t.cancel();
        setState(() => _seconds = 0);
      } else {
        setState(() => _seconds--);
      }
    });
  }

  void _goHome() {
    if (_navigated || !mounted) return;
    _navigated = true;
    Navigator.of(context).pushAndRemoveUntil<void>(
      ThreadPageRoute<void>(page: const PostAuthScreen()),
      (_) => false,
    );
  }

  Future<void> _verify() async {
    if (_loading) return;
    setState(() {
      _loading = true;
      _error = false;
    });
    try {
      await ref.read(authRepositoryProvider).confirmPhoneCode(
            _verificationId,
            _code.text,
            displayName: widget.displayName,
          );
      _goHome();
    } on AuthFailure catch (f) {
      if (!mounted) return;
      HapticFeedback.heavyImpact();
      setState(() {
        _error = true;
        _code.clear();
      });
      unawaited(_shake.forward(from: 0));
      ScaffoldMessenger.of(context)
        ..hideCurrentSnackBar()
        ..showSnackBar(
          SnackBar(
            content: Text(authFailureMessage(AppLocalizations.of(context), f.type)),
            behavior: SnackBarBehavior.floating,
          ),
        );
    } catch (_) {
      if (mounted) {
        setState(() => _code.clear());
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(AppLocalizations.of(context).errUnknown),
            behavior: SnackBarBehavior.floating,
          ),
        );
      }
    } finally {
      if (mounted) setState(() => _loading = false);
    }
  }

  Future<void> _resend() async {
    try {
      final id =
          await ref.read(authRepositoryProvider).sendPhoneCode(widget.phoneE164);
      if (!mounted) return;
      _verificationId = id;
      _startTimer();
    } catch (_) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(AppLocalizations.of(context).errUnknown),
            behavior: SnackBarBehavior.floating,
          ),
        );
      }
    }
  }

  Widget _box(int i) {
    final text = _code.text;
    final char = i < text.length ? text[i] : '';
    final active = i == text.length && _focus.hasFocus && !_loading;
    final borderColor = _error
        ? const Color(0xFFD9573F)
        : (active ? Ob.gold : (char.isNotEmpty ? Ob.brown : Ob.muted.withValues(alpha: 0.5)));
    return AnimatedContainer(
      duration: const Duration(milliseconds: 180),
      width: 46,
      height: 58,
      alignment: Alignment.center,
      decoration: BoxDecoration(
        color: const Color(0xFFFFFAF2),
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: borderColor, width: active ? 2.2 : 1.5),
        boxShadow: active
            ? const [BoxShadow(color: Color(0x40E9A653), blurRadius: 10)]
            : null,
      ),
      child: AnimatedSwitcher(
        duration: const Duration(milliseconds: 180),
        transitionBuilder: (child, anim) => ScaleTransition(
          scale: CurvedAnimation(parent: anim, curve: Curves.easeOutBack),
          child: FadeTransition(opacity: anim, child: child),
        ),
        child: Text(
          char,
          key: ValueKey('$i$char'),
          style: Ob.title(26),
        ),
      ),
    );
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
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Text(l10n.otpTitle, textAlign: TextAlign.center, style: Ob.title(28)),
                  const SizedBox(height: 10),
                  Text(
                    l10n.otpSentTo(widget.phoneDisplay),
                    textAlign: TextAlign.center,
                    style: Ob.body(15, color: Ob.muted),
                  ),
                  TextButton(
                    onPressed: () => Navigator.of(context).maybePop(),
                    child: Text(
                      l10n.otpChangeNumber,
                      style: Ob.body(14, weight: FontWeight.w800, color: Ob.goldDark),
                    ),
                  ),
                  const SizedBox(height: 18),
                  AnimatedBuilder(
                    animation: _shake,
                    builder: (context, child) => Transform.translate(
                      offset: Offset(
                        math.sin(_shake.value * math.pi * 6) * 10 * (1 - _shake.value),
                        0,
                      ),
                      child: child,
                    ),
                    child: GestureDetector(
                      behavior: HitTestBehavior.opaque,
                      onTap: () => _focus.requestFocus(),
                      child: Stack(
                        alignment: Alignment.center,
                        children: [
                          // Champ réel (invisible) : clavier, collage, saisie automatique.
                          SizedBox(
                            width: 1,
                            height: 1,
                            child: Opacity(
                              opacity: 0,
                              child: TextField(
                                controller: _code,
                                focusNode: _focus,
                                keyboardType: TextInputType.number,
                                maxLength: _length,
                                autofillHints: const [AutofillHints.oneTimeCode],
                                inputFormatters: [FilteringTextInputFormatter.digitsOnly],
                                onChanged: (v) {
                                  setState(() => _error = false);
                                  if (v.length == _length) _verify();
                                },
                              ),
                            ),
                          ),
                          AnimatedBuilder(
                            animation: Listenable.merge([_code, _focus]),
                            builder: (context, _) => Row(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                for (var i = 0; i < _length; i++) ...[
                                  if (i > 0) const SizedBox(width: 8),
                                  _box(i),
                                ],
                              ],
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                  const SizedBox(height: 28),
                  Center(
                    child: _loading
                        ? const SizedBox(
                            width: 26,
                            height: 26,
                            child: CircularProgressIndicator(strokeWidth: 2.5, color: Ob.gold),
                          )
                        : (_seconds > 0
                            ? Text(
                                l10n.otpResendIn(_seconds),
                                style: Ob.body(14.5, weight: FontWeight.w700, color: Ob.muted),
                              )
                            : TextButton(
                                onPressed: _resend,
                                child: Text(
                                  l10n.otpResend,
                                  style: Ob.body(15, weight: FontWeight.w800, color: Ob.goldDark),
                                ),
                              )),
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
