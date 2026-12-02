// Flutter imports:
import 'package:flutter/material.dart';

// Project imports:
import 'package:uikit/uikit.dart';

const _chipHeight = 36.0;
const _iconSize = 16.0;

/// Selectable filter / option chip from the 4Prep design system.
///
/// A selected chip gets the selected fill and a leading check icon.
/// Light and dark variants follow the app theme ([ChipColors]).
///
/// ```dart
/// ChipWidget(
///   label: 'Computer Science',
///   isSelected: selected,
///   onTap: () => setState(() => selected = !selected),
/// )
/// ```
class ChipWidget extends StatelessWidget {
  const ChipWidget({
    required this.label,
    this.isSelected = false,
    this.onTap,
    super.key,
  });

  final String label;
  final bool isSelected;

  /// Called when the chip is tapped; the owner flips [isSelected].
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final colors = context.chipColors;
    final foreground = isSelected ? colors.selectedText : colors.text;
    final borderRadius = BorderRadius.circular(context.radii.full);

    return Semantics(
      button: true,
      selected: isSelected,
      child: CommonInkWell(
        onTap: onTap,
        height: _chipHeight,
        padding: const EdgeInsets.symmetric(horizontal: 14),
        color: isSelected ? colors.selectedFill : colors.fill,
        border: Border.all(
          color: isSelected ? colors.selectedBorder : colors.border,
        ),
        borderRadius: borderRadius,
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            if (isSelected) ...[
              AppIcon(
                UikitAssets.icons.check,
                size: _iconSize,
                color: foreground,
              ),
              const SizedBox(width: 6),
            ],
            // Not Flexible: chips usually sit in a horizontal ListView,
            // where the width is unbounded.
            Text(
              label,
              maxLines: 1,
              style: context.baseTextStyle.base3.copyWith(
                fontWeight: FontWeight.w500,
                height: 20 / 14,
                color: foreground,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
