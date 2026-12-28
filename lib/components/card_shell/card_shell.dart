// Flutter imports:
import 'package:flutter/material.dart';

// Project imports:
import 'package:uikit/theme/card/uikit_card_theme.dart';
import 'package:uikit/theme/color_theme_data.dart';
import 'package:uikit/theme/radii/uikit_radii.dart';

/// The card surface the sections of a screen are drawn on. Its corners and
/// shadow come from the app's [UikitCardTheme].
class CardShell extends StatelessWidget {
  const CardShell({
    required this.child,
    this.padding = const EdgeInsets.all(16),
    super.key,
  });

  final Widget child;
  final EdgeInsetsGeometry padding;

  @override
  Widget build(BuildContext context) {
    final cardTheme = context.uikitCardTheme;

    return Container(
      padding: padding,
      decoration: BoxDecoration(
        color: context.surfaceColors.card,
        border: Border.all(color: context.borderColors.primary),
        borderRadius: BorderRadius.circular(cardTheme.radius ?? context.radii.lg),
        boxShadow: cardTheme.shadow,
      ),
      child: child,
    );
  }
}
