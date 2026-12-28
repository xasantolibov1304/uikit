// Flutter imports:
import 'package:flutter/material.dart';

// Project imports:
import 'package:uikit/theme/gradients/shimmer_gradient_colors.dart';
import 'package:uikit/theme/palette.dart';

final lightShimmerGradientColors =
    _generatePaletteFromBrightness(Brightness.light);
final darkShimmerGradientColors =
    _generatePaletteFromBrightness(Brightness.dark);

ShimmerGradientColors _generatePaletteFromBrightness(Brightness brightness) {
  if (brightness == Brightness.light) {
    return ShimmerGradientColors(
      primaryStart: const Color(0xFFDFE7E4),
      primaryCenter: const Color(0xFFF0F4F2),
      primaryEnd: const Color(0xFFDFE7E4),
      secondaryStart: Palette.gray[10]!,
      secondaryCenter: Palette.gray[10]!,
      secondaryEnd: Palette.gray[10]!,
    );
  } else {
    return ShimmerGradientColors(
      primaryStart: const Color(0xFF22302C),
      primaryCenter: const Color(0xFF31423D),
      primaryEnd: const Color(0xFF22302C),
      secondaryStart: Palette.gray[70]!,
      secondaryCenter: Palette.gray[50]!,
      secondaryEnd: Palette.gray[70]!,
    );
  }
}
