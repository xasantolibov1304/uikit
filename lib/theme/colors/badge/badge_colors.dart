// Flutter imports:
import 'package:flutter/material.dart';

/// Colors of `BadgeWidget`, one fill + text pair per badge type.
///
/// The text color is also used for the badge icon. [paid] has no fill:
/// it is drawn as a 1px outline in [paidText].
class BadgeColors extends ThemeExtension<BadgeColors> {
  const BadgeColors({
    required this.reach,
    required this.goal,
    required this.safety,
    required this.warning,
    required this.done,
    required this.neutral,
    required this.danger,
    //
    required this.reachText,
    required this.goalText,
    required this.safetyText,
    required this.warningText,
    required this.doneText,
    required this.neutralText,
    required this.dangerText,
    required this.paidText,
  });

  /// Fills.
  final Color reach;
  final Color goal;
  final Color safety;
  final Color warning;
  final Color done;
  final Color neutral;
  final Color danger;

  /// Text and icon colors on the matching fill.
  final Color reachText;
  final Color goalText;
  final Color safetyText;
  final Color warningText;
  final Color doneText;
  final Color neutralText;
  final Color dangerText;

  /// Text, icon and outline of the paid badge.
  final Color paidText;

  @override
  BadgeColors copyWith({
    Color? reach,
    Color? goal,
    Color? safety,
    Color? warning,
    Color? done,
    Color? neutral,
    Color? danger,
    Color? reachText,
    Color? goalText,
    Color? safetyText,
    Color? warningText,
    Color? doneText,
    Color? neutralText,
    Color? dangerText,
    Color? paidText,
  }) =>
      BadgeColors(
        reach: reach ?? this.reach,
        goal: goal ?? this.goal,
        safety: safety ?? this.safety,
        warning: warning ?? this.warning,
        done: done ?? this.done,
        neutral: neutral ?? this.neutral,
        danger: danger ?? this.danger,
        reachText: reachText ?? this.reachText,
        goalText: goalText ?? this.goalText,
        safetyText: safetyText ?? this.safetyText,
        warningText: warningText ?? this.warningText,
        doneText: doneText ?? this.doneText,
        neutralText: neutralText ?? this.neutralText,
        dangerText: dangerText ?? this.dangerText,
        paidText: paidText ?? this.paidText,
      );

  @override
  BadgeColors lerp(covariant BadgeColors? other, double t) {
    if (other == null) return this;

    return BadgeColors(
      reach: Color.lerp(reach, other.reach, t)!,
      goal: Color.lerp(goal, other.goal, t)!,
      safety: Color.lerp(safety, other.safety, t)!,
      warning: Color.lerp(warning, other.warning, t)!,
      done: Color.lerp(done, other.done, t)!,
      neutral: Color.lerp(neutral, other.neutral, t)!,
      danger: Color.lerp(danger, other.danger, t)!,
      reachText: Color.lerp(reachText, other.reachText, t)!,
      goalText: Color.lerp(goalText, other.goalText, t)!,
      safetyText: Color.lerp(safetyText, other.safetyText, t)!,
      warningText: Color.lerp(warningText, other.warningText, t)!,
      doneText: Color.lerp(doneText, other.doneText, t)!,
      neutralText: Color.lerp(neutralText, other.neutralText, t)!,
      dangerText: Color.lerp(dangerText, other.dangerText, t)!,
      paidText: Color.lerp(paidText, other.paidText, t)!,
    );
  }
}
