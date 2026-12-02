// Flutter imports:
import 'package:flutter/material.dart';

// Project imports:
import 'package:uikit/common/gesture_detector.dart';
import 'package:uikit/theme/color_theme_data.dart';

const _trackWidth = 44.0;
const _trackHeight = 28.0;
const _thumbSize = 22.0;
const _thumbInset = 3.0;

const _animationDuration = Duration(milliseconds: 200);

/// On/off switch from the 4Prep design system ("Toggle").
///
/// 44×28 track with a 22px thumb; colors come from [SwitcherColors].
/// When it sits in a settings row, make the whole row the touch target
/// (≥44px), as `SwitcherCard` does.
class Switcher extends StatelessWidget {
  const Switcher({
    required this.value,
    required this.onChanged,
    this.readonly = false,
    this.isEnabled = true,
    super.key,
  });

  final bool value;
  final void Function(bool) onChanged;

  final bool readonly;
  final bool isEnabled;

  @override
  Widget build(BuildContext context) {
    final colors = context.switcherColors;
    final canToggle = !readonly && isEnabled;

    return Semantics(
      toggled: value,
      enabled: canToggle,
      child: Opacity(
        opacity: canToggle ? 1 : 0.5,
        child: CommonGestureDetector(
          onTap: canToggle ? () => onChanged(!value) : null,
          child: AnimatedContainer(
            width: _trackWidth,
            height: _trackHeight,
            duration: _animationDuration,
            padding: const EdgeInsets.all(_thumbInset),
            decoration: BoxDecoration(
              color: value ? colors.activeTrack : colors.track,
              borderRadius: BorderRadius.circular(_trackHeight / 2),
            ),
            child: AnimatedAlign(
              curve: Curves.easeInOut,
              duration: _animationDuration,
              alignment: value ? Alignment.centerRight : Alignment.centerLeft,
              child: AnimatedContainer(
                width: _thumbSize,
                height: _thumbSize,
                duration: _animationDuration,
                decoration: BoxDecoration(
                  color: value ? colors.activeThumb : colors.thumb,
                  shape: BoxShape.circle,
                  boxShadow: [
                    BoxShadow(
                      color: colors.thumbShadow,
                      blurRadius: 3,
                      offset: const Offset(0, 1),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
