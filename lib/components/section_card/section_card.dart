// Flutter imports:
import 'package:flutter/material.dart';

// Project imports:
import 'package:uikit/components/badge/badge.dart';
import 'package:uikit/theme/app_typography_theme_data.dart';
import 'package:uikit/theme/color_theme_data.dart';
import 'package:uikit/theme/radii/uikit_radii.dart';

/// A section of a screen as a card: a heading — with [count] beside it when
/// given — an optional line on what it is for, and its content.
class SectionCard extends StatelessWidget {
  const SectionCard({required this.title, required this.child, this.subtitle, this.count, super.key});

  final String title;

  /// What the section is for; no line when `null`.
  final String? subtitle;
  final Widget child;

  /// How many items the section holds; no badge when `null`.
  final int? count;

  @override
  Widget build(BuildContext context) {
    final subtitle = this.subtitle;
    final count = this.count;

    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: context.surfaceColors.card,
        border: Border.all(color: context.borderColors.primary),
        borderRadius: BorderRadius.circular(context.radii.lg),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Row(
            spacing: 8,
            children: [
              Flexible(child: Text(title, style: context.titleTextStyle.title4)),
              if (count != null) BadgeWidget(label: '$count', type: BadgeWidgetType.done),
            ],
          ),
          if (subtitle != null) ...[
            const SizedBox(height: 4),
            Text(subtitle, style: context.baseTextStyle.base3.copyWith(color: context.textColors.secondary)),
          ],
          const SizedBox(height: 16),
          child,
        ],
      ),
    );
  }
}
