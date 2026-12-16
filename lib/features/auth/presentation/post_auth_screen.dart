import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'package:fileva/core/widgets/fileva_logo.dart';
import 'package:fileva/core/widgets/light_scope.dart';
import 'package:fileva/core/widgets/thread_loader.dart';
import 'package:fileva/features/auth/application/auth_providers.dart';
import 'package:fileva/features/auth/presentation/auth_screen.dart';
import 'package:fileva/features/home/presentation/home_shell.dart';
import 'package:fileva/features/onboarding/presentation/widgets/onboarding_common.dart';
import 'package:fileva/features/profile/application/profile_providers.dart';
import 'package:fileva/features/profile/presentation/profile_setup_screen.dart';

/// Écran de passage après la connexion : si l'atelier est déjà configuré sur
/// cet appareil → application ; sinon → saisie du profil.
class PostAuthScreen extends ConsumerStatefulWidget {
  const PostAuthScreen({super.key});

  @override
  ConsumerState<PostAuthScreen> createState() => _PostAuthScreenState();
}

class _PostAuthScreenState extends ConsumerState<PostAuthScreen> {
  @override
  void initState() {
    super.initState();
    unawaited(_decide());
  }

  Future<void> _decide() async {
    final user = ref.read(authRepositoryProvider).currentUser;
    Widget next;
    if (user == null) {
      next = const AuthScreen();
    } else {
      final profile = await ref.read(profileRepositoryProvider).find(user.uid);
      final configured = profile != null && (profile.workshopName ?? '').isNotEmpty;
      next = configured ? HomeShell(user: user) : ProfileSetupScreen(user: user);
    }
    if (!mounted) return;
    Navigator.of(context).pushReplacement(
      PageRouteBuilder<void>(
        transitionDuration: const Duration(milliseconds: 450),
        pageBuilder: (_, _, _) => next,
        transitionsBuilder: (_, animation, _, child) =>
            FadeTransition(opacity: animation, child: child),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return LightScope(
      child: const Scaffold(
        backgroundColor: Ob.cream,
        body: Center(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              FilevaLogo(size: 140, onLightBackground: true, hero: false),
              SizedBox(height: 24),
              ThreadLoader(color: Ob.brown),
            ],
          ),
        ),
      ),
    );
  }
}
