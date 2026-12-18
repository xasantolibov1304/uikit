// Flutter imports:
import 'package:flutter/material.dart';

// Project imports:
import 'package:uikit/theme/colors/surface/surface_colors.dart';
import 'package:uikit/theme/palette.dart';

final lightSurfaceColors = _generatePaletteFromBrightness(Brightness.light);
final darkSurfaceColors = _generatePaletteFromBrightness(Brightness.dark);

SurfaceColors _generatePaletteFromBrightness(Brightness brightness) {
  if (brightness == Brightness.light) {
    return SurfaceColors(
      primary: Palette.gray[0]!,
      secondary: Palette.gray[10]!,
      canvas: Palette.gray[10]!,
      card: Palette.gray[0]!,
      accent: Palette.lilac[40]!,
      accentCalm: Palette.sky[40]!,
      marker: Palette.yellow[20]!,
      elevated: Palette.gray[0]!,
      tertiary: Palette.gray[0]!,
      grey: Palette.gray[20]!,
      muted: Palette.gray[30]!,
      dark: Palette.gray[100]!,
      info: Palette.cyan[60]!.withValues(alpha: 0.1),
      error: Palette.red[60]!.withValues(alpha: 0.1),
      warning: Palette.yellow[40]!.withValues(alpha: 0.1),
      success: Palette.green[50]!.withValues(alpha: 0.1),
    );
  } else {
    return SurfaceColors(
      primary: Palette.ink[110]!,
      secondary: Palette.gray[90]!,
      canvas: Palette.ink[110]!,
      card: Palette.ink[90]!,
      accent: Palette.lilac[40]!,
      accentCalm: Palette.sky[40]!,
      marker: Palette.yellow[20]!,
      elevated: Palette.gray[90]!,
      tertiary: Palette.gray[80]!,
      grey: Palette.gray[80]!,
      muted: Palette.gray[70]!,
      dark: Palette.gray[90]!,
      info: Palette.cyan[40]!.withValues(alpha: 0.16),
      error: Palette.red[40]!.withValues(alpha: 0.16),
      warning: Palette.yellow[30]!.withValues(alpha: 0.16),
      success: Palette.green[40]!.withValues(alpha: 0.16),
    );
  }
}
