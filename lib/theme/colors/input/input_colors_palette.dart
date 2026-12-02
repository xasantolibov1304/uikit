// Flutter imports:
import 'package:flutter/material.dart';

// Project imports:
import 'package:uikit/theme/colors/input/input_colors.dart';
import 'package:uikit/theme/palette.dart';

final lightInputColors = _generatePaletteFromBrightness(Brightness.light);
final darkInputColors = _generatePaletteFromBrightness(Brightness.dark);

// Values come from the 4Prep Figma "Input" component (State × Theme).
// The icon has no color in Figma (hidden by default); it uses the hint color.
InputColors _generatePaletteFromBrightness(Brightness brightness) {
  // Same ring in both modes: rgba(46, 107, 77, 0.18).
  const focusRing = Color(0x2E2E6B4D);

  if (brightness == Brightness.light) {
    return InputColors(
      fill: Palette.gray[0]!,
      border: Palette.ink[30]!,
      focusBorder: Palette.brand[80]!,
      focusRing: focusRing,
      label: Palette.ink[100]!,
      text: Palette.ink[100]!,
      hint: const Color(0xFF616E69),
      icon: const Color(0xFF616E69),
    );
  } else {
    return InputColors(
      fill: Palette.ink[90]!,
      border: Palette.ink[70]!,
      focusBorder: Palette.brand[40]!,
      focusRing: focusRing,
      label: Palette.ink[10]!,
      text: Palette.ink[10]!,
      hint: const Color(0xFF83918D),
      icon: const Color(0xFF83918D),
    );
  }
}
