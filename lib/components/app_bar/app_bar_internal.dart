// Flutter imports:
import 'package:flutter/material.dart';

// Package imports:
import 'package:liquid_glass_ios_widgets/liquid_glass_ios_widgets.dart';

// Project imports:
import 'package:uikit/components/icon/app_icon.dart';
import 'package:uikit/gen/assets.gen.dart';
import 'package:uikit/theme/app_typography_theme_data.dart';
import 'package:uikit/theme/color_theme_data.dart';
import 'package:uikit/theme/colors/colors.dart';

/// 48px content row with 8px above and below it.
const _height = 64.0;
const _horizontalPadding = 20.0;
const _titleGap = 12.0;
const _buttonSize = 44.0;
const _buttonIconSize = 20.0;

/// Untinted glass turns light or dark with whatever is behind it, which hides
/// the icon when the page background does not match the theme.
const _glassTintOpacity = 0.7;

/// App bar from the 4Prep design system, with a round back button.
///
/// The button is native Liquid Glass on iOS 26+ and a flat circle elsewhere.
/// Its colors follow the app theme ([AppBarColors]).
class AppBarInternal extends StatelessWidget implements PreferredSizeWidget {
  const AppBarInternal({
    this.title,
    this.subtitle,
    this.leading,
    this.canPop = true,
    this.centerTitle = false,
    this.automaticallyImplyLeading = true,
    this.actions,
    this.onPop,
    this.backgroundColor,
    this.titleTextStyle,
    this.subtitleTextStyle,
    this.forceMaterialTransparency = true,
    super.key,
  });

  final String? title;
  final String? subtitle;
  final Widget? leading;

  final bool canPop;
  final bool centerTitle;
  final bool automaticallyImplyLeading;

  final List<Widget>? actions;

  final Color? backgroundColor;
  final TextStyle? titleTextStyle;
  final TextStyle? subtitleTextStyle;

  final void Function()? onPop;

  final bool forceMaterialTransparency;

  @override
  Widget build(BuildContext context) {
    final leading = automaticallyImplyLeading ? _leading(context) : null;

    return AppBar(
      elevation: 0,
      actions: actions,
      toolbarHeight: _height,
      leadingWidth: _horizontalPadding + _buttonSize,
      titleSpacing: leading != null ? _titleGap : _horizontalPadding,
      centerTitle: centerTitle,
      surfaceTintColor: Colors.transparent,
      forceMaterialTransparency: forceMaterialTransparency,
      automaticallyImplyLeading: false,
      // The shadow and press effect of the glass extend past the toolbar.
      clipBehavior: Clip.none,
      leading: leading,
      backgroundColor: backgroundColor ?? context.surfaceColors.primary,
      title: title == null
          ? null
          : Column(
              crossAxisAlignment: centerTitle
                  ? CrossAxisAlignment.center
                  : CrossAxisAlignment.start,
              children: [
                Text(
                  title!,
                  style: titleTextStyle ?? context.baseTextStyle.base1,
                ),
                if (subtitle != null) ...[
                  Text(
                    subtitle!,
                    maxLines: 1,
                    style:
                        subtitleTextStyle ?? context.baseTextStyle.base3.copyWith(
                          color: context.textColors.tertiary,
                        ),
                  ),
                ],
              ],
            ),
    );
  }

  Widget? _leading(BuildContext context) {
    final Widget child;
    if (leading != null) {
      child = leading!;
    } else if (canPop && Navigator.of(context).canPop()) {
      child = _backButton(context);
    } else {
      return null;
    }

    return Padding(
      padding: const EdgeInsetsDirectional.only(start: _horizontalPadding),
      child: Center(child: child),
    );
  }

  Widget _backButton(BuildContext context) {
    final colors = context.appBarColors;
    final onTap = onPop ?? () => Navigator.of(context).pop();
    final icon = Center(
      child: AppIcon(
        UikitAssets.icons.chevronLeft,
        size: _buttonIconSize,
        color: colors.buttonIcon,
      ),
    );

    return Semantics(
      button: true,
      label: MaterialLocalizations.of(context).backButtonTooltip,
      onTap: onTap,
      excludeSemantics: true,
      child: SizedBox.square(
        dimension: _buttonSize,
        child: LiquidGlassAdaptive(
          glass: LiquidGlassContainer(
            shape: const LiquidGlassShape.circle(),
            tint: colors.button.withValues(alpha: _glassTintOpacity),
            onTap: onTap,
            // The native glass view under the icon handles the touches.
            child: IgnorePointer(child: icon),
          ),
          fallback: GestureDetector(
            onTap: onTap,
            child: DecoratedBox(
              decoration: BoxDecoration(
                color: colors.button,
                border: Border.all(color: colors.buttonBorder),
                shape: BoxShape.circle,
              ),
              child: icon,
            ),
          ),
        ),
      ),
    );
  }

  @override
  Size get preferredSize => const Size.fromHeight(_height);
}
