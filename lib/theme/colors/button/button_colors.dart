// Flutter imports:
import 'package:flutter/material.dart';

class ButtonColors extends ThemeExtension<ButtonColors> {
  const ButtonColors({
    required this.primary,
    required this.secondary,
    required this.tertiary,
    required this.inverted,
    required this.ghost,
    required this.positive,
    required this.negative,
    required this.disabled,
    //
    required this.primaryText,
    required this.secondaryText,
    required this.tertiaryText,
    required this.invertedText,
    required this.ghostText,
    required this.positiveText,
    required this.negativeText,
    required this.disabledText,
    //
    required this.secondaryBorder,
    this.primaryDisabled,
    this.primaryDisabledText,
  });

  /// Fills.
  final Color primary;
  final Color secondary;
  final Color tertiary;
  final Color inverted;
  final Color ghost;
  final Color positive;
  final Color negative;
  final Color disabled;

  /// Text and icon colors on the matching fill.
  final Color primaryText;
  final Color secondaryText;
  final Color tertiaryText;
  final Color invertedText;
  final Color ghostText;
  final Color positiveText;
  final Color negativeText;
  final Color disabledText;

  /// 1px outline of the secondary button.
  final Color secondaryBorder;

  /// A disabled [ButtonType.primary] button: a faded brand fill instead of
  /// [disabled]. `null` falls back to [disabled] / [disabledText].
  final Color? primaryDisabled;
  final Color? primaryDisabledText;

  @override
  ButtonColors copyWith({
    Color? primary,
    Color? secondary,
    Color? tertiary,
    Color? inverted,
    Color? ghost,
    Color? positive,
    Color? negative,
    Color? disabled,
    Color? primaryText,
    Color? secondaryText,
    Color? tertiaryText,
    Color? invertedText,
    Color? ghostText,
    Color? positiveText,
    Color? negativeText,
    Color? disabledText,
    Color? primaryDisabled,
    Color? primaryDisabledText,
    Color? secondaryBorder,
  }) =>
      ButtonColors(
        primary: primary ?? this.primary,
        secondary: secondary ?? this.secondary,
        tertiary: tertiary ?? this.tertiary,
        inverted: inverted ?? this.inverted,
        positive: positive ?? this.positive,
        negative: negative ?? this.negative,
        ghost: ghost ?? this.ghost,
        disabled: disabled ?? this.disabled,
        primaryText: primaryText ?? this.primaryText,
        secondaryText: secondaryText ?? this.secondaryText,
        tertiaryText: tertiaryText ?? this.tertiaryText,
        invertedText: invertedText ?? this.invertedText,
        ghostText: ghostText ?? this.ghostText,
        positiveText: positiveText ?? this.positiveText,
        negativeText: negativeText ?? this.negativeText,
        disabledText: disabledText ?? this.disabledText,
        primaryDisabled: primaryDisabled ?? this.primaryDisabled,
        primaryDisabledText: primaryDisabledText ?? this.primaryDisabledText,
        secondaryBorder: secondaryBorder ?? this.secondaryBorder,
      );

  @override
  ButtonColors lerp(
    covariant ThemeExtension<ButtonColors>? other,
    double t,
  ) {
    if (other == null || other is! ButtonColors) {
      return this;
    }
    return ButtonColors(
      primary: Color.lerp(primary, other.primary, t)!,
      secondary: Color.lerp(secondary, other.secondary, t)!,
      tertiary: Color.lerp(tertiary, other.tertiary, t)!,
      inverted: Color.lerp(inverted, other.inverted, t)!,
      ghost: Color.lerp(ghost, other.ghost, t)!,
      positive: Color.lerp(positive, other.positive, t)!,
      negative: Color.lerp(negative, other.negative, t)!,
      disabled: Color.lerp(disabled, other.disabled, t)!,
      primaryText: Color.lerp(primaryText, other.primaryText, t)!,
      secondaryText: Color.lerp(secondaryText, other.secondaryText, t)!,
      tertiaryText: Color.lerp(tertiaryText, other.tertiaryText, t)!,
      invertedText: Color.lerp(invertedText, other.invertedText, t)!,
      ghostText: Color.lerp(ghostText, other.ghostText, t)!,
      positiveText: Color.lerp(positiveText, other.positiveText, t)!,
      negativeText: Color.lerp(negativeText, other.negativeText, t)!,
      disabledText: Color.lerp(disabledText, other.disabledText, t)!,
      primaryDisabled: Color.lerp(primaryDisabled, other.primaryDisabled, t),
      primaryDisabledText: Color.lerp(primaryDisabledText, other.primaryDisabledText, t),
      secondaryBorder: Color.lerp(secondaryBorder, other.secondaryBorder, t)!,
    );
  }
}
