// Flutter imports:
import 'package:flutter/material.dart';

// Project imports:
import 'package:uikit/theme/colors/button/button_colors.dart';
import 'package:uikit/theme/palette.dart';

final lightButtonColors = _generatePaletteFromBrightness(Brightness.light);
final darkButtonColors = _generatePaletteFromBrightness(Brightness.dark);

ButtonColors _generatePaletteFromBrightness(Brightness brightness) {
  if (brightness == Brightness.light) {
    return ButtonColors(
      primary: Palette.brand[50]!,
      secondary: Palette.gray[0]!,
      tertiary: Palette.brand[10]!,
      inverted: Palette.gray[100]!,
      ghost: const Color(0x00000000),
      positive: Palette.green[50]!,
      negative: Palette.red[60]!,
      disabled: Palette.gray[20]!,
      //
      primaryText: const Color(0xFF000000),
      secondaryText: Palette.ink[100]!,
      tertiaryText: Palette.brand[80]!,
      invertedText: Palette.gray[0]!,
      ghostText: Palette.brand[80]!,
      positiveText: Palette.gray[0]!,
      negativeText: Palette.gray[0]!,
      disabledText: Palette.gray[50]!,
      //
      secondaryBorder: Palette.ink[30]!,
      // 4Prep Figma, disabled "Kirish" on the sign-in page.
      primaryDisabled: const Color(0xFFA6EFE2),
      primaryDisabledText: const Color(0xFF8E9C99),
    );
  } else {
    return ButtonColors(
      primary: Palette.brand[50]!,
      secondary: Palette.ink[90]!,
      tertiary: Palette.brand[90]!,
      inverted: Palette.gray[0]!,
      ghost: const Color(0x00000000),
      positive: Palette.green[40]!,
      negative: Palette.red[40]!,
      disabled: Palette.gray[80]!,
      //
      primaryText: const Color(0xFF000000),
      secondaryText: Palette.ink[10]!,
      tertiaryText: Palette.brand[40]!,
      invertedText: Palette.gray[100]!,
      ghostText: Palette.brand[40]!,
      positiveText: Palette.gray[100]!,
      negativeText: Palette.gray[100]!,
      disabledText: Palette.gray[50]!,
      //
      secondaryBorder: Palette.ink[70]!,
      // Not designed yet: a dim brand fill, so it still reads as "primary".
      primaryDisabled: Palette.brand[90]!,
      primaryDisabledText: Palette.gray[50]!,
    );
  }
}
