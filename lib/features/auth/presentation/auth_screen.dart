import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'package:fileva/core/theme/fileva_palette.dart';
import 'package:fileva/core/widgets/fileva_text_field.dart';
import 'package:fileva/core/widgets/light_scope.dart';
import 'package:fileva/core/widgets/primary_button.dart';
import 'package:fileva/core/widgets/stitched_divider.dart';
import 'package:fileva/core/widgets/thread_page_route.dart';
import 'package:fileva/features/auth/application/auth_providers.dart';
import 'package:fileva/features/auth/domain/auth_repository.dart';
import 'package:fileva/features/auth/presentation/auth_messages.dart';
import 'package:fileva/features/auth/presentation/forgot_password_screen.dart';
import 'package:fileva/features/auth/presentation/otp_screen.dart';
import 'package:fileva/features/auth/presentation/post_auth_screen.dart';
import 'package:fileva/features/auth/presentation/widgets/auth_header.dart';
import 'package:fileva/features/auth/presentation/widgets/auth_widgets.dart';
import 'package:fileva/features/auth/presentation/widgets/country_picker.dart';
import 'package:fileva/features/onboarding/presentation/widgets/onboarding_common.dart';
import 'package:fileva/l10n/app_localizations.dart';

/// Écran d'authentification : Connexion / Création de compte,
/// par téléphone (code SMS), email + mot de passe, ou Google.
class AuthScreen extends ConsumerStatefulWidget {
  const AuthScreen({super.key});

  @override
  ConsumerState<AuthScreen> createState() => _AuthScreenState();
}

class _AuthScreenState extends ConsumerState<AuthScreen>
    with SingleTickerProviderStateMixin {
  late final AnimationController _enter = AnimationController(
    vsync: this,
    duration: const Duration(milliseconds: 450),
  )..forward();
  late final Animation<Offset> _slide = Tween<Offset>(
    begin: const Offset(0, 1),
    end: Offset.zero,
  ).animate(CurvedAnimation(parent: _enter, curve: Curves.easeOutCubic));

  int _tab = 0; // 0 connexion, 1 création
  int _method = 0; // 0 téléphone, 1 email
  Country _country = countries.first;

  final _name = TextEditingController();
  final _phone = TextEditingController();
  final _email = TextEditingController();
  final _password = TextEditingController();

  bool _showPassword = false;
  bool _accepted = false;
  bool _loading = false;

  String? _nameError;
  String? _phoneError;
  String? _emailError;
  String? _passwordError;

  @override
  void dispose() {
    _enter.dispose();
    _name.dispose();
    _phone.dispose();
    _email.dispose();
    _password.dispose();
    super.dispose();
  }

  // ---------- validation ----------
  String get _phoneDigits {
    var d = _phone.text.replaceAll(RegExp(r'\D'), '');
    if (d.startsWith('0')) d = d.substring(1);
    return d;
  }

  bool get _phoneOk => _phoneDigits.length >= 8 && _phoneDigits.length <= 12;
  bool get _emailOk =>
      RegExp(r'^[^@\s]+@[^@\s]+\.[^@\s]{2,}$').hasMatch(_email.text.trim());
  bool get _passwordOk => _password.text.length >= 8;
  bool get _nameOk => _name.text.trim().length >= 2;
  String get _e164 => '${_country.dial}$_phoneDigits';
  String get _phoneDisplay => '${_country.dial} ${_phone.text.trim()}';

  bool get _signUpValid =>
      _nameOk &&
      (_method == 0 ? _phoneOk : (_emailOk && _passwordOk)) &&
      _accepted;

  void _clearErrors() {
    _nameError = null;
    _phoneError = null;
    _emailError = null;
    _passwordError = null;
  }

  // ---------- exécution ----------
  Future<void> _run(Future<void> Function() action) async {
    if (_loading) return;
    FocusScope.of(context).unfocus();
    setState(() => _loading = true);
    try {
      await action();
    } on AuthFailure catch (f) {
      _handleFailure(f);
    } catch (_) {
      if (mounted) _snack(AppLocalizations.of(context).errUnknown);
    } finally {
      if (mounted) setState(() => _loading = false);
    }
  }

  void _handleFailure(AuthFailure f) {
    if (!mounted) return;
    // Fenêtre Google fermée : l'utilisatrice a renoncé, aucun message.
    if (f.type == AuthFailureType.cancelled) return;
    final l10n = AppLocalizations.of(context);
    final msg = authFailureMessage(l10n, f.type);
    HapticFeedback.mediumImpact();
    switch (f.type) {
      case AuthFailureType.invalidPhone:
        setState(() => _phoneError = msg);
      case AuthFailureType.invalidEmail:
        setState(() => _emailError = msg);
      case AuthFailureType.weakPassword:
      case AuthFailureType.wrongCredentials:
        setState(() => _passwordError = msg);
      case AuthFailureType.accountExists:
        _snack(
          msg,
          actionLabel: l10n.authSignInButton,
          onAction: () => setState(() {
            _tab = 0;
            _clearErrors();
          }),
        );
      default:
        _snack(msg);
    }
  }

  void _snack(String text, {String? actionLabel, VoidCallback? onAction}) {
    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(
        SnackBar(
          content: Text(text),
          behavior: SnackBarBehavior.floating,
          action: actionLabel == null
              ? null
              : SnackBarAction(label: actionLabel, onPressed: onAction ?? () {}),
        ),
      );
  }

  void _goHome() {
    if (!mounted) return;
    Navigator.of(context).pushAndRemoveUntil<void>(
      ThreadPageRoute<void>(page: const PostAuthScreen()),
      (_) => false,
    );
  }

  void _openOtp(String verificationId, {String? displayName}) {
    if (!mounted) return;
    unawaited(
      Navigator.of(context).push<void>(
        MaterialPageRoute<void>(
          builder: (_) => OtpScreen(
            phoneE164: _e164,
            phoneDisplay: _phoneDisplay,
            verificationId: verificationId,
            displayName: displayName,
          ),
        ),
      ),
    );
  }

  // ---------- actions ----------
  Future<void> _submitSignIn() async {
    final l10n = AppLocalizations.of(context);
    setState(_clearErrors);
    if (_method == 0) {
      if (!_phoneOk) {
        setState(() => _phoneError = l10n.errPhoneInvalid);
        return;
      }
      await _run(() async {
        final id = await ref.read(authRepositoryProvider).sendPhoneCode(_e164);
        _openOtp(id);
      });
    } else {
      if (!_emailOk) {
        setState(() => _emailError = l10n.errEmailInvalid);
        return;
      }
      if (!_passwordOk) {
        setState(() => _passwordError = l10n.errPasswordShort);
        return;
      }
      await _run(() async {
        await ref
            .read(authRepositoryProvider)
            .signInWithEmail(_email.text.trim(), _password.text);
        _goHome();
      });
    }
  }

  Future<void> _submitSignUp() async {
    final l10n = AppLocalizations.of(context);
    setState(_clearErrors);
    if (!_nameOk) {
      setState(() => _nameError = l10n.errNameShort);
      return;
    }
    if (_method == 0) {
      if (!_phoneOk) {
        setState(() => _phoneError = l10n.errPhoneInvalid);
        return;
      }
      await _run(() async {
        final id = await ref.read(authRepositoryProvider).sendPhoneCode(_e164);
        _openOtp(id, displayName: _name.text.trim());
      });
    } else {
      if (!_emailOk) {
        setState(() => _emailError = l10n.errEmailInvalid);
        return;
      }
      if (!_passwordOk) {
        setState(() => _passwordError = l10n.errPasswordShort);
        return;
      }
      await _run(() async {
        await ref.read(authRepositoryProvider).signUpWithEmail(
              name: _name.text.trim(),
              email: _email.text.trim(),
              password: _password.text,
            );
        _goHome();
      });
    }
  }

  Future<void> _google() => _run(() async {
        await ref.read(authRepositoryProvider).signInWithGoogle();
        _goHome();
      });

  Future<void> _pickCountry() async {
    final c = await showCountryPicker(context, _country);
    if (c != null) setState(() => _country = c);
  }

  bool get _keyboardOpen => MediaQuery.viewInsetsOf(context).bottom > 0;

  // ---------- champs ----------
  Widget _phoneField(AppLocalizations l10n) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        FieldLabel(l10n.authPhoneLabel, isError: _phoneError != null),
        Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        CountryChip(country: _country, onTap: _pickCountry),
        const SizedBox(width: 10),
        Expanded(
          child: FilevaTextField(
            controller: _phone,
            hint: l10n.authHintPhone,
            icon: Icons.phone_rounded,
            keyboardType: TextInputType.phone,
            textInputAction: TextInputAction.done,
            autofillHints: const [AutofillHints.telephoneNumberNational],
            errorText: _phoneError,
            enabled: !_loading,
            onChanged: (_) => setState(() => _phoneError = null),
            onSubmitted: (_) =>
                _tab == 0 ? _submitSignIn() : (_signUpValid ? _submitSignUp() : null),
          ),
        ),
      ],
        ),
      ],
    );
  }

  Widget _emailField(AppLocalizations l10n) {
    return FilevaTextField(
      controller: _email,
      label: l10n.authEmailLabel,
      hint: l10n.authHintEmail,
      icon: Icons.mail_outline_rounded,
      keyboardType: TextInputType.emailAddress,
      textInputAction: TextInputAction.next,
      autofillHints: const [AutofillHints.email],
      errorText: _emailError,
      enabled: !_loading,
      onChanged: (_) => setState(() => _emailError = null),
    );
  }

  Widget _passwordField(AppLocalizations l10n) {
    return FilevaTextField(
      controller: _password,
      label: l10n.authPasswordLabel,
      hint: l10n.authHintPassword,
      icon: Icons.lock_outline_rounded,
      obscure: !_showPassword,
      textInputAction: TextInputAction.done,
      autofillHints: [_tab == 0 ? AutofillHints.password : AutofillHints.newPassword],
      errorText: _passwordError,
      enabled: !_loading,
      suffix: IconButton(
        icon: Icon(
          _showPassword ? Icons.visibility_off_rounded : Icons.visibility_rounded,
          color: Ob.muted,
        ),
        onPressed: () => setState(() => _showPassword = !_showPassword),
      ),
      onChanged: (_) => setState(() => _passwordError = null),
      onSubmitted: (_) => _tab == 0
          ? _submitSignIn()
          : (_signUpValid ? _submitSignUp() : null),
    );
  }

  // ---------- formulaires ----------
  Widget _signInForm(AppLocalizations l10n, bool online) {
    return Column(
      key: const ValueKey('signin'),
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        if (!_keyboardOpen) ...[
          Text(l10n.authWelcomeBack, style: Ob.title(24)),
          const SizedBox(height: 16),
        ],
        MethodPills(
          index: _method,
          onChanged: (i) => setState(() {
            _method = i;
            _clearErrors();
          }),
          phoneLabel: l10n.authMethodPhone,
          emailLabel: l10n.authMethodEmail,
        ),
        const SizedBox(height: 16),
        if (_method == 0) ...[
          _phoneField(l10n),
          const SizedBox(height: 18),
          PrimaryButton(
            label: l10n.authGetCode,
            isLoading: _loading,
            onPressed: online ? _submitSignIn : null,
          ),
        ] else ...[
          _emailField(l10n),
          const SizedBox(height: 12),
          _passwordField(l10n),
          Align(
            alignment: Alignment.centerRight,
            child: TextButton(
              onPressed: _loading
                  ? null
                  : () => Navigator.of(context).push<void>(
                        MaterialPageRoute<void>(
                          builder: (_) =>
                              ForgotPasswordScreen(initialEmail: _email.text.trim()),
                        ),
                      ),
              child: Text(
                l10n.authForgotPassword,
                style: Ob.body(14, weight: FontWeight.w800, color: Ob.goldDark),
              ),
            ),
          ),
          PrimaryButton(
            label: l10n.authSignInButton,
            isLoading: _loading,
            onPressed: online ? _submitSignIn : null,
          ),
        ],
        const SizedBox(height: 18),
        OrDivider(label: l10n.authOr),
        const SizedBox(height: 18),
        GoogleButton(
          label: l10n.authGoogle,
          onPressed: (online && !_loading) ? _google : null,
        ),
        const SizedBox(height: 16),
        _switchLink(l10n.authNoAccount, l10n.authTabSignUp, 1),
      ],
    );
  }

  Widget _signUpForm(AppLocalizations l10n, bool online) {
    return Column(
      key: const ValueKey('signup'),
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        if (!_keyboardOpen) ...[
          Text(l10n.authWelcomeWorkshop, style: Ob.title(24)),
          const SizedBox(height: 16),
        ],
        FilevaTextField(
          controller: _name,
          label: l10n.authFullNameLabel,
          hint: l10n.authHintName,
          icon: Icons.person_outline_rounded,
          textInputAction: TextInputAction.next,
          autofillHints: const [AutofillHints.name],
          errorText: _nameError,
          enabled: !_loading,
          onChanged: (_) => setState(() => _nameError = null),
        ),
        const SizedBox(height: 12),
        MethodPills(
          index: _method,
          onChanged: (i) => setState(() {
            _method = i;
            _clearErrors();
          }),
          phoneLabel: l10n.authMethodPhone,
          emailLabel: l10n.authMethodEmail,
        ),
        const SizedBox(height: 12),
        if (_method == 0)
          _phoneField(l10n)
        else ...[
          _emailField(l10n),
          const SizedBox(height: 12),
          _passwordField(l10n),
          const SizedBox(height: 8),
          PasswordStrength(
            password: _password.text,
            weak: l10n.authStrengthWeak,
            medium: l10n.authStrengthMedium,
            strong: l10n.authStrengthStrong,
          ),
        ],
        const SizedBox(height: 14),
        InkWell(
          borderRadius: BorderRadius.circular(8),
          onTap: () => setState(() => _accepted = !_accepted),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Checkbox(
                value: _accepted,
                activeColor: Ob.brown,
                visualDensity: VisualDensity.compact,
                onChanged: (v) => setState(() => _accepted = v ?? false),
              ),
              Expanded(
                child: Padding(
                  padding: const EdgeInsets.only(top: 9),
                  child: Text.rich(
                    TextSpan(
                      style: Ob.body(13, height: 1.3),
                      children: [
                        TextSpan(text: l10n.authTermsPrefix),
                        TextSpan(
                          text: l10n.authTermsLink1,
                          style: Ob.body(13, weight: FontWeight.w800, color: Ob.goldDark),
                        ),
                        TextSpan(text: l10n.authTermsAnd),
                        TextSpan(
                          text: l10n.authTermsLink2,
                          style: Ob.body(13, weight: FontWeight.w800, color: Ob.goldDark),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: 10),
        PrimaryButton(
          label: _method == 0 ? l10n.authGetCode : l10n.authCreateButton,
          isLoading: _loading,
          onPressed: (online && _signUpValid) ? _submitSignUp : null,
        ),
        const SizedBox(height: 18),
        OrDivider(label: l10n.authOr),
        const SizedBox(height: 18),
        GoogleButton(
          label: l10n.authGoogle,
          onPressed: (online && !_loading) ? _google : null,
        ),
        const SizedBox(height: 16),
        _switchLink(l10n.authHaveAccount, l10n.authTabSignIn, 0),
      ],
    );
  }

  Widget _switchLink(String text, String action, int target) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Text(text, style: Ob.body(14, color: Ob.muted)),
        TextButton(
          onPressed: _loading
              ? null
              : () => setState(() {
                    _tab = target;
                    _clearErrors();
                  }),
          child: Text(
            action,
            style: Ob.body(14, weight: FontWeight.w800, color: Ob.goldDark),
          ),
        ),
      ],
    );
  }

  @override
  Widget build(BuildContext context) =>
      LightScope(child: Builder(builder: _buildBody));

  Widget _buildBody(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final online = ref.watch(isOnlineProvider).value ?? true;
    final size = MediaQuery.sizeOf(context);
    final keyboardOpen = MediaQuery.viewInsetsOf(context).bottom > 0;
    final headerHeight = size.height * 0.30;
    final p = FilevaPalette.light;

    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: SystemUiOverlayStyle.light,
      child: Scaffold(
        backgroundColor: Ob.brownDeep,
        resizeToAvoidBottomInset: true,
        body: Column(
          children: [
            // L'en-tête se replie quand le clavier s'ouvre.
            AnimatedContainer(
              duration: const Duration(milliseconds: 250),
              curve: Curves.easeOut,
              height: keyboardOpen ? 0 : headerHeight,
              clipBehavior: Clip.hardEdge,
              decoration: const BoxDecoration(),
              child: OverflowBox(
                alignment: Alignment.topCenter,
                maxHeight: headerHeight,
                child: SizedBox(
                  height: headerHeight,
                  child: AuthHeader(slogan: l10n.appSlogan),
                ),
              ),
            ),
            Expanded(
              child: SlideTransition(
                position: _slide,
                child: Container(
                  width: double.infinity,
                  decoration: BoxDecoration(
                    color: p.surface,
                    borderRadius: const BorderRadius.vertical(top: Radius.circular(28)),
                  ),
                  child: ClipRRect(
                    borderRadius: const BorderRadius.vertical(top: Radius.circular(28)),
                    child: SafeArea(
                      top: false,
                      child: SingleChildScrollView(
                        padding: const EdgeInsets.fromLTRB(24, 14, 24, 24),
                        keyboardDismissBehavior:
                            ScrollViewKeyboardDismissBehavior.onDrag,
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.stretch,
                          children: [
                            const StitchedDivider(),
                            const SizedBox(height: 8),
                            if (!online) ...[
                              OfflineBanner(text: l10n.authOfflineBanner),
                              const SizedBox(height: 12),
                            ],
                            AuthTabs(
                              index: _tab,
                              labels: [l10n.authTabSignIn, l10n.authTabSignUp],
                              onChanged: (i) => setState(() {
                                _tab = i;
                                _clearErrors();
                              }),
                            ),
                            const SizedBox(height: 18),
                            AnimatedSwitcher(
                              duration: const Duration(milliseconds: 260),
                              switchInCurve: Curves.easeOutCubic,
                              transitionBuilder: (child, animation) => FadeTransition(
                                opacity: animation,
                                child: SlideTransition(
                                  position: Tween<Offset>(
                                    begin: const Offset(0, 0.04),
                                    end: Offset.zero,
                                  ).animate(animation),
                                  child: child,
                                ),
                              ),
                              child: _tab == 0
                                  ? _signInForm(l10n, online)
                                  : _signUpForm(l10n, online),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
