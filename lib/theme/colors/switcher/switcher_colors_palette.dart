// Flutter imports:
import 'package:flutter/material.dart';

// Project imports:
import 'package:uikit/theme/colors/switcher/switcher_colors.dart';
import 'package:uikit/theme/palette.dart';

final lightSwitcherColors = _generatePaletteFromBrightness(Brightness.light);
final darkSwitcherColors = _generatePaletteFromBrightness(Brightness.dark);

// Values come from the 4Prep Figma "Toggle" component (State × Theme).
SwitcherColors _generatePaletteFromBrightness(Brightness brightness) {
  // rgba(0, 0, 0, 0.18) in both modes.
  const thumbShadow = Color(0x2E000000);

  if (brightness == Brightness.light) {
    return SwitcherColors(
      track: const Color(0xFFDFE7E4),
      thumb: Palette.gray[0]!,
      activeTrack: Palette.brand[50]!,
      activeThumb: Palette.gray[0]!,
      thumbShadow: thumbShadow,
    );
  } else {
    return SwitcherColors(
      track: const Color(0xFF22302C),
      thumb: Palette.ink[90]!,
      activeTrack: Palette.brand[50]!,
      activeThumb: Palette.gray[0]!,
      thumbShadow: thumbShadow,
    );
  }
}
