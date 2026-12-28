// Flutter imports:
import 'package:flutter/material.dart';

/// Hides the keyboard on a tap anywhere on [child] that nothing else takes,
/// its empty space included.
class FocusRemover extends StatelessWidget {
  const FocusRemover({
    required this.child,
    this.onUnfocus,
    super.key,
  });

  final Widget child;

  /// Called after every such tap.
  final VoidCallback? onUnfocus;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      // By default only a tap on something drawn counts.
      behavior: HitTestBehavior.opaque,
      onTap: () {
        FocusManager.instance.primaryFocus?.unfocus();
        onUnfocus?.call();
      },
      child: child,
    );
  }
}
