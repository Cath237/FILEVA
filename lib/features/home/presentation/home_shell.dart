import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'package:fileva/core/widgets/light_scope.dart';
import 'package:fileva/core/widgets/thread_page_route.dart';
import 'package:fileva/data/local/app_database.dart';
import 'package:fileva/features/auth/application/auth_providers.dart';
import 'package:fileva/features/auth/domain/auth_repository.dart';
import 'package:fileva/features/auth/presentation/auth_screen.dart';
import 'package:fileva/features/onboarding/presentation/widgets/onboarding_common.dart';
import 'package:fileva/features/profile/application/profile_providers.dart';
import 'package:fileva/features/profile/presentation/profile_setup_screen.dart';
import 'package:fileva/l10n/app_localizations.dart';

/// Application : en-tête de l'atelier + barre de navigation à 4 onglets.
/// Les onglets sont des emplacements « Bientôt disponible » pour l'instant.
class HomeShell extends ConsumerStatefulWidget {
  const HomeShell({super.key, required this.user});

  final AuthUser user;

  @override
  ConsumerState<HomeShell> createState() => _HomeShellState();
}

class _HomeShellState extends ConsumerState<HomeShell> {
  int _index = 0;

  @override
  Widget build(BuildContext context) =>
      LightScope(child: Builder(builder: _buildBody));

  Widget _buildBody(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final profile = ref.watch(profileProvider(widget.user.uid)).value;

    final tabs = <Widget>[
      _ComingSoonTab(
        icon: Icons.calendar_month_rounded,
        title: l10n.homeTabCalendar,
        body: l10n.comingSoonCalendar,
        badge: l10n.comingSoonBadge,
      ),
      _ComingSoonTab(
        icon: Icons.straighten_rounded,
        title: l10n.homeTabMeasures,
        body: l10n.comingSoonMeasures,
        badge: l10n.comingSoonBadge,
      ),
      _ComingSoonTab(
        icon: Icons.bar_chart_rounded,
        title: l10n.homeTabDashboard,
        body: l10n.comingSoonDashboard,
        badge: l10n.comingSoonBadge,
      ),
      _SettingsTab(user: widget.user, profile: profile),
    ];

    return Scaffold(
      backgroundColor: Ob.cream,
      body: Column(
        children: [
          _HomeHeader(profile: profile, fallbackName: widget.user.displayName),
          Expanded(
            child: AnimatedSwitcher(
              duration: const Duration(milliseconds: 250),
              child: KeyedSubtree(key: ValueKey(_index), child: tabs[_index]),
            ),
          ),
        ],
      ),
      bottomNavigationBar: NavigationBar(
        selectedIndex: _index,
        onDestinationSelected: (i) => setState(() => _index = i),
        backgroundColor: const Color(0xFFFFFAF2),
        indicatorColor: Ob.gold.withValues(alpha: 0.40),
        destinations: [
          NavigationDestination(
            icon: const Icon(Icons.calendar_month_outlined),
            selectedIcon: const Icon(Icons.calendar_month_rounded, color: Ob.brownDeep),
            label: l10n.homeTabCalendar,
          ),
          NavigationDestination(
            icon: const Icon(Icons.straighten_outlined),
            selectedIcon: const Icon(Icons.straighten_rounded, color: Ob.brownDeep),
            label: l10n.homeTabMeasures,
          ),
          NavigationDestination(
            icon: const Icon(Icons.bar_chart_outlined),
            selectedIcon: const Icon(Icons.bar_chart_rounded, color: Ob.brownDeep),
            label: l10n.homeTabDashboard,
          ),
          NavigationDestination(
            icon: const Icon(Icons.settings_outlined),
            selectedIcon: const Icon(Icons.settings_rounded, color: Ob.brownDeep),
            label: l10n.homeTabSettings,
          ),
        ],
      ),
    );
  }
}

/// Avatar rond : logo de l'atelier, ou pictogramme par défaut.
class _Avatar extends StatelessWidget {
  const _Avatar({required this.path, required this.size});

  final String? path;
  final double size;

  @override
  Widget build(BuildContext context) {
    final hasFile = path != null && File(path!).existsSync();
    return Container(
      width: size,
      height: size,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        border: Border.all(color: Ob.gold, width: 2),
      ),
      child: ClipOval(
        child: hasFile
            ? Image.file(File(path!), fit: BoxFit.cover)
            : ColoredBox(
                color: Ob.peach,
                child: Icon(Icons.storefront_rounded, size: size * 0.5, color: Ob.brown),
              ),
      ),
    );
  }
}

class _HomeHeader extends StatelessWidget {
  const _HomeHeader({required this.profile, required this.fallbackName});

  final Profile? profile;
  final String? fallbackName;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final top = MediaQuery.paddingOf(context).top;
    final owner = profile?.ownerName ?? fallbackName ?? '';
    final workshop = profile?.workshopName ?? '';

    return Container(
      padding: EdgeInsets.fromLTRB(20, top + 14, 20, 18),
      decoration: const BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: [Ob.brownDeep, Ob.brown],
        ),
        borderRadius: BorderRadius.vertical(bottom: Radius.circular(28)),
      ),
      child: Row(
        children: [
          _Avatar(path: profile?.logoLocalPath, size: 54),
          const SizedBox(width: 14),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  l10n.homeGreeting(owner.split(' ').first),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: Ob.title(20, color: Ob.cream),
                ),
                if (workshop.isNotEmpty)
                  Text(
                    workshop,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: Ob.body(14, weight: FontWeight.w700, color: Ob.goldLight),
                  ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _ComingSoonTab extends StatelessWidget {
  const _ComingSoonTab({
    required this.icon,
    required this.title,
    required this.body,
    required this.badge,
  });

  final IconData icon;
  final String title;
  final String body;
  final String badge;

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(32),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            IconBadge(icon: icon, size: 88),
            const SizedBox(height: 20),
            Text(title, textAlign: TextAlign.center, style: Ob.title(26)),
            const SizedBox(height: 10),
            Text(body, textAlign: TextAlign.center, style: Ob.body(15, color: Ob.muted)),
            const SizedBox(height: 16),
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 6),
              decoration: BoxDecoration(
                color: Ob.gold.withValues(alpha: 0.25),
                borderRadius: BorderRadius.circular(16),
              ),
              child: Text(
                badge,
                style: Ob.body(13, weight: FontWeight.w800, color: Ob.brownDeep),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _SettingsTab extends ConsumerWidget {
  const _SettingsTab({required this.user, required this.profile});

  final AuthUser user;
  final Profile? profile;

  Future<void> _signOut(BuildContext context, WidgetRef ref) async {
    final l10n = AppLocalizations.of(context);
    final ok = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: Text(l10n.settingsSignOutTitle),
        content: Text(l10n.settingsSignOutBody),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(context).pop(false),
            child: Text(l10n.cancel),
          ),
          TextButton(
            onPressed: () => Navigator.of(context).pop(true),
            child: Text(
              l10n.settingsSignOut,
              style: const TextStyle(color: Color(0xFFD9573F), fontWeight: FontWeight.w800),
            ),
          ),
        ],
      ),
    );
    if (ok != true) return;
    await ref.read(authRepositoryProvider).signOut();
    if (!context.mounted) return;
    Navigator.of(context).pushAndRemoveUntil<void>(
      ThreadPageRoute<void>(page: const AuthScreen()),
      (_) => false,
    );
  }

  Widget _line(IconData icon, String text) => Padding(
        padding: const EdgeInsets.only(top: 6),
        child: Row(
          children: [
            Icon(icon, size: 17, color: Ob.muted),
            const SizedBox(width: 8),
            Expanded(child: Text(text, style: Ob.body(14, color: Ob.ink))),
          ],
        ),
      );

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context);
    final p = profile;

    return ListView(
      padding: const EdgeInsets.fromLTRB(20, 22, 20, 24),
      children: [
        Text(l10n.settingsMyProfile, style: Ob.title(22)),
        const SizedBox(height: 12),
        Container(
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            color: const Color(0xFFFFFAF2),
            borderRadius: BorderRadius.circular(20),
            border: Border.all(color: Ob.gold.withValues(alpha: 0.5)),
            boxShadow: const [
              BoxShadow(color: Color(0x26B9741F), blurRadius: 12, offset: Offset(0, 4)),
            ],
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  _Avatar(path: p?.logoLocalPath, size: 64),
                  const SizedBox(width: 14),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          p?.workshopName ?? '',
                          style: Ob.title(18),
                          maxLines: 2,
                          overflow: TextOverflow.ellipsis,
                        ),
                        Text(
                          p?.ownerName ?? user.displayName ?? '',
                          style: Ob.body(14, color: Ob.muted),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
              if ((p?.phone ?? '').isNotEmpty) _line(Icons.phone_rounded, p!.phone!),
              if ((p?.address ?? '').isNotEmpty) _line(Icons.place_outlined, p!.address!),
              if ((user.email ?? '').isNotEmpty) _line(Icons.mail_outline_rounded, user.email!),
            ],
          ),
        ),
        const SizedBox(height: 14),
        OutlinedButton.icon(
          onPressed: () => Navigator.of(context).push<void>(
            MaterialPageRoute<void>(
              builder: (_) => ProfileSetupScreen(user: user, editing: true),
            ),
          ),
          icon: const Icon(Icons.edit_rounded, color: Ob.brown),
          label: Text(
            l10n.settingsEditProfile,
            style: Ob.body(15.5, weight: FontWeight.w800, color: Ob.brown),
          ),
          style: OutlinedButton.styleFrom(
            minimumSize: const Size.fromHeight(50),
            side: const BorderSide(color: Ob.brown, width: 1.5),
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
          ),
        ),
        const SizedBox(height: 10),
        TextButton.icon(
          onPressed: () => _signOut(context, ref),
          icon: const Icon(Icons.logout_rounded, color: Color(0xFFD9573F)),
          label: Text(
            l10n.settingsSignOut,
            style: Ob.body(15.5, weight: FontWeight.w800, color: const Color(0xFFD9573F)),
          ),
        ),
      ],
    );
  }
}
