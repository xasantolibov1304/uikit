// Flutter imports:
import 'package:flutter/material.dart';

// Project imports:
import 'package:uikit/gen/assets.gen.dart';

typedef EmptyStateModelBuilder = EmptyStateModel Function(BuildContext context);

class EmptyStateModel {
  const EmptyStateModel({
    required this.title,
    this.imagePath,
    this.icon,
    this.description,
    this.extraContent,
    this.buttonText,
    this.buttonIcon,
    this.onButtonPressed,
  });

  final String? imagePath;

  /// An icon in a tinted circle above [title] — a lighter alternative to
  /// [imagePath], with smaller texts, e.g. `UikitAssets.icons.bell`. Ignored
  /// when [imagePath] is given.
  final SvgGenImage? icon;

  final String title;

  final String? description;

  final Widget? extraContent;

  final String? buttonText;

  /// Shown before [buttonText]; an `AppIcon` gets the button's color and size.
  final Widget? buttonIcon;

  final VoidCallback? onButtonPressed;
}
