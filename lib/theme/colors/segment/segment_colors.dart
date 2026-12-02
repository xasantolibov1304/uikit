// Flutter imports:
import 'package:flutter/material.dart';

/// Colors of the segmented control (`CommonTabBar`, the 4Prep "Segment").
class SegmentColors extends ThemeExtension<SegmentColors> {
  const SegmentColors({
    required this.track,
    required this.text,
    required this.selected,
    required this.selectedText,
    required this.selectedShadow,
  });

  /// Container behind the segments ("surface-2").
  final Color track;

  /// Label of an unselected segment.
  final Color text;

  /// Fill of the selected segment.
  final Color selected;

  /// Label of the selected segment.
  final Color selectedText;

  /// Soft shadow under the selected segment.
  final Color selectedShadow;

  @override
  SegmentColors copyWith({
    Color? track,
    Color? text,
    Color? selected,
    Color? selectedText,
    Color? selectedShadow,
  }) =>
      SegmentColors(
        track: track ?? this.track,
        text: text ?? this.text,
        selected: selected ?? this.selected,
        selectedText: selectedText ?? this.selectedText,
        selectedShadow: selectedShadow ?? this.selectedShadow,
      );

  @override
  SegmentColors lerp(covariant SegmentColors? other, double t) {
    if (other == null) return this;

    return SegmentColors(
      track: Color.lerp(track, other.track, t)!,
      text: Color.lerp(text, other.text, t)!,
      selected: Color.lerp(selected, other.selected, t)!,
      selectedText: Color.lerp(selectedText, other.selectedText, t)!,
      selectedShadow: Color.lerp(selectedShadow, other.selectedShadow, t)!,
    );
  }
}
