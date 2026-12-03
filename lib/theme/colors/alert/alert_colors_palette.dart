// Flutter imports:
import 'package:flutter/material.dart';

// Project imports:
import 'package:uikit/theme/colors/alert/alert_colors.dart';
import 'package:uikit/theme/palette.dart';

final lightAlertColors = _generatePaletteFromBrightness(Brightness.light);
final darkAlertColors = _generatePaletteFromBrightness(Brightness.dark);

// Values come from the 4Prep Figma splash screens ("Offline card", "Dialog").
// The neutral, danger and success tiles use the same tokens as the badges.
AlertColors _generatePaletteFromBrightness(Brightness brightness) {
  if (brightness == Brightness.light) {
    return AlertColors(
      surface: Palette.gray[0]!,
      border: const Color(0xFFE2E8E6),
      title: Palette.ink[100]!,
      description: const Color(0xFF4E5C58),
      scrim: const Color(0x660D1210),
      //
      neutral: const Color(0xFFEAF0EE),
      warning: const Color(0xFFF5EBDB),
      danger: const Color(0xFFF7E4E0),
      success: const Color(0xFFE6F4E6),
      //
      neutralIcon: const Color(0xFF4E5C58),
      warningIcon: const Color(0xFF8A5410),
      dangerIcon: const Color(0xFFA0392C),
      successIcon: const Color(0xFF276A2B),
    );
  } else {
    return AlertColors(
      surface: Palette.ink[90]!,
      border: const Color(0xFF24302D),
      title: Palette.ink[10]!,
      description: const Color(0xFFA2B0AC),
      scrim: const Color(0x660D1210),
      //
      neutral: const Color(0xFF18221F),
      warning: const Color(0xFF2E2518),
      danger: const Color(0xFF35201D),
      success: const Color(0xFF15291A),
      //
      neutralIcon: const Color(0xFFA2B0AC),
      warningIcon: const Color(0xFFE2AA62),
      dangerIcon: const Color(0xFFEE9286),
      successIcon: const Color(0xFF7DD87A),
    );
  }
}
