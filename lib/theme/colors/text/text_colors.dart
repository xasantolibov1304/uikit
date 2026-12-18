// Flutter imports:
import 'package:flutter/material.dart';

class TextColors extends ThemeExtension<TextColors> {
  const TextColors({
    required this.primary,
    required this.secondary,
    required this.tertiary,
    required this.muted,
    required this.info,
    required this.error,
    required this.warning,
    required this.success,
    required this.invert,
    required this.accent,
    required this.onAccent,
  });

  final Color primary;
  final Color secondary;
  final Color tertiary;
  final Color muted;
  final Color info;
  final Color error;
  final Color warning;
  final Color success;
  final Color invert;

  /// Accent text (purple in 4Prep) — a highlighted label, such as the
  /// current step's name.
  final Color accent;

  /// Text and icons on [SurfaceColors.accent], [SurfaceColors.accentCalm]
  /// and [SurfaceColors.marker] — dark in both modes.
  final Color onAccent;

  @override
  TextColors copyWith({
    Color? primary,
    Color? secondary,
    Color? tertiary,
    Color? muted,
    Color? info,
    Color? error,
    Color? warning,
    Color? success,
    Color? invert,
    Color? accent,
    Color? onAccent,
  }) =>
      TextColors(
        primary: primary ?? this.primary,
        secondary: secondary ?? this.secondary,
        tertiary: tertiary ?? this.tertiary,
        muted: muted ?? this.muted,
        info: info ?? this.info,
        error: error ?? this.error,
        warning: warning ?? this.warning,
        success: success ?? this.success,
        invert: invert ?? this.invert,
        accent: accent ?? this.accent,
        onAccent: onAccent ?? this.onAccent,
      );

  @override
  TextColors lerp(
    covariant ThemeExtension<TextColors>? other,
    double t,
  ) {
    if (other == null || other is! TextColors) {
      return this;
    }
    return TextColors(
      primary: Color.lerp(primary, other.primary, t)!,
      secondary: Color.lerp(secondary, other.secondary, t)!,
      tertiary: Color.lerp(tertiary, other.tertiary, t)!,
      muted: Color.lerp(muted, other.muted, t)!,
      info: Color.lerp(info, other.info, t)!,
      error: Color.lerp(error, other.error, t)!,
      warning: Color.lerp(warning, other.warning, t)!,
      success: Color.lerp(success, other.success, t)!,
      invert: Color.lerp(invert, other.invert, t)!,
      accent: Color.lerp(accent, other.accent, t)!,
      onAccent: Color.lerp(onAccent, other.onAccent, t)!,
    );
  }
}
