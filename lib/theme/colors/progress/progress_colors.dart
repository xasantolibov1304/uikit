// Flutter imports:
import 'package:flutter/material.dart';

/// Colors of the linear progress bar (`CommonLinearProgressIndicator`).
///
/// [value] is the brand fill; status types (success, warning, error)
/// use the matching `BorderColors` instead.
class ProgressColors extends ThemeExtension<ProgressColors> {
  const ProgressColors({
    required this.track,
    required this.value,
  });

  /// Unfilled part.
  final Color track;

  /// Filled part of the default (brand) bar.
  final Color value;

  @override
  ProgressColors copyWith({Color? track, Color? value}) => ProgressColors(
        track: track ?? this.track,
        value: value ?? this.value,
      );

  @override
  ProgressColors lerp(covariant ProgressColors? other, double t) {
    if (other == null) return this;

    return ProgressColors(
      track: Color.lerp(track, other.track, t)!,
      value: Color.lerp(value, other.value, t)!,
    );
  }
}
