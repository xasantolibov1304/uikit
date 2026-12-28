// Flutter imports:
import 'package:flutter/material.dart';

// Project imports:
import 'package:uikit/theme/card/uikit_card_theme.dart';
import 'package:uikit/theme/color_theme_data.dart';
import 'package:uikit/theme/radii/uikit_radii.dart';

/// Rows on one card — usually [MenuTile]s — with a line between them. Its
/// corners and border come from the app's [UikitCardTheme].
class MenuCard extends StatelessWidget {
  const MenuCard({required this.children, super.key});

  final List<Widget> children;

  @override
  Widget build(BuildContext context) {
    final cardTheme = context.uikitCardTheme;
    final radius = BorderRadius.circular(cardTheme.menuRadius ?? context.radii.xxl);

    return Container(
      decoration: BoxDecoration(color: context.surfaceColors.card, borderRadius: radius),
      // Over the rows, so their ink does not cover it.
      foregroundDecoration: cardTheme.menuHasBorder
          ? BoxDecoration(border: Border.all(color: context.borderColors.primary), borderRadius: radius)
          : null,
      child: ClipRRect(
        borderRadius: radius,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            for (final (index, child) in children.indexed) ...[
              if (index > 0)
                Divider(
                  height: 1,
                  thickness: 1,
                  indent: 16,
                  endIndent: 16,
                  color: context.borderColors.primary,
                ),
              child,
            ],
          ],
        ),
      ),
    );
  }
}
