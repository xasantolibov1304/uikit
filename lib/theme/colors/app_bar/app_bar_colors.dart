// Flutter imports:
import 'package:flutter/material.dart';

/// Colors of the round back button in `AppBarInternal`.
class AppBarColors extends ThemeExtension<AppBarColors> {
  const AppBarColors({
    required this.button,
    required this.buttonBorder,
    required this.buttonIcon,
  });

  /// Fill of the button. Tints the glass where the button is Liquid Glass
  /// (iOS 26+).
  final Color button;

  /// Outline. Not used where the button is Liquid Glass.
  final Color buttonBorder;

  final Color buttonIcon;

  @override
  AppBarColors copyWith({
    Color? button,
    Color? buttonBorder,
    Color? buttonIcon,
  }) =>
      AppBarColors(
        button: button ?? this.button,
        buttonBorder: buttonBorder ?? this.buttonBorder,
        buttonIcon: buttonIcon ?? this.buttonIcon,
      );

  @override
  AppBarColors lerp(covariant AppBarColors? other, double t) {
    if (other == null) return this;

    return AppBarColors(
      button: Color.lerp(button, other.button, t)!,
      buttonBorder: Color.lerp(buttonBorder, other.buttonBorder, t)!,
      buttonIcon: Color.lerp(buttonIcon, other.buttonIcon, t)!,
    );
  }
}
