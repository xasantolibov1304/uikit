// Flutter imports:
import 'package:flutter/material.dart';

// Project imports:
import 'package:uikit/common/ink_well.dart';
import 'package:uikit/theme/card/uikit_card_theme.dart';
import 'package:uikit/theme/color_theme_data.dart';
import 'package:uikit/theme/radii/uikit_radii.dart';

/// The card surface the sections of a screen are drawn on. Its corners and
/// shadow come from the app's [UikitCardTheme]. With [onTap] the whole card is
/// tappable, with ink over it.
class CardShell extends StatelessWidget {
  const CardShell({
    required this.child,
    this.padding = const EdgeInsets.all(16),
    this.onTap,
    super.key,
  });

  final Widget child;
  final EdgeInsetsGeometry padding;

  /// Opens what the card is about; the card does not react when `null`.
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final cardTheme = context.uikitCardTheme;

    // Also without an onTap, so that a card that is disabled for a while keeps
    // its ink and the state of its child.
    return CommonInkWell(
      onTap: onTap,
      padding: padding,
      color: context.surfaceColors.card,
      border: Border.all(color: context.borderColors.primary),
      borderRadius: BorderRadius.circular(cardTheme.radius ?? context.radii.lg),
      boxShadow: cardTheme.shadow,
      child: child,
    );
  }
}
