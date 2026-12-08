import 'package:flutter/material.dart';

import 'package:fileva/core/theme/fileva_palette.dart';

/// Logo FILÉVA (PNG détouré). Même `Hero` sur l'intro et l'écran de langue :
/// le logo glisse et se réduit d'un écran à l'autre.
/// En mode sombre, il repose sur un médaillon crème pour rester lisible.
class FilevaLogo extends StatelessWidget {
  const FilevaLogo({
    super.key,
    this.size = 160,
    this.onLightBackground = false,
  });

  final double size;

  /// true quand l'écran a un fond clair quel que soit le thème (intro).
  final bool onLightBackground;

  static const heroTag = 'fileva-logo';

  @override
  Widget build(BuildContext context) {
    final useMedallion =
        Theme.of(context).brightness == Brightness.dark && !onLightBackground;
    final image = Image.asset(
      'assets/images/logo_fileva.png',
      width: size,
      height: size,
      fit: BoxFit.contain,
      semanticLabel: 'FILÉVA',
    );
    return Hero(
      tag: heroTag,
      child: useMedallion
          ? Container(
              padding: EdgeInsets.all(size * 0.08),
              decoration: BoxDecoration(
                color: FilevaPalette.logoCream,
                borderRadius: BorderRadius.circular(size * 0.26),
              ),
              child: image,
            )
          : image,
    );
  }
}
