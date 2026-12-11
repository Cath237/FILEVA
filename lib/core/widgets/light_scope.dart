import 'package:flutter/material.dart';

import 'package:fileva/core/theme/app_theme.dart';

/// Force le thème clair (palette brun/or) pour un écran : le mode sombre du
/// téléphone ne rend plus les champs noirs sur la carte crème.
class LightScope extends StatelessWidget {
  const LightScope({super.key, required this.child});

  final Widget child;

  static final ThemeData _theme = AppTheme.light();

  @override
  Widget build(BuildContext context) => Theme(data: _theme, child: child);
}
