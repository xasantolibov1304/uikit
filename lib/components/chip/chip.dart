// Flutter imports:
import 'package:flutter/material.dart';

// Project imports:
import 'package:uikit/uikit.dart';

const _chipHeight = 36.0;
const _iconSize = 16.0;
const _animationDuration = Duration(milliseconds: 200);

/// Selectable filter / option chip from the 4Prep design system.
///
/// A selected chip gets the selected fill and a leading check icon. Changes of
/// [isSelected] are animated, unless the system asks to reduce motion.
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
    return Semantics(
      button: true,
      selected: isSelected,
      // 0 is unselected, 1 is selected. Only the progress is animated, so a
      // theme change is not delayed by the chip.
      child: TweenAnimationBuilder<double>(
        tween: Tween(end: isSelected ? 1 : 0),
        duration: MediaQuery.disableAnimationsOf(context)
            ? Duration.zero
            : _animationDuration,
        curve: Curves.easeInOut,
        builder: (context, progress, _) => _buildChip(context, progress),
      ),
    );
  }

  Widget _buildChip(BuildContext context, double progress) {
    final colors = context.chipColors;

    return CommonInkWell(
      onTap: onTap,
      height: _chipHeight,
      padding: const EdgeInsets.symmetric(horizontal: 14),
      color: Color.lerp(colors.fill, colors.selectedFill, progress),
      border: Border.all(
        color: Color.lerp(colors.border, colors.selectedBorder, progress)!,
      ),
      borderRadius: BorderRadius.circular(context.radii.full),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          if (progress > 0) _buildCheck(colors, progress),
          // Not Flexible: chips usually sit in a horizontal ListView,
          // where the width is unbounded.
          Text(
            label,
            maxLines: 1,
            style: context.baseTextStyle.base3.copyWith(
              fontWeight: FontWeight.w500,
              height: 20 / 14,
              color: Color.lerp(colors.text, colors.selectedText, progress),
            ),
          ),
        ],
      ),
    );
  }

  /// The check icon with its gap, growing from zero width.
  Widget _buildCheck(ChipColors colors, double progress) {
    return ClipRect(
      child: Align(
        alignment: AlignmentDirectional.centerStart,
        widthFactor: progress,
        heightFactor: 1,
        child: Padding(
          padding: const EdgeInsetsDirectional.only(end: 6),
          child: Opacity(
            opacity: progress,
            child: Transform.scale(
              scale: progress,
              // The color stays fixed: SvgPicture reloads the icon for every
              // new color, which would flicker during the animation.
              child: AppIcon(
                UikitAssets.icons.check,
                size: _iconSize,
                color: colors.selectedText,
              ),
            ),
          ),
        ),
      ),
    );
  }
}
