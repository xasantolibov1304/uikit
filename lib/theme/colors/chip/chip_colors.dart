// Flutter imports:
import 'package:flutter/material.dart';

/// Colors of `ChipWidget` in its unselected and selected states.
///
/// The text color is also used for the check icon.
class ChipColors extends ThemeExtension<ChipColors> {
  const ChipColors({
    required this.fill,
    required this.border,
    required this.text,
    required this.selectedFill,
    required this.selectedBorder,
    required this.selectedText,
  });

  final Color fill;
  final Color border;
  final Color text;

  final Color selectedFill;
  final Color selectedBorder;
  final Color selectedText;

  @override
  ChipColors copyWith({
    Color? fill,
    Color? border,
    Color? text,
    Color? selectedFill,
    Color? selectedBorder,
    Color? selectedText,
  }) =>
      ChipColors(
        fill: fill ?? this.fill,
        border: border ?? this.border,
        text: text ?? this.text,
        selectedFill: selectedFill ?? this.selectedFill,
        selectedBorder: selectedBorder ?? this.selectedBorder,
        selectedText: selectedText ?? this.selectedText,
      );

  @override
  ChipColors lerp(covariant ChipColors? other, double t) {
    if (other == null) return this;

    return ChipColors(
      fill: Color.lerp(fill, other.fill, t)!,
      border: Color.lerp(border, other.border, t)!,
      text: Color.lerp(text, other.text, t)!,
      selectedFill: Color.lerp(selectedFill, other.selectedFill, t)!,
      selectedBorder: Color.lerp(selectedBorder, other.selectedBorder, t)!,
      selectedText: Color.lerp(selectedText, other.selectedText, t)!,
    );
  }
}
