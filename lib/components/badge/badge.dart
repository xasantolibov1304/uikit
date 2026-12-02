// Flutter imports:
import 'package:flutter/material.dart';

// Project imports:
import 'package:uikit/uikit.dart';

const _badgeHeight = 24.0;
const _iconSize = 14.0;

// Figma `radius/xs`; uikit's `radii.xs` is still the old 2px.
const _radius = 6.0;

/// Meaning of a [BadgeWidget], which picks its colors from [BadgeColors].
///
/// [reach], [goal] and [safety] must always show their label — never rely
/// on color alone. [paid] is only for the AI mentor subscription and
/// [warning] only for deadlines.
enum BadgeWidgetType {
  reach,
  goal,
  safety,
  warning,
  done,
  neutral,
  danger,
  paid,
}

/// Status / group label from the 4Prep design system.
///
/// Light and dark variants follow the app theme ([BadgeColors]).
///
/// ```dart
/// BadgeWidget(label: 'Goal', type: BadgeWidgetType.goal)
/// BadgeWidget(
///   label: 'Done',
///   type: BadgeWidgetType.done,
///   icon: AppIcon(UikitAssets.icons.check),
/// )
/// ```
class BadgeWidget extends StatelessWidget {
  const BadgeWidget({
    required this.label,
    this.type = BadgeWidgetType.neutral,
    this.icon,
    super.key,
  });

  final String label;
  final BadgeWidgetType type;

  /// Shown before the label. Gets the badge's text color and a 14px size
  /// through [IconTheme], so an [AppIcon] needs no extra arguments.
  final Widget? icon;

  @override
  Widget build(BuildContext context) {
    final colors = context.badgeColors;
    final foreground = _foreground(colors);
    final isPaid = type == BadgeWidgetType.paid;

    return Container(
      height: _badgeHeight,
      padding: const EdgeInsets.symmetric(horizontal: 8),
      decoration: BoxDecoration(
        color: isPaid ? null : _background(colors),
        border: isPaid ? Border.all(color: foreground) : null,
        borderRadius: BorderRadius.circular(_radius),
      ),
      child: IconTheme.merge(
        data: IconThemeData(size: _iconSize, color: foreground),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            if (icon != null) ...[
              icon!,
              const SizedBox(width: 4),
            ],
            Text(
              label,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: context.baseTextStyle.base5.copyWith(
                fontWeight: FontWeight.w600,
                height: 16 / 12,
                color: foreground,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Color? _background(BadgeColors colors) => switch (type) {
        BadgeWidgetType.reach => colors.reach,
        BadgeWidgetType.goal => colors.goal,
        BadgeWidgetType.safety => colors.safety,
        BadgeWidgetType.warning => colors.warning,
        BadgeWidgetType.done => colors.done,
        BadgeWidgetType.neutral => colors.neutral,
        BadgeWidgetType.danger => colors.danger,
        BadgeWidgetType.paid => null,
      };

  Color _foreground(BadgeColors colors) => switch (type) {
        BadgeWidgetType.reach => colors.reachText,
        BadgeWidgetType.goal => colors.goalText,
        BadgeWidgetType.safety => colors.safetyText,
        BadgeWidgetType.warning => colors.warningText,
        BadgeWidgetType.done => colors.doneText,
        BadgeWidgetType.neutral => colors.neutralText,
        BadgeWidgetType.danger => colors.dangerText,
        BadgeWidgetType.paid => colors.paidText,
      };
}
