// Flutter imports:
import 'package:flutter/material.dart';

// Project imports:
import 'package:uikit/theme/color_theme_data.dart';
import 'package:uikit/theme/radii/uikit_radii.dart';

/// A gray bar standing in for text or a block while content loads; as
/// wide as it may be without a [width].
class SkeletonBar extends StatelessWidget {
  const SkeletonBar({required this.height, this.width, super.key});

  final double height;
  final double? width;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: width,
      height: height,
      decoration: BoxDecoration(
        color: context.surfaceColors.grey,
        borderRadius: BorderRadius.circular(context.radii.md),
      ),
    );
  }
}
