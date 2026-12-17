import 'dart:io';

import 'package:flutter/material.dart';

import 'package:fileva/features/onboarding/presentation/widgets/onboarding_common.dart';

/// Avatar rond : logo de l'atelier, ou pictogramme par défaut, cerclé d'or.
class ProfileAvatar extends StatelessWidget {
  const ProfileAvatar({
    super.key,
    required this.path,
    required this.size,
    this.glow = false,
  });

  final String? path;
  final double size;

  /// Halo doré autour de l'avatar (en-tête).
  final bool glow;

  @override
  Widget build(BuildContext context) {
    final hasFile = path != null && File(path!).existsSync();
    return Container(
      width: size,
      height: size,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        border: Border.all(color: Ob.gold, width: 2.2),
        boxShadow: glow
            ? [
                BoxShadow(
                  color: Ob.gold.withValues(alpha: 0.45),
                  blurRadius: 18,
                  spreadRadius: 1,
                ),
              ]
            : null,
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
