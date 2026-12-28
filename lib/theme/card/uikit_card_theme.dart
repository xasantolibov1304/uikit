// Flutter imports:
import 'package:flutter/material.dart';

// Project imports:
import 'package:uikit/theme/radii/uikit_radii.dart';

/// App-level look of the card surfaces: `CardShell`, `SectionCard` and
/// `MenuCard`. An app passes only what differs from the defaults:
///
/// ```dart
/// UikitTheme.light(
///   extensions: const [
///     UikitCardTheme(radius: 16, shadow: CommonShadows.smallShadow),
///   ],
/// );
/// ```
class UikitCardTheme extends ThemeExtension<UikitCardTheme> {
  const UikitCardTheme({
    this.radius,
    this.shadow = const [],
    this.menuRadius,
    this.menuHasBorder = false,
  });

  /// Corners of `CardShell` and `SectionCard`; [UikitRadii.lg] when `null`.
  final double? radius;

  /// Shadow of `CardShell` and `SectionCard`; none by default.
  final List<BoxShadow> shadow;

  /// Corners of `MenuCard`; [UikitRadii.xxl] when `null`.
  final double? menuRadius;

  /// Whether `MenuCard` is outlined like the other cards.
  final bool menuHasBorder;

  @override
  UikitCardTheme copyWith({
    double? radius,
    List<BoxShadow>? shadow,
    double? menuRadius,
    bool? menuHasBorder,
  }) {
    return UikitCardTheme(
      radius: radius ?? this.radius,
      shadow: shadow ?? this.shadow,
      menuRadius: menuRadius ?? this.menuRadius,
      menuHasBorder: menuHasBorder ?? this.menuHasBorder,
    );
  }

  // An app's light and dark themes share the shapes, so nothing to blend.
  @override
  UikitCardTheme lerp(
    covariant ThemeExtension<UikitCardTheme>? other,
    double t,
  ) =>
      other is UikitCardTheme && t >= 0.5 ? other : this;
}

extension UikitCardThemeContext on BuildContext {
  /// The app's [UikitCardTheme], or the defaults.
  UikitCardTheme get uikitCardTheme =>
      Theme.of(this).extension<UikitCardTheme>() ?? const UikitCardTheme();
}
