// Flutter imports:
import 'package:flutter/material.dart';

// Package imports:
import 'package:liquid_glass_ios_widgets/liquid_glass_ios_widgets.dart';

// Project imports:
import 'package:uikit/components/icon/app_icon.dart';
import 'package:uikit/components/loaders/loading_indicator.dart';
import 'package:uikit/gen/assets.gen.dart';
import 'package:uikit/theme/color_theme_data.dart';
import 'package:uikit/theme/colors/colors.dart';

/// Size of [AppBarButton]: the round buttons of [AppBarInternal].
const kAppBarButtonSize = 44.0;
const _iconSize = 20.0;

/// A round icon button for an app bar — the look of [AppBarInternal]'s back
/// button, for its `leading` and `actions`.
///
/// Native Liquid Glass on iOS 26+, a flat circle in the theme's
/// [AppBarColors] elsewhere. On the glass it shows the SF Symbol
/// [systemImage], colored by the system, or — when there is none — [icon]
/// itself in [AppBarColors.buttonIcon], so an icon with no SF Symbol (e.g.
/// `checkCheck`) looks the same everywhere. While [isLoading] it is the flat
/// circle with a loader on every platform, and does not react to taps.
class AppBarButton extends StatelessWidget {
  const AppBarButton({
    required this.icon,
    required this.onTap,
    required this.semanticLabel,
    this.systemImage,
    this.isLoading = false,
    super.key,
  });

  /// Shown on the flat circle, and on Liquid Glass when [systemImage] is
  /// `null`.
  final SvgGenImage icon;

  /// The SF Symbol shown on Liquid Glass instead of [icon], e.g.
  /// `chevron.backward`.
  final String? systemImage;

  final VoidCallback? onTap;

  /// Read by screen readers: what the button does.
  final String semanticLabel;

  final bool isLoading;

  @override
  Widget build(BuildContext context) {
    final onTap = isLoading ? null : this.onTap;

    return Semantics(
      button: true,
      enabled: onTap != null,
      label: semanticLabel,
      onTap: onTap,
      excludeSemantics: true,
      child: SizedBox.square(
        dimension: kAppBarButtonSize,
        child: isLoading
            ? _Fallback(
                onTap: null,
                child: const LoadingIndicator(size: _iconSize),
              )
            : LiquidGlassAdaptive(
                glass: _glass(context, onTap),
                fallback: _Fallback(
                  onTap: onTap,
                  child: AppIcon(
                    icon,
                    size: _iconSize,
                    color: context.appBarColors.buttonIcon,
                  ),
                ),
              ),
      ),
    );
  }

  Widget _glass(BuildContext context, VoidCallback? onTap) {
    final systemImage = this.systemImage;
    if (systemImage != null) {
      // No colors here: the system turns the glass and the icon light or dark
      // together, to suit whatever is behind them.
      return LiquidGlassButton.icon(
        systemImage: systemImage,
        dimension: kAppBarButtonSize,
        onPressed: onTap,
      );
    }
    return LiquidGlassContainer(
      shape: const LiquidGlassShape.circle(),
      width: kAppBarButtonSize,
      height: kAppBarButtonSize,
      onTap: onTap,
      // The glass takes the taps, with its native press effect.
      child: IgnorePointer(
        child: Center(
          child: AppIcon(
            icon,
            size: _iconSize,
            color: context.appBarColors.buttonIcon,
          ),
        ),
      ),
    );
  }
}

/// The flat circle used where there is no Liquid Glass.
class _Fallback extends StatelessWidget {
  const _Fallback({required this.onTap, required this.child});

  final VoidCallback? onTap;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    final colors = context.appBarColors;

    return GestureDetector(
      onTap: onTap,
      child: DecoratedBox(
        decoration: BoxDecoration(
          color: colors.button,
          border: Border.all(color: colors.buttonBorder),
          shape: BoxShape.circle,
        ),
        child: Center(child: child),
      ),
    );
  }
}
