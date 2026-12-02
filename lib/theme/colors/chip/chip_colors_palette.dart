// Flutter imports:
import 'package:flutter/material.dart';

// Project imports:
import 'package:uikit/theme/colors/chip/chip_colors.dart';
import 'package:uikit/theme/palette.dart';

final lightChipColors = _generatePaletteFromBrightness(Brightness.light);
final darkChipColors = _generatePaletteFromBrightness(Brightness.dark);

// Values come from the 4Prep Figma "Chip" component (State × Theme).
ChipColors _generatePaletteFromBrightness(Brightness brightness) {
  if (brightness == Brightness.light) {
    return ChipColors(
      fill: Palette.gray[0]!,
      border: const Color(0xFFE2E8E6),
      text: Palette.ink[100]!,
      // Selected has no outline in Figma; the border matches the fill so
      // the chip keeps its size when toggled.
      selectedFill: Palette.brand[50]!,
      selectedBorder: Palette.brand[50]!,
      selectedText: Palette.ink[100]!,
    );
  } else {
    return ChipColors(
      fill: Palette.ink[90]!,
      border: Palette.ink[70]!,
      text: Palette.ink[10]!,
      selectedFill: Palette.ink[10]!,
      selectedBorder: Palette.ink[10]!,
      selectedText: const Color(0xFF0D1412),
    );
  }
}
