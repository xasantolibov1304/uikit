// Flutter imports:
import 'package:flutter/material.dart';

// Project imports:
import 'package:uikit/theme/colors/segment/segment_colors.dart';
import 'package:uikit/theme/palette.dart';

final lightSegmentColors = _generatePaletteFromBrightness(Brightness.light);
final darkSegmentColors = _generatePaletteFromBrightness(Brightness.dark);

// Segment colors come from the 4Prep Figma "Segment" component (State ×
// Theme). The container is Figma's "surface-2", whose value is not in the
// component; it uses the neutral surface (#EAF0EE / #18221F) until the
// token is confirmed.
SegmentColors _generatePaletteFromBrightness(Brightness brightness) {
  // rgba(20, 31, 26, 0.08) in both modes.
  const selectedShadow = Color(0x14141F1A);

  if (brightness == Brightness.light) {
    return SegmentColors(
      track: const Color(0xFFEAF0EE),
      text: const Color(0xFF4E5C58),
      selected: Palette.gray[0]!,
      selectedText: Palette.ink[100]!,
      selectedShadow: selectedShadow,
    );
  } else {
    return SegmentColors(
      track: const Color(0xFF18221F),
      text: const Color(0xFFA2B0AC),
      selected: Palette.ink[90]!,
      selectedText: Palette.ink[10]!,
      selectedShadow: selectedShadow,
    );
  }
}
