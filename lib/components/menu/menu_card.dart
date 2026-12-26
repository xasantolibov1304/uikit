// Flutter imports:
import 'package:flutter/material.dart';

// Project imports:
import 'package:uikit/theme/color_theme_data.dart';
import 'package:uikit/theme/radii/uikit_radii.dart';

/// Rows on one card — usually [MenuTile]s — with a line between them.
class MenuCard extends StatelessWidget {
  const MenuCard({required this.children, super.key});

  final List<Widget> children;

  @override
  Widget build(BuildContext context) {
    final radius = BorderRadius.circular(context.radii.xxl);

    return DecoratedBox(
      decoration: BoxDecoration(color: context.surfaceColors.card, borderRadius: radius),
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
