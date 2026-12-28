// Flutter imports:
import 'package:flutter/material.dart';

// Project imports:
import 'package:uikit/theme/gradient_theme_data.dart';
import 'package:uikit/theme/radii/uikit_radii.dart';

/// A gray bar standing in for text or a block while content loads, with a
/// light running over it; as wide as it may be without a [width].
///
/// The light crosses the whole screen: every bar shows its own part of the
/// same sweep. It stands still when the system asks for less motion. The
/// colors are `context.appGradients.shimmer.primary`.
class SkeletonBar extends StatefulWidget {
  const SkeletonBar({required this.height, this.width, this.radius, super.key});

  final double height;
  final double? width;

  /// `context.radii.md` when `null`.
  final double? radius;

  @override
  State<SkeletonBar> createState() => _SkeletonBarState();
}

class _SkeletonBarState extends State<SkeletonBar> with SingleTickerProviderStateMixin {
  static const _duration = Duration(milliseconds: 1600);

  late final AnimationController _controller = AnimationController(vsync: this, duration: _duration);

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (MediaQuery.disableAnimationsOf(context)) {
      _controller.stop();
    } else if (!_controller.isAnimating) {
      // Started from the clock, so bars built at different times stay in step.
      final elapsed = DateTime.now().millisecondsSinceEpoch % _duration.inMilliseconds;
      _controller
        ..value = elapsed / _duration.inMilliseconds
        ..repeat();
    }
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  Shader _createShader(LinearGradient gradient, Rect bounds, double screenWidth) {
    final box = context.findRenderObject();
    final left = box is RenderBox ? box.localToGlobal(Offset.zero).dx : 0.0;
    // From just before the screen to just after it.
    final sweep = screenWidth * (_controller.value * 2 - 1);
    return gradient.createShader(Rect.fromLTWH(sweep - left, 0, screenWidth, bounds.height));
  }

  @override
  Widget build(BuildContext context) {
    final gradient = context.appGradients.shimmer.primary;
    final bar = Container(
      width: widget.width,
      height: widget.height,
      decoration: BoxDecoration(
        color: gradient.colors.first,
        borderRadius: BorderRadius.circular(widget.radius ?? context.radii.md),
      ),
    );
    if (MediaQuery.disableAnimationsOf(context)) return bar;

    final screenWidth = MediaQuery.sizeOf(context).width;
    return AnimatedBuilder(
      animation: _controller,
      builder: (context, child) => ShaderMask(
        blendMode: BlendMode.srcIn,
        shaderCallback: (bounds) => _createShader(gradient, bounds, screenWidth),
        child: child,
      ),
      child: bar,
    );
  }
}
