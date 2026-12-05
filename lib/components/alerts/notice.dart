// Flutter imports:
import 'package:flutter/material.dart';

// Project imports:
import 'package:uikit/theme/radii/uikit_radii.dart';
import 'package:uikit/common/gesture_detector.dart';
import 'package:uikit/components/buttons/button.dart';
import 'package:uikit/gen/assets.gen.dart';
import 'package:uikit/theme/app_typography_theme_data.dart';
import 'package:uikit/theme/color_theme_data.dart';

enum NoticeType {
  neutral,
  info,
  error,
  warning,
  success,
}

class Notice extends StatelessWidget {
  const Notice({
    this.title,
    this.description,
    this.onDismiss,
    this.buttonText,
    this.backgroundType = NoticeType.neutral,
    this.iconType = NoticeType.neutral,
    this.buttonType = ButtonType.primary,
    this.onButtonTap,
    this.icon,
    super.key,
  });

  /// Replaces the [iconType] icon, e.g. `UikitAssets.icons.wifiOff`. It is
  /// tinted with the [iconType] color and drawn at 24px, like the default one.
  final SvgGenImage? icon;

  final String? title;
  final String? description;

  final VoidCallback? onDismiss;

  final String? buttonText;
  final ButtonType buttonType;
  final VoidCallback? onButtonTap;

  final NoticeType backgroundType;
  final NoticeType iconType;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: _backgroundColor(context),
        borderRadius: BorderRadius.circular(context.radii.xl),
      ),
      child: Row(
        // A notice that is only a description centres its icon on the text;
        // with a title or a button the icon stays by the first line.
        crossAxisAlignment: title == null && buttonText == null
            ? CrossAxisAlignment.center
            : CrossAxisAlignment.start,
        children: [
          _icon(context),
          const SizedBox(width: 8),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                if (title != null) ...[
                  Text(
                    title!,
                    style: context.titleTextStyle.title3,
                  ),
                ],
                if (title != null && description != null) ...[
                  const SizedBox(height: 8),
                ],
                if (description != null) ...[
                  Text(
                    description!,
                    style: context.baseTextStyle.base4.copyWith(
                      color: _descriptionColor(context),
                    )
                  ),
                ],
                if (buttonText != null) ...[
                  const SizedBox(height: 12),
                  Row(
                    children: [
                      Button(
                        type: buttonType,
                        text: buttonText!,
                        onTap: onButtonTap,
                        size: ButtonSize.small,
                      ),
                    ],
                  ),
                ],
              ],
            ),
          ),
          if (onDismiss != null) ...[
            const SizedBox(width: 24),
            CommonGestureDetector(
              onTap: onDismiss,
              child: UikitAssets.icons24.closeCircle.svg(),
            ),
          ],
        ],
      ),
    );
  }

  Widget _icon(BuildContext context) {
    final icon = this.icon;
    if (icon != null) {
      return icon.svg(
        width: 24,
        height: 24,
        colorFilter: ColorFilter.mode(_iconColor(context), BlendMode.srcIn),
      );
    }

    switch (iconType) {
      case NoticeType.neutral:
        return UikitAssets.icons24.infoFilled.svg(
          colorFilter: ColorFilter.mode(
            _iconColor(context),
            BlendMode.srcIn,
          ),
        );
      case NoticeType.info:
        return UikitAssets.icons24.infoFilled.svg(
          colorFilter: ColorFilter.mode(
            _iconColor(context),
            BlendMode.srcIn,
          ),
        );
      case NoticeType.error:
        return UikitAssets.icons24.closeSquare.svg();
      case NoticeType.warning:
        return UikitAssets.icons24.warningTriangle.svg();
      case NoticeType.success:
        return UikitAssets.icons24.checkCircle.svg();
    }
  }

  Color _iconColor(BuildContext context) {
    switch (iconType) {
      case NoticeType.neutral:
        return context.iconColors.tertiary;
      case NoticeType.info:
        return context.iconColors.info;
      case NoticeType.error:
        return context.iconColors.error;
      case NoticeType.warning:
        return context.iconColors.warning;
      case NoticeType.success:
        return context.iconColors.success;
    }
  }

  /// The 4Prep Figma notices write in the dark shade of their type — the same
  /// shades the badges use (an info notice is #1D3A8A, like a "safety" badge).
  Color _descriptionColor(BuildContext context) {
    switch (backgroundType) {
      case NoticeType.neutral:
        return context.textColors.secondary;
      case NoticeType.info:
        return context.badgeColors.safetyText;
      case NoticeType.error:
        return context.badgeColors.dangerText;
      case NoticeType.warning:
        return context.badgeColors.warningText;
      case NoticeType.success:
        return context.badgeColors.doneText;
    }
  }

  Color _backgroundColor(BuildContext context) {
    switch (backgroundType) {
      case NoticeType.neutral:
        return context.surfaceColors.tertiary;
      case NoticeType.info:
        return context.surfaceColors.info;
      case NoticeType.error:
        return context.surfaceColors.error;
      case NoticeType.warning:
        return context.surfaceColors.warning;
      case NoticeType.success:
        return context.surfaceColors.success;
    }
  }
}
