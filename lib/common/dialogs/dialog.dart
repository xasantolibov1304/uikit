// Flutter imports:
import 'package:flutter/material.dart';

// Project imports:
import 'package:uikit/common/dialogs/alert_dialog.dart';
import 'package:uikit/components/buttons/button.dart';
import 'package:uikit/theme/color_theme_data.dart';

class CustomDialog {
  static Future<T?> showAlertDialog<T>(
    BuildContext context, {
    required String title,
    required String actionButtonText,
    required VoidCallback onAction,
    ButtonType actionButtonType = ButtonType.primary,
    String? description,
    String? cancelButtonText,
    VoidCallback? onCancel,
    Axis axis = Axis.vertical,
    bool barrierDismissible = true,
  }) {
    return showDialog(
      context: context,
      useSafeArea: true,
      barrierDismissible: barrierDismissible,
      barrierColor: context.alertColors.scrim,
      builder: (context) {
        return CustomAlertDialog(
          axis: axis,
          title: title,
          onAction: onAction,
          onCancel: onCancel,
          description: description,
          actionButtonType: actionButtonType,
          actionButtonText: actionButtonText,
          cancelButtonText: cancelButtonText,
        );
      },
    );
  }
}
