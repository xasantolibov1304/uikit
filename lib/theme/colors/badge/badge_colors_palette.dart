// Flutter imports:
import 'package:flutter/material.dart';

// Project imports:
import 'package:uikit/theme/colors/badge/badge_colors.dart';
import 'package:uikit/theme/palette.dart';

final lightBadgeColors = _generatePaletteFromBrightness(Brightness.light);
final darkBadgeColors = _generatePaletteFromBrightness(Brightness.dark);

// Values come from the 4Prep Figma "Badge" component (Theme=Light / Dark).
BadgeColors _generatePaletteFromBrightness(Brightness brightness) {
  if (brightness == Brightness.light) {
    return BadgeColors(
      reach: const Color(0xFFF8E8FC),
      goal: Palette.brand[10]!,
      safety: const Color(0xFFDDF6FD),
      warning: const Color(0xFFF5EBDB),
      done: const Color(0xFFE6F4E6),
      neutral: const Color(0xFFEAF0EE),
      danger: const Color(0xFFF7E4E0),
      //
      reachText: const Color(0xFF6B2B80),
      goalText: Palette.brand[80]!,
      safetyText: const Color(0xFF1D3A8A),
      warningText: const Color(0xFF8A5410),
      doneText: const Color(0xFF276A2B),
      neutralText: const Color(0xFF4E5C58),
      dangerText: const Color(0xFFA0392C),
      paidText: Palette.ink[100]!,
    );
  } else {
    return BadgeColors(
      reach: const Color(0xFF2A1D30),
      goal: Palette.brand[90]!,
      safety: const Color(0xFF0E2A33),
      warning: const Color(0xFF2E2518),
      done: const Color(0xFF15291A),
      neutral: const Color(0xFF18221F),
      danger: const Color(0xFF35201D),
      //
      reachText: const Color(0xFFE8B4F5),
      goalText: Palette.brand[40]!,
      safetyText: const Color(0xFF7FDDF7),
      warningText: const Color(0xFFE2AA62),
      doneText: const Color(0xFF7DD87A),
      neutralText: const Color(0xFFA2B0AC),
      dangerText: const Color(0xFFEE9286),
      paidText: Palette.ink[10]!,
    );
  }
}
