// Flutter imports:
import 'package:flutter/material.dart';

// Project imports:
import 'package:uikit/components/buttons/button.dart';
import 'package:uikit/theme/app_typography_theme_data.dart';
import 'package:uikit/theme/color_theme_data.dart';
import 'package:uikit/theme/shadows/shadows.dart';

// Figma `radius/xl`; uikit's `radii.xl` is still 16px.
const _radius = 24.0;

const _maxWidth = 400.0;

class CustomAlertDialog extends StatelessWidget {
  const CustomAlertDialog({
    required this.title,
    required this.description,
    required this.actionButtonText,
    required this.onAction,
    this.actionButtonType = ButtonType.primary,
    this.cancelButtonText,
    this.onCancel,
    this.axis = Axis.vertical,
    super.key,
  });

  final String title;
  final String? description;

  /// [Axis.vertical] puts the action above cancel, [Axis.horizontal] puts
  /// cancel and action side by side.
  final Axis axis;

  final String actionButtonText;
  final VoidCallback onAction;
  final ButtonType actionButtonType;

  final String? cancelButtonText;
  final VoidCallback? onCancel;

  @override
  Widget build(BuildContext context) {
    final colors = context.alertColors;

    return Dialog(
      elevation: 0,
      backgroundColor: Colors.transparent,
      insetPadding: const EdgeInsets.symmetric(horizontal: 30, vertical: 24),
      child: Container(
        constraints: const BoxConstraints(maxWidth: _maxWidth),
        decoration: BoxDecoration(
          color: colors.surface,
          borderRadius: BorderRadius.circular(_radius),
          boxShadow: CommonShadows.overlayShadow,
        ),
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(20),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Text(
                title,
                style: context.titleTextStyle.title2.copyWith(
                  height: 26 / 20,
                  letterSpacing: -0.24,
                  color: colors.title,
                ),
              ),
              if (description != null) ...[
                const SizedBox(height: 16),
                Text(
                  description!,
                  style: context.baseTextStyle.base2.copyWith(
                    height: 22 / 15,
                    color: colors.description,
                  ),
                ),
              ],
              const SizedBox(height: 16),
              _buttons(),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buttons() {
    final action = Button(
      text: actionButtonText,
      type: actionButtonType,
      onTap: onAction,
    );
    if (cancelButtonText == null) return action;

    final cancel = Button(
      text: cancelButtonText!,
      type: ButtonType.ghost,
      onTap: onCancel,
    );

    return switch (axis) {
      Axis.vertical => Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [action, const SizedBox(height: 8), cancel],
        ),
      Axis.horizontal => Row(
          children: [
            Expanded(child: cancel),
            const SizedBox(width: 8),
            Expanded(child: action),
          ],
        ),
    };
  }
}
