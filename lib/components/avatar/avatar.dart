// Flutter imports:
import 'package:flutter/material.dart';

// Package imports:
import 'package:cached_network_image/cached_network_image.dart';

// Project imports:
import 'package:uikit/theme/radii/uikit_radii.dart';
import 'package:uikit/gen/assets.gen.dart';
import 'package:uikit/theme/app_typography_theme_data.dart';
import 'package:uikit/theme/color_theme_data.dart';

const _defaultSize = 44.0;
const _statusSize = 14.0;

/// The outline of an [AvatarWidget].
enum AvatarShape {
  /// A circle (the default).
  circle,

  /// A square with `radii.xl` corners.
  rounded,
}

enum AvatarType {
  placeholder,
  initials,
  image,
  icon,
}

class AvatarWidget extends StatelessWidget {
  const AvatarWidget.placeholder({
    this.statusIcon,
    this.isOnline = false,
    this.size = _defaultSize,
    this.shape = AvatarShape.circle,
    super.key,
  })  : type = AvatarType.placeholder,
        imageUrl = null,
        initials = null,
        icon = null;

  const AvatarWidget.initials({
    required this.initials,
    this.statusIcon,
    this.isOnline = false,
    this.size = _defaultSize,
    this.shape = AvatarShape.circle,
    super.key,
  })  : type = AvatarType.initials,
        imageUrl = null,
        icon = null;

  const AvatarWidget.image({
    required this.imageUrl,
    this.statusIcon,
    this.isOnline = false,
    this.size = _defaultSize,
    this.shape = AvatarShape.circle,
    super.key,
  })  : type = AvatarType.image,
        initials = null,
        icon = null;

  const AvatarWidget.icon({
    required this.icon,
    this.statusIcon,
    this.isOnline = false,
    this.size = _defaultSize,
    this.shape = AvatarShape.circle,
    super.key,
  })  : type = AvatarType.icon,
        imageUrl = null,
        initials = null;

  final String? imageUrl;
  final String? initials;
  final Widget? icon;

  final AvatarType type;

  final bool isOnline;

  /// The avatar's diameter.
  final double size;

  /// A circle by default; [AvatarShape.rounded] for a rounded square.
  final AvatarShape shape;
  final Widget? statusIcon;

  BorderRadius _borderRadius(BuildContext context) => BorderRadius.circular(
        shape == AvatarShape.circle ? context.radii.full : context.radii.xl,
      );

  @override
  Widget build(BuildContext context) {
    // Only as wide as the avatar, so a parent can center it.
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Stack(
          children: [
            Container(
              width: size,
              height: size,
              decoration: BoxDecoration(
                borderRadius: _borderRadius(context),
                color: context.surfaceColors.primary,
              ),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  _widget(context),
                ],
              ),
            ),
            Positioned(
              right: 0,
              bottom: 0,
              child: isOnline
                  ? Container(
                      width: _statusSize,
                      height: _statusSize,
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        color: context.additionalColors.additional4,
                        border: Border.all(
                          width: 2,
                          color: context.borderColors.invert,
                        ),
                      ),
                    )
                  : statusIcon ?? const SizedBox.shrink(),
            ),
          ],
        ),
      ],
    );
  }

  Widget _widget(BuildContext context) {
    return switch (type) {
      AvatarType.placeholder => UikitAssets.icons24.user.svg(),
      AvatarType.initials => Center(
          child: Text(
            initials ?? '',
            style: context.titleTextStyle.title3.copyWith(
              color: context.textColors.info,
            ),
          ),
        ),
      AvatarType.image => ClipRRect(
          borderRadius: _borderRadius(context),
          child: CachedNetworkImage(
            fit: BoxFit.cover,
            imageUrl: imageUrl!,
            width: size,
            height: size,
            errorWidget: (context, url, error) =>
                UikitAssets.icons24.user.svg(),
          ),
        ),
      AvatarType.icon => icon!,
    };
  }
}
