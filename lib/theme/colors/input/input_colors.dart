// Flutter imports:
import 'package:flutter/material.dart';

/// Colors of `InputField` (and every input built on it).
///
/// Status colors (error, warning, success) come from `TextColors`.
class InputColors extends ThemeExtension<InputColors> {
  const InputColors({
    required this.fill,
    required this.border,
    required this.focusBorder,
    required this.focusRing,
    required this.label,
    required this.text,
    required this.hint,
    required this.icon,
  });

  /// Field background.
  final Color fill;

  /// 1px outline at rest.
  final Color border;

  /// 1.5px outline while focused.
  final Color focusBorder;

  /// 3px soft ring around the focused field.
  final Color focusRing;

  /// Label above the field.
  final Color label;

  /// Typed value.
  final Color text;

  /// Placeholder.
  final Color hint;

  /// Leading / trailing icons and the clear button.
  final Color icon;

  @override
  InputColors copyWith({
    Color? fill,
    Color? border,
    Color? focusBorder,
    Color? focusRing,
    Color? label,
    Color? text,
    Color? hint,
    Color? icon,
  }) =>
      InputColors(
        fill: fill ?? this.fill,
        border: border ?? this.border,
        focusBorder: focusBorder ?? this.focusBorder,
        focusRing: focusRing ?? this.focusRing,
        label: label ?? this.label,
        text: text ?? this.text,
        hint: hint ?? this.hint,
        icon: icon ?? this.icon,
      );

  @override
  InputColors lerp(covariant InputColors? other, double t) {
    if (other == null) return this;

    return InputColors(
      fill: Color.lerp(fill, other.fill, t)!,
      border: Color.lerp(border, other.border, t)!,
      focusBorder: Color.lerp(focusBorder, other.focusBorder, t)!,
      focusRing: Color.lerp(focusRing, other.focusRing, t)!,
      label: Color.lerp(label, other.label, t)!,
      text: Color.lerp(text, other.text, t)!,
      hint: Color.lerp(hint, other.hint, t)!,
      icon: Color.lerp(icon, other.icon, t)!,
    );
  }
}
