// Flutter imports:
import 'package:flutter/material.dart';

// Project imports:
import 'package:uikit/components/icon/app_icon.dart';
import 'package:uikit/gen/assets.gen.dart';
import 'package:uikit/theme/radii/uikit_radii.dart';

const _iconSize = 20.0;

/// An icon on a small rounded square, e.g. at the start of a list row.
class IconTile extends StatelessWidget {
  const IconTile({
    required this.icon,
    required this.color,
    required this.background,
    this.size = 40,
    this.radius,
    super.key,
  });

  final SvgGenImage icon;
  final Color color;
  final Color background;

  /// The side of the square; the icon in it is always 20px.
  final double size;

  /// `context.radii.md` when `null`.
  final double? radius;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: size,
      height: size,
      alignment: Alignment.center,
      decoration: BoxDecoration(
        color: background,
        borderRadius: BorderRadius.circular(radius ?? context.radii.md),
      ),
      child: AppIcon(icon, size: _iconSize, color: color),
    );
  }
}
