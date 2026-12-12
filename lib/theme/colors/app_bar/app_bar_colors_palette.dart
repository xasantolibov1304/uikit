// Flutter imports:
import 'package:flutter/material.dart';

// Project imports:
import 'package:uikit/theme/colors/app_bar/app_bar_colors.dart';
import 'package:uikit/theme/palette.dart';

final lightAppBarColors = _generatePaletteFromBrightness(Brightness.light);
final darkAppBarColors = _generatePaletteFromBrightness(Brightness.dark);

// Values come from the "App bar" of the 4Prep Figma account screens.
AppBarColors _generatePaletteFromBrightness(Brightness brightness) {
  if (brightness == Brightness.light) {
    return AppBarColors(
      button: Palette.gray[0]!,
      buttonBorder: const Color(0xFFE2E8E6),
      buttonIcon: Palette.ink[100]!,
    );
  } else {
    return AppBarColors(
      button: Palette.ink[90]!,
      buttonBorder: const Color(0xFF24302D),
      buttonIcon: Palette.ink[10]!,
    );
  }
}
