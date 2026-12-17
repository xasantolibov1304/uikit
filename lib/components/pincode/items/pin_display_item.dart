// Flutter imports:
import 'package:flutter/material.dart';

// Project imports:
import 'package:uikit/components/pincode/pincode_colors.dart';

// Project imports:
import 'package:uikit/theme/app_typography_theme_data.dart';

class PinDisplayItem extends StatelessWidget {
  const PinDisplayItem({
    required this.pinLength,
    required this.activeIndex,
    this.errorMessage,
    this.colors,
    this.dotSize = 12.0,
    this.spacing = 20.0,
    super.key,
  });

  final int pinLength;
  final int activeIndex;

  final String? errorMessage;

  /// Defaults to [PincodeColors.of] the theme.
  final PincodeColors? colors;

  final double dotSize;
  final double spacing;

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: List.generate(
            pinLength,
            (index) => Padding(
              padding: EdgeInsets.only(
                right: index < pinLength - 1 ? spacing : 0,
              ),
              child: _buildDot(context, index),
            ),
          ),
        ),
        if (errorMessage != null) ...[
          const SizedBox(height: 12),
          Text(
            errorMessage!,
            style: context.baseTextStyle.base3.copyWith(
              color: (colors ?? PincodeColors.of(context)).errorText,
            ),
          ),
        ],
      ],
    );
  }

  Widget _buildDot(BuildContext context, int index) {
    final colors = this.colors ?? PincodeColors.of(context);
    final isFilled = index < activeIndex;
    final Color dotColor;

    if (errorMessage != null) {
      dotColor = colors.dotError;
    } else if (pinLength == activeIndex) {
      dotColor = colors.dotComplete;
    } else if (isFilled) {
      dotColor = colors.dotFilled;
    } else {
      dotColor = colors.dotEmpty;
    }

    return Container(
      width: dotSize,
      height: dotSize,
      decoration: BoxDecoration(
        color: dotColor,
        shape: BoxShape.circle,
      ),
    );
  }
}
