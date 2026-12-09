import 'package:flutter/material.dart';

import 'package:fileva/core/theme/fileva_palette.dart';

/// Logo FILÉVA (PNG détouré). Même `Hero` sur l'ouverture et l'écran de langue :
/// le logo glisse et se réduit d'un écran à l'autre.
/// En mode sombre (ou si [forceMedallion]), il repose sur un médaillon crème.
class FilevaLogo extends StatelessWidget {
  const FilevaLogo({
    super.key,
    this.size = 160,
    this.onLightBackground = false,
    this.forceMedallion = false,
    this.hero = true,
  });

  final double size;

  /// true quand l'écran a un fond clair quel que soit le thème (ouverture).
  final bool onLightBackground;

  /// Toujours afficher le médaillon crème (fond sombre du splash).
  final bool forceMedallion;

  /// false pour ne pas animer le logo d'un écran à l'autre.
  final bool hero;

  static const heroTag = 'fileva-logo';

  @override
  Widget build(BuildContext context) {
    final useMedallion = forceMedallion ||
        (Theme.of(context).brightness == Brightness.dark && !onLightBackground);
    final image = Image.asset(
      'assets/images/logo_fileva.png',
      width: size,
      height: size,
      fit: BoxFit.contain,
      semanticLabel: 'FILÉVA',
    );
    final content = useMedallion
        ? Container(
            padding: EdgeInsets.all(size * 0.08),
            decoration: BoxDecoration(
              color: FilevaPalette.logoCream,
              borderRadius: BorderRadius.circular(size * 0.26),
            ),
            child: image,
          )
        : image;
    return hero ? Hero(tag: heroTag, child: content) : content;
  }
}
