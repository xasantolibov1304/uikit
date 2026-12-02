// Flutter imports:
import 'package:flutter/material.dart';

// Package imports:
import 'package:percent_indicator/percent_indicator.dart';

// Project imports:
import 'package:uikit/theme/color_theme_data.dart';

/// Fill color of the bar. [brand] is the 4Prep default.
enum LinearProgressIndicatorType {
  brand,
  neutral,
  success,
  warning,
  error,
}

const _height = 6.0;

/// 6px pill progress bar from the 4Prep design system ("Progress bar").
class CommonLinearProgressIndicator extends StatelessWidget {
  const CommonLinearProgressIndicator({
    required this.percent,
    this.type = LinearProgressIndicatorType.brand,
    super.key,
  });

  final double percent;

  final LinearProgressIndicatorType type;

  @override
  Widget build(BuildContext context) {
    return LinearPercentIndicator(
      lineHeight: _height,
      animation: true,
      percent: percent,
      padding: EdgeInsets.zero,
      barRadius: const Radius.circular(_height / 2),
      progressColor: _progressColor(context),
      backgroundColor: context.progressColors.track,
    );
  }

  Color _progressColor(BuildContext context) {
    switch (type) {
      case LinearProgressIndicatorType.brand:
        return context.progressColors.value;
      case LinearProgressIndicatorType.neutral:
        return context.borderColors.primary;
      case LinearProgressIndicatorType.success:
        return context.borderColors.success;
      case LinearProgressIndicatorType.warning:
        return context.borderColors.warning;
      case LinearProgressIndicatorType.error:
        return context.borderColors.error;
    }
  }
}
