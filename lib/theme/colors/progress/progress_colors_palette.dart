// Flutter imports:
import 'package:flutter/material.dart';

// Project imports:
import 'package:uikit/theme/colors/progress/progress_colors.dart';
import 'package:uikit/theme/palette.dart';

final lightProgressColors = _generatePaletteFromBrightness(Brightness.light);
final darkProgressColors = _generatePaletteFromBrightness(Brightness.dark);

// Values come from the 4Prep Figma "Progress bar" component (Theme).
ProgressColors _generatePaletteFromBrightness(Brightness brightness) {
  if (brightness == Brightness.light) {
    return ProgressColors(
      track: const Color(0xFFDFE7E4),
      value: Palette.brand[80]!,
    );
  } else {
    return ProgressColors(
      track: const Color(0xFF22302C),
      value: Palette.brand[40]!,
    );
  }
}
