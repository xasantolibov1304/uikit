// Flutter imports:
import 'package:flutter/material.dart';

// Project imports:
import 'package:uikit/theme/app_typography_theme_data.dart';
import 'package:uikit/theme/color_theme_data.dart';

const _segmentHeight = 36.0;
const _segmentRadius = 8.0;

// The container's padding and the gap between segments are both 4px. Each
// indicator is inset 2px on the sides, so the outer edges add 2px to 2px.
const _inset = 4.0;

/// Container corner: the segment radius plus its inset, so the corners
/// stay concentric.
const _containerRadius = _segmentRadius + _inset;

/// Segmented control from the 4Prep design system ("Segment").
///
/// Put 2–4 labels in it; every segment takes an equal share of the width.
/// Colors come from [SegmentColors].
class CommonTabBar extends StatelessWidget {
  const CommonTabBar({
    required this.tabLabels,
    required this.tabController,
    this.margin = EdgeInsets.zero,
    this.onTap,
    super.key,
  });

  final List<String> tabLabels;
  final TabController tabController;
  final EdgeInsets margin;
  final Function(int)? onTap;

  @override
  Widget build(BuildContext context) {
    final colors = context.segmentColors;
    final labelStyle = context.baseTextStyle.base3;

    return Container(
      margin: margin,
      padding: const EdgeInsets.symmetric(
        vertical: _inset,
        horizontal: _inset / 2,
      ),
      decoration: BoxDecoration(
        color: colors.track,
        borderRadius: BorderRadius.circular(_containerRadius),
      ),
      child: TabBar(
        onTap: onTap,
        padding: EdgeInsets.zero,
        controller: tabController,
        labelPadding: EdgeInsets.zero,
        splashFactory: NoSplash.splashFactory,
        indicatorSize: TabBarIndicatorSize.tab,
        indicatorPadding: const EdgeInsets.symmetric(horizontal: _inset / 2),
        dividerColor: Colors.transparent,
        overlayColor: WidgetStateProperty.all(Colors.transparent),
        labelColor: colors.selectedText,
        unselectedLabelColor: colors.text,
        labelStyle: labelStyle.copyWith(
          fontWeight: FontWeight.w600,
          height: 18 / 14,
        ),
        unselectedLabelStyle: labelStyle.copyWith(
          fontWeight: FontWeight.w500,
          height: 20 / 14,
        ),
        indicator: BoxDecoration(
          color: colors.selected,
          borderRadius: BorderRadius.circular(_segmentRadius),
          boxShadow: [
            BoxShadow(
              color: colors.selectedShadow,
              blurRadius: 3,
              offset: const Offset(0, 1),
            ),
          ],
        ),
        tabs: [
          for (final label in tabLabels)
            // TabBar adds indicatorWeight (2px) below the tab.
            Tab(text: label, height: _segmentHeight - 2),
        ],
      ),
    );
  }
}
