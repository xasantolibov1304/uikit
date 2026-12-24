// Flutter imports:
import 'package:flutter/material.dart';

class BackgroundGradientColors
    extends ThemeExtension<BackgroundGradientColors> {
  const BackgroundGradientColors({
    required this.primaryStart,
    required this.primaryEnd,
    required this.secondaryStart,
    required this.secondaryEnd,
    required this.accentStart,
    required this.accentEnd,
    required this.brandStart,
    required this.brandEnd,
  });

  final Color primaryStart;
  final Color primaryEnd;
  final Color secondaryStart;
  final Color secondaryEnd;
  final Color accentStart;
  final Color accentEnd;

  /// The deep brand backdrop (the 4Prep lock screen), top to bottom.
  final Color brandStart;
  final Color brandEnd;

  @override
  BackgroundGradientColors copyWith({
    Color? primaryStart,
    Color? primaryEnd,
    Color? secondaryStart,
    Color? secondaryEnd,
    Color? accentStart,
    Color? accentEnd,
    Color? brandStart,
    Color? brandEnd,
  }) =>
      BackgroundGradientColors(
        primaryStart: primaryStart ?? this.primaryStart,
        primaryEnd: primaryEnd ?? this.primaryEnd,
        secondaryStart: secondaryStart ?? this.secondaryStart,
        secondaryEnd: secondaryEnd ?? this.secondaryEnd,
        accentStart: accentStart ?? this.accentStart,
        accentEnd: accentEnd ?? this.accentEnd,
        brandStart: brandStart ?? this.brandStart,
        brandEnd: brandEnd ?? this.brandEnd,
      );

  @override
  BackgroundGradientColors lerp(
    covariant ThemeExtension<BackgroundGradientColors>? other,
    double t,
  ) {
    if (other == null || other is! BackgroundGradientColors) {
      return this;
    }
    return BackgroundGradientColors(
      primaryStart: Color.lerp(primaryStart, other.primaryStart, t)!,
      primaryEnd: Color.lerp(primaryEnd, other.primaryEnd, t)!,
      secondaryStart: Color.lerp(secondaryStart, other.secondaryStart, t)!,
      secondaryEnd: Color.lerp(secondaryEnd, other.secondaryEnd, t)!,
      accentStart: Color.lerp(accentStart, other.accentStart, t)!,
      accentEnd: Color.lerp(accentEnd, other.accentEnd, t)!,
      brandStart: Color.lerp(brandStart, other.brandStart, t)!,
      brandEnd: Color.lerp(brandEnd, other.brandEnd, t)!,
    );
  }
}
