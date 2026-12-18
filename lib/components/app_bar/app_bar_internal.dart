// Flutter imports:
import 'package:flutter/material.dart';

// Project imports:
import 'package:uikit/components/app_bar/app_bar_button.dart';
import 'package:uikit/gen/assets.gen.dart';
import 'package:uikit/theme/app_typography_theme_data.dart';
import 'package:uikit/theme/color_theme_data.dart';
import 'package:uikit/theme/colors/colors.dart';

/// 48px content row with 8px above and below it.
const _height = 64.0;
const _horizontalPadding = 20.0;
const _titleGap = 12.0;

/// App bar from the 4Prep design system, with a round back button.
///
/// The button is an [AppBarButton]: native Liquid Glass on iOS 26+, a flat
/// circle in the theme's [AppBarColors] elsewhere. Use [AppBarButton] for
/// round buttons in [actions] too.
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
      leadingWidth: _horizontalPadding + kAppBarButtonSize,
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
                        subtitleTextStyle ??
                        context.baseTextStyle.base3.copyWith(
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
    return AppBarButton(
      icon: UikitAssets.icons.chevronLeft,
      systemImage: 'chevron.backward',
      semanticLabel: MaterialLocalizations.of(context).backButtonTooltip,
      onTap: onPop ?? () => Navigator.of(context).pop(),
    );
  }

  @override
  Size get preferredSize => const Size.fromHeight(_height);
}
