// Flutter imports:
import 'package:flutter/material.dart';

// Project imports:
import 'package:uikit/theme/color_theme_data.dart';

/// The bar a screen's buttons sit on at its bottom, clear of the home
/// indicator. It grows and shrinks smoothly when its [children] change.
class BottomActionBar extends StatelessWidget {
  const BottomActionBar({
    required this.children,
    this.spacing = 8,
    this.padding = const EdgeInsets.fromLTRB(20, 12, 20, 0),
    super.key,
  });

  /// The buttons, the main one first.
  final List<Widget> children;
  final double spacing;

  /// Inside the safe area, which keeps at least 12px under the bar.
  final EdgeInsetsGeometry padding;

  @override
  Widget build(BuildContext context) {
    return ColoredBox(
      color: context.surfaceColors.card,
      child: SafeArea(
        top: false,
        minimum: const EdgeInsets.only(bottom: 12),
        child: Padding(
          padding: padding,
          child: AnimatedSize(
            duration: const Duration(milliseconds: 250),
            alignment: Alignment.topCenter,
            child: Column(
              spacing: spacing,
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: children,
            ),
          ),
        ),
      ),
    );
  }
}
