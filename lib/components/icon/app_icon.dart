// Flutter imports:
import 'package:flutter/material.dart';

// Package imports:
import 'package:flutter_svg/flutter_svg.dart';

// Project imports:
import 'package:uikit/gen/assets.gen.dart';

/// Default icon size from the 4Prep design system.
const kAppIconSize = 24.0;

/// Renders a design system icon from [UikitAssets.icons].
///
/// The icons are drawn with `currentColor`, so [color] and [size] default to
/// the ambient [IconTheme] (24px and the theme's icon color when not set).
/// That means an [AppIcon] passed to `Button.iconStart` / `Button.iconEnd`
/// gets the button's text color and 20px size automatically.
///
/// ```dart
/// AppIcon(UikitAssets.icons.arrowRight)
/// AppIcon(UikitAssets.icons.bell, size: 20, color: Colors.red)
/// ```
class AppIcon extends StatelessWidget {
  const AppIcon(
    this.icon, {
    this.size,
    this.color,
    this.semanticLabel,
    super.key,
  });

  final SvgGenImage icon;

  /// Defaults to [IconThemeData.size], then [kAppIconSize].
  final double? size;

  /// Defaults to [IconThemeData.color].
  final Color? color;

  final String? semanticLabel;

  @override
  Widget build(BuildContext context) {
    final iconTheme = IconTheme.of(context);
    final iconSize = size ?? iconTheme.size ?? kAppIconSize;
    final iconColor = color ?? iconTheme.color ?? const Color(0xFF0F1A17);

    return icon.svg(
      width: iconSize,
      height: iconSize,
      theme: SvgTheme(currentColor: iconColor),
      semanticsLabel: semanticLabel,
      excludeFromSemantics: semanticLabel == null,
    );
  }
}
