// Flutter imports:
import 'package:flutter/material.dart';

// Project imports:
import 'package:uikit/theme/app_typography_theme_data.dart';
import 'package:uikit/theme/color_theme_data.dart';

/// A small label over its value, e.g. on an info card. A missing [value]
/// reads [placeholder], in a paler color.
class LabeledValue extends StatelessWidget {
  const LabeledValue({
    required this.label,
    this.value,
    this.placeholder = '—',
    this.spacing = 4,
    this.padding = EdgeInsets.zero,
    super.key,
  });

  final String label;
  final String? value;

  /// Stands in for a `null` or empty [value], e.g. "Not specified".
  final String placeholder;

  /// Between the label and the value.
  final double spacing;
  final EdgeInsetsGeometry padding;

  @override
  Widget build(BuildContext context) {
    final value = this.value;
    final style = context.baseTextStyle.base2;

    return Padding(
      padding: padding,
      child: Column(
        spacing: spacing,
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            label,
            style: context.baseTextStyle.base3.copyWith(color: context.textColors.secondary),
          ),
          if (value == null || value.isEmpty)
            Text(placeholder, style: style.copyWith(color: context.textColors.tertiary))
          else
            Text(value, style: style.medium),
        ],
      ),
    );
  }
}
