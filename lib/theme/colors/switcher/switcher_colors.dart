// Flutter imports:
import 'package:flutter/material.dart';

/// Colors of `Switcher` (the 4Prep "Toggle").
class SwitcherColors extends ThemeExtension<SwitcherColors> {
  const SwitcherColors({
    required this.track,
    required this.thumb,
    required this.activeTrack,
    required this.activeThumb,
    required this.thumbShadow,
  });

  /// Off.
  final Color track;
  final Color thumb;

  /// On.
  final Color activeTrack;
  final Color activeThumb;

  /// Soft shadow under the thumb in both states.
  final Color thumbShadow;

  @override
  SwitcherColors copyWith({
    Color? track,
    Color? thumb,
    Color? activeTrack,
    Color? activeThumb,
    Color? thumbShadow,
  }) =>
      SwitcherColors(
        track: track ?? this.track,
        thumb: thumb ?? this.thumb,
        activeTrack: activeTrack ?? this.activeTrack,
        activeThumb: activeThumb ?? this.activeThumb,
        thumbShadow: thumbShadow ?? this.thumbShadow,
      );

  @override
  SwitcherColors lerp(covariant SwitcherColors? other, double t) {
    if (other == null) return this;

    return SwitcherColors(
      track: Color.lerp(track, other.track, t)!,
      thumb: Color.lerp(thumb, other.thumb, t)!,
      activeTrack: Color.lerp(activeTrack, other.activeTrack, t)!,
      activeThumb: Color.lerp(activeThumb, other.activeThumb, t)!,
      thumbShadow: Color.lerp(thumbShadow, other.thumbShadow, t)!,
    );
  }
}
