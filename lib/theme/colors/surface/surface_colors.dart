// Flutter imports:
import 'package:flutter/material.dart';

class SurfaceColors extends ThemeExtension<SurfaceColors> {
  const SurfaceColors({
    required this.primary,
    required this.secondary,
    required this.canvas,
    required this.card,
    required this.accent,
    required this.accentCalm,
    required this.marker,
    required this.elevated,
    required this.tertiary,
    required this.grey,
    required this.muted,
    required this.dark,
    required this.info,
    required this.error,
    required this.warning,
    required this.success,
  });

  final Color primary;
  final Color secondary;

  /// The page background of screens whose fields and keys are white cards
  /// (a gray canvas in light mode, the dark page background in dark mode).
  final Color canvas;

  /// A card on [canvas] (white in light mode, Ink 90 in dark mode).
  final Color card;

  /// The 4Prep accent fill (lilac) for a featured card — the same in both
  /// modes; text on it is [TextColors.onAccent].
  final Color accent;

  /// The calm counterpart of [accent] (sky blue), e.g. a featured card with
  /// nothing urgent on it — the same in both modes; text on it is
  /// [TextColors.onAccent].
  final Color accentCalm;

  /// A highlighter yellow for a marker such as "now" on a timeline — the
  /// same in both modes; text on it is [TextColors.onAccent].
  final Color marker;

  final Color elevated;
  final Color tertiary;
  final Color grey;
  final Color muted;
  final Color dark;
  final Color info;
  final Color error;
  final Color warning;
  final Color success;

  @override
  SurfaceColors copyWith({
    Color? primary,
    Color? secondary,
    Color? canvas,
    Color? card,
    Color? accent,
    Color? accentCalm,
    Color? marker,
    Color? elevated,
    Color? tertiary,
    Color? grey,
    Color? muted,
    Color? dark,
    Color? info,
    Color? error,
    Color? warning,
    Color? success,
  }) => SurfaceColors(
    primary: primary ?? this.primary,
    secondary: secondary ?? this.secondary,
    canvas: canvas ?? this.canvas,
    card: card ?? this.card,
    accent: accent ?? this.accent,
    accentCalm: accentCalm ?? this.accentCalm,
    marker: marker ?? this.marker,
    elevated: elevated ?? this.elevated,
    tertiary: tertiary ?? this.tertiary,
    grey: grey ?? this.grey,
    muted: muted ?? this.muted,
    dark: dark ?? this.dark,
    info: info ?? this.info,
    error: error ?? this.error,
    warning: warning ?? this.warning,
    success: success ?? this.success,
  );

  @override
  SurfaceColors lerp(covariant ThemeExtension<SurfaceColors>? other, double t) {
    if (other == null || other is! SurfaceColors) {
      return this;
    }
    return SurfaceColors(
      primary: Color.lerp(primary, other.primary, t)!,
      secondary: Color.lerp(secondary, other.secondary, t)!,
      canvas: Color.lerp(canvas, other.canvas, t)!,
      card: Color.lerp(card, other.card, t)!,
      accent: Color.lerp(accent, other.accent, t)!,
      accentCalm: Color.lerp(accentCalm, other.accentCalm, t)!,
      marker: Color.lerp(marker, other.marker, t)!,
      elevated: Color.lerp(elevated, other.elevated, t)!,
      tertiary: Color.lerp(tertiary, other.tertiary, t)!,
      grey: Color.lerp(grey, other.grey, t)!,
      muted: Color.lerp(muted, other.muted, t)!,
      dark: Color.lerp(dark, other.dark, t)!,
      info: Color.lerp(info, other.info, t)!,
      error: Color.lerp(error, other.error, t)!,
      warning: Color.lerp(warning, other.warning, t)!,
      success: Color.lerp(success, other.success, t)!,
    );
  }
}
