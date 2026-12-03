// Flutter imports:
import 'package:flutter/material.dart';

// Project imports:
import 'package:uikit/components/buttons/button.dart';
import 'package:uikit/theme/app_typography_theme_data.dart';
import 'package:uikit/theme/color_theme_data.dart';
import 'package:uikit/theme/colors/colors.dart';
import 'package:uikit/theme/radii/uikit_radii.dart';
import 'package:uikit/theme/shadows/shadows.dart';

const _iconTileSize = 40.0;
const _iconSize = 22.0;

/// Meaning of an [AlertCard], which picks the icon colors from [AlertColors].
enum AlertCardType {
  neutral,
  warning,
  danger,
  success,
}

/// Floating card that reports a problem and offers one action, like the
/// "No internet" card on the 4Prep splash screen.
///
/// Light and dark variants follow the app theme ([AlertColors]).
///
/// ```dart
/// AlertCard(
///   type: AlertCardType.warning,
///   icon: AppIcon(UikitAssets.icons.wifiOff),
///   title: 'No internet',
///   description: 'Turn on Wi-Fi or mobile data.',
///   buttonText: 'Try again',
///   buttonIcon: AppIcon(UikitAssets.icons.refreshCw),
///   onButtonTap: retry,
/// )
/// ```
class AlertCard extends StatelessWidget {
  const AlertCard({
    required this.title,
    this.description,
    this.icon,
    this.type = AlertCardType.neutral,
    this.buttonText,
    this.buttonIcon,
    this.buttonType = ButtonType.primary,
    this.onButtonTap,
    this.isLoading = false,
    super.key,
  });

  final String title;
  final String? description;

  /// Shown in a 40px tile. Gets the [type] color and a 22px size through
  /// [IconTheme], so an `AppIcon` needs no extra arguments.
  final Widget? icon;
  final AlertCardType type;

  /// The button is hidden when this is null.
  final String? buttonText;
  final Widget? buttonIcon;
  final ButtonType buttonType;
  final VoidCallback? onButtonTap;

  /// Shows a spinner in the button and blocks taps.
  final bool isLoading;

  @override
  Widget build(BuildContext context) {
    final colors = context.alertColors;

    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: colors.surface,
        border: Border.all(color: colors.border),
        borderRadius: BorderRadius.circular(context.radii.xl),
        boxShadow: CommonShadows.overlayShadow,
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              if (icon != null) ...[
                _iconTile(context, colors),
                const SizedBox(width: 12),
              ],
              Expanded(child: _texts(context, colors)),
            ],
          ),
          if (buttonText != null) ...[
            const SizedBox(height: 14),
            Button(
              text: buttonText!,
              type: buttonType,
              iconStart: buttonIcon,
              isLoading: isLoading,
              onTap: onButtonTap,
            ),
          ],
        ],
      ),
    );
  }

  Widget _iconTile(BuildContext context, AlertColors colors) {
    final (background, foreground) = switch (type) {
      AlertCardType.neutral => (colors.neutral, colors.neutralIcon),
      AlertCardType.warning => (colors.warning, colors.warningIcon),
      AlertCardType.danger => (colors.danger, colors.dangerIcon),
      AlertCardType.success => (colors.success, colors.successIcon),
    };

    return Container(
      width: _iconTileSize,
      height: _iconTileSize,
      alignment: Alignment.center,
      decoration: BoxDecoration(
        color: background,
        borderRadius: BorderRadius.circular(context.radii.md),
      ),
      child: IconTheme.merge(
        data: IconThemeData(size: _iconSize, color: foreground),
        child: icon!,
      ),
    );
  }

  Widget _texts(BuildContext context, AlertColors colors) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          title,
          style: context.titleTextStyle.title3.copyWith(
            height: 22 / 16,
            color: colors.title,
          ),
        ),
        if (description != null) ...[
          const SizedBox(height: 4),
          Text(
            description!,
            style: context.baseTextStyle.base4.copyWith(
              height: 18 / 13,
              color: colors.description,
            ),
          ),
        ],
      ],
    );
  }
}
