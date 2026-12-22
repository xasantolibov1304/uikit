// Flutter imports:
import 'package:flutter/material.dart';

// Package imports:
import 'package:custom_refresh_indicator/custom_refresh_indicator.dart';

// Project imports:
import 'package:uikit/common/island_refresher/island_drop.dart';
import 'package:uikit/common/island_refresher/island_drop_painter.dart';
import 'package:uikit/common/island_refresher/island_refresher.dart';
import 'package:uikit/theme/color_theme_data.dart';
import 'package:uikit/utils/dynamic_island.dart';

/// The drop [IslandRefresher] draws over the whole screen, hanging from the
/// Dynamic Island ([IslandDrop]), with the indicator inside it.
///
/// The drop follows the [indicator] while pulling and stays put while the
/// refresh runs. [absorb] `0 → 1` then plays the pull backwards: the drop
/// rises, its neck grows back, and it melts into the island.
///
/// In dark mode the drop is the island's black all along. In light mode it is
/// black only while tied to the island: [tint] `0 → 1` turns the free drop
/// white.
class IslandRefreshOverlay extends StatelessWidget {
  const IslandRefreshOverlay({
    required this.snap,
    required this.tint,
    required this.absorb,
    required this.island,
    required this.indicator,
    required this.indicatorBuilder,
    super.key,
  });

  final Animation<double> snap;
  final Animation<double> tint;
  final Animation<double> absorb;
  final Rect island;
  final IndicatorController indicator;
  final IslandIndicatorBuilder indicatorBuilder;

  /// A drop smaller than this has no room for the indicator.
  static const double _minContentRadius = 8;

  /// Going back to the island, the drop is black again by this pull.
  static const double _blackBelow = 0.7;

  @override
  Widget build(BuildContext context) {
    final isLight = Theme.of(context).brightness == Brightness.light;
    final freeColor = isLight ? context.surfaceColors.elevated : DynamicIsland.color;

    // Pure decoration, so it adds nothing to the semantics tree: semantics
    // nodes built on the root overlay break the tree once a route has been
    // pushed and popped over the refresher ('!child.attached' / 'node.built'
    // assertions on the next scroll).
    return ExcludeSemantics(
      child: IgnorePointer(
        child: _drop(freeColor),
      ),
    );
  }

  /// [freeColor] is the drop's color once it hangs free of the island.
  Widget _drop(Color freeColor) {
    return AnimatedBuilder(
      animation: Listenable.merge([snap, tint, absorb, indicator]),
      builder: (context, _) {
        final pull = indicator.value * (1 - absorb.value);
        final drop = IslandDrop.of(island: island, pull: pull, snap: snap.value);
        final freed = tint.value * ((pull - _blackBelow) / (1 - _blackBelow)).clamp(0.0, 1.0);
        final bounds = drop.bounds;
        final spinning = indicator.isSettling || indicator.isLoading;

        return Stack(
          children: [
            Positioned.fill(
              child: CustomPaint(
                painter: IslandDropPainter(
                  drop: drop,
                  color: Color.lerp(DynamicIsland.color, freeColor, freed)!,
                  // Black on black needs no shadow; white on a light page does.
                  shadowOpacity: freeColor == DynamicIsland.color ? 0 : freed,
                ),
              ),
            ),
            if (drop.radius >= _minContentRadius)
              Positioned.fromRect(
                rect: bounds,
                child: Opacity(
                  opacity: (1 - absorb.value).clamp(0.0, 1.0),
                  child: indicatorBuilder(context, spinning ? null : drop.progress, bounds.shortestSide),
                ),
              ),
          ],
        );
      },
    );
  }
}
