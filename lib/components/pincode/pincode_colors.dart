// Flutter imports:
import 'package:flutter/material.dart';

// Project imports:
import 'package:uikit/theme/color_theme_data.dart';
import 'package:uikit/theme/palette.dart';

/// The colors of a [Pincode]: its keys, the dots and the error line.
///
/// By default they follow the theme ([PincodeColors.of]); [onBrand] is for a
/// keypad on the deep brand backdrop (`context.appGradients.background.brand`),
/// such as an app's lock screen.
@immutable
class PincodeColors {
  const PincodeColors({
    required this.key,
    required this.keyText,
    required this.icon,
    required this.dotEmpty,
    required this.dotFilled,
    required this.dotComplete,
    required this.dotError,
    required this.errorText,
  });

  /// From the current theme's tokens.
  factory PincodeColors.of(BuildContext context) => PincodeColors(
        key: context.surfaceColors.primary,
        keyText: context.textColors.primary,
        icon: context.iconColors.primary,
        dotEmpty: context.borderColors.primary,
        dotFilled: context.borderColors.accent,
        dotComplete: context.borderColors.success,
        dotError: context.borderColors.error,
        errorText: context.textColors.error,
      );

  /// Translucent keys and light digits for the brand backdrop.
  static final onBrand = PincodeColors(
    key: Palette.gray[0]!.withValues(alpha: 0.1),
    keyText: Palette.brand[10]!,
    icon: Palette.brand[10]!,
    dotEmpty: Palette.gray[0]!.withValues(alpha: 0.2),
    dotFilled: Palette.gray[0]!,
    dotComplete: Palette.brand[40]!,
    dotError: const Color(0xFFE07A6A),
    errorText: const Color(0xFFE07A6A),
  );

  /// A key's background.
  final Color key;

  /// The digits on the keys.
  final Color keyText;

  /// The biometric and delete icons.
  final Color icon;

  final Color dotEmpty;

  /// A dot for a digit already typed.
  final Color dotFilled;

  /// Every dot once the whole code is typed.
  final Color dotComplete;

  /// Every dot while [Pincode.errorMessage] is shown.
  final Color dotError;

  final Color errorText;
}
