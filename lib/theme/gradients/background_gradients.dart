// Flutter imports:
import 'package:flutter/material.dart';

class BackgroundGradients extends ThemeExtension<BackgroundGradients> {
  const BackgroundGradients({
    required this.primary,
    required this.secondary,
    required this.accent,
    required this.brand,
  });

  final LinearGradient primary;
  final LinearGradient secondary;
  final LinearGradient accent;

  /// The deep brand backdrop of the 4Prep lock screen, top to bottom.
  final LinearGradient brand;

  @override
  BackgroundGradients copyWith({
    LinearGradient? primary,
    LinearGradient? secondary,
    LinearGradient? accent,
    LinearGradient? brand,
  }) {
    return BackgroundGradients(
      primary: primary ?? this.primary,
      secondary: secondary ?? this.secondary,
      accent: accent ?? this.accent,
      brand: brand ?? this.brand,
    );
  }

  @override
  BackgroundGradients lerp(
    covariant ThemeExtension<BackgroundGradients>? other,
    double t,
  ) {
    if (other == null || other is! BackgroundGradients) {
      return this;
    }

    return BackgroundGradients(
      primary: Gradient.lerp(primary, other.primary, t) as LinearGradient,
      secondary: Gradient.lerp(secondary, other.secondary, t) as LinearGradient,
      accent: Gradient.lerp(accent, other.accent, t) as LinearGradient,
      brand: Gradient.lerp(brand, other.brand, t) as LinearGradient,
    );
  }
}
