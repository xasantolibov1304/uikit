// Flutter imports:
import 'package:flutter/material.dart';

// Project imports:
import 'package:uikit/common/ink_well.dart';
import 'package:uikit/components/icon/app_icon.dart';
import 'package:uikit/components/icon/icon_tile.dart';
import 'package:uikit/gen/assets.gen.dart';
import 'package:uikit/theme/app_typography_theme_data.dart';
import 'package:uikit/theme/color_theme_data.dart';
import 'package:uikit/theme/radii/uikit_radii.dart';

const _iconSize = 20.0;
const _iconTileSize = 40.0;

/// How a [MenuTile] draws its icon.
enum MenuTileIconStyle {
  /// On a tinted square.
  tile,

  /// The icon alone.
  plain,
}

/// One row of a [MenuCard]: an icon, a title with an optional [subtitle]
/// under it, and on the right a [value], a [trailing] widget, or a chevron
/// when it opens something.
///
/// ```dart
/// MenuCard(
///   children: [
///     MenuTile(icon: UikitAssets.icons.bell, title: 'Notifications', onTap: open),
///     MenuTile(icon: UikitAssets.icons.logOut, title: 'Sign out', isDestructive: true, onTap: signOut),
///   ],
/// )
/// ```
class MenuTile extends StatelessWidget {
  const MenuTile({
    required this.icon,
    required this.title,
    this.subtitle,
    this.subtitleColor,
    this.value,
    this.trailing,
    this.iconStyle = MenuTileIconStyle.plain,
    this.isDestructive = false,
    this.showChevron = true,
    this.onTap,
    super.key,
  });

  final SvgGenImage icon;
  final String title;
  final String? subtitle;

  /// The secondary text color when `null`.
  final Color? subtitleColor;
  final String? value;

  /// Takes the chevron's place.
  final Widget? trailing;
  final MenuTileIconStyle iconStyle;

  /// Red, e.g. for signing out.
  final bool isDestructive;

  /// Whether a row with [onTap] and no [trailing] ends in a chevron.
  final bool showChevron;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final subtitle = this.subtitle;
    final value = this.value;
    final titleStyle = switch (iconStyle) {
      MenuTileIconStyle.tile => context.baseTextStyle.base2.semibold,
      MenuTileIconStyle.plain => context.baseTextStyle.base2.medium,
    };
    final iconColor = isDestructive ? context.iconColors.error : context.iconColors.primary;

    return CommonInkWell(
      onTap: onTap,
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      child: ConstrainedBox(
        constraints: const BoxConstraints(minHeight: _iconTileSize),
        child: Row(
          children: [
            switch (iconStyle) {
              MenuTileIconStyle.plain => AppIcon(icon, size: _iconSize, color: iconColor),
              MenuTileIconStyle.tile => IconTile(
                icon: icon,
                color: iconColor,
                background: context.surfaceColors.secondary,
                size: _iconTileSize,
                radius: context.radii.lg,
              ),
            },
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(title, style: isDestructive ? titleStyle.copyWith(color: context.textColors.error) : titleStyle),
                  if (subtitle != null)
                    Text(
                      subtitle,
                      style: context.baseTextStyle.base3.copyWith(color: subtitleColor ?? context.textColors.secondary),
                    ),
                ],
              ),
            ),
            if (value != null) ...[
              const SizedBox(width: 8),
              Text(value, style: context.baseTextStyle.base3.copyWith(color: context.textColors.secondary)),
            ],
            if (trailing case final trailing?) ...[
              const SizedBox(width: 8),
              trailing,
            ] else if (onTap != null && showChevron) ...[
              const SizedBox(width: 8),
              AppIcon(UikitAssets.icons.chevronRight, size: _iconSize, color: context.iconColors.tertiary),
            ],
          ],
        ),
      ),
    );
  }
}
