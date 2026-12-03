// Flutter imports:
import 'package:flutter/material.dart';

/// Colors of `AlertCard` and the `CustomDialog` alert dialog.
class AlertColors extends ThemeExtension<AlertColors> {
  const AlertColors({
    required this.surface,
    required this.border,
    required this.title,
    required this.description,
    required this.scrim,
    required this.neutral,
    required this.warning,
    required this.danger,
    required this.success,
    required this.neutralIcon,
    required this.warningIcon,
    required this.dangerIcon,
    required this.successIcon,
  });

  /// Card and dialog fill.
  final Color surface;

  /// Card outline.
  final Color border;

  final Color title;
  final Color description;

  /// Barrier behind the alert dialog.
  final Color scrim;

  /// Icon tile fills.
  final Color neutral;
  final Color warning;
  final Color danger;
  final Color success;

  /// Icon colors on the matching tile.
  final Color neutralIcon;
  final Color warningIcon;
  final Color dangerIcon;
  final Color successIcon;

  @override
  AlertColors copyWith({
    Color? surface,
    Color? border,
    Color? title,
    Color? description,
    Color? scrim,
    Color? neutral,
    Color? warning,
    Color? danger,
    Color? success,
    Color? neutralIcon,
    Color? warningIcon,
    Color? dangerIcon,
    Color? successIcon,
  }) =>
      AlertColors(
        surface: surface ?? this.surface,
        border: border ?? this.border,
        title: title ?? this.title,
        description: description ?? this.description,
        scrim: scrim ?? this.scrim,
        neutral: neutral ?? this.neutral,
        warning: warning ?? this.warning,
        danger: danger ?? this.danger,
        success: success ?? this.success,
        neutralIcon: neutralIcon ?? this.neutralIcon,
        warningIcon: warningIcon ?? this.warningIcon,
        dangerIcon: dangerIcon ?? this.dangerIcon,
        successIcon: successIcon ?? this.successIcon,
      );

  @override
  AlertColors lerp(covariant AlertColors? other, double t) {
    if (other == null) return this;

    return AlertColors(
      surface: Color.lerp(surface, other.surface, t)!,
      border: Color.lerp(border, other.border, t)!,
      title: Color.lerp(title, other.title, t)!,
      description: Color.lerp(description, other.description, t)!,
      scrim: Color.lerp(scrim, other.scrim, t)!,
      neutral: Color.lerp(neutral, other.neutral, t)!,
      warning: Color.lerp(warning, other.warning, t)!,
      danger: Color.lerp(danger, other.danger, t)!,
      success: Color.lerp(success, other.success, t)!,
      neutralIcon: Color.lerp(neutralIcon, other.neutralIcon, t)!,
      warningIcon: Color.lerp(warningIcon, other.warningIcon, t)!,
      dangerIcon: Color.lerp(dangerIcon, other.dangerIcon, t)!,
      successIcon: Color.lerp(successIcon, other.successIcon, t)!,
    );
  }
}
