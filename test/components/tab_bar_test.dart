// Flutter imports:
import 'package:flutter/material.dart';

// Package imports:
import 'package:flutter_test/flutter_test.dart';

// Project imports:
import 'package:uikit/uikit.dart';

Widget _app(ThemeData theme, {ValueChanged<int>? onTap}) => MaterialApp(
      theme: theme,
      home: DefaultTabController(
        length: 3,
        child: Builder(
          builder: (context) => Scaffold(
            body: Center(
              child: SizedBox(
                width: 360,
                child: CommonTabBar(
                  tabLabels: const ['Fall 2027', 'Spring 2028', 'Fall 2028'],
                  tabController: DefaultTabController.of(context),
                  onTap: onTap,
                ),
              ),
            ),
          ),
        ),
      ),
    );

void main() {
  testWidgets('segmented control is 44px high on the segment track',
      (tester) async {
    await tester.pumpWidget(_app(UikitTheme.light()));

    expect(tester.getSize(find.byType(CommonTabBar)).height, 44);
    final container = tester.widget<Container>(
      find
          .descendant(
            of: find.byType(CommonTabBar),
            matching: find.byType(Container),
          )
          .first,
    );
    expect(
      (container.decoration! as BoxDecoration).color,
      lightSegmentColors.track,
    );

    final tabBar = tester.widget<TabBar>(find.byType(TabBar));
    expect(tabBar.labelColor, lightSegmentColors.selectedText);
    expect(tabBar.unselectedLabelColor, lightSegmentColors.text);
    expect(
      (tabBar.indicator! as BoxDecoration).color,
      lightSegmentColors.selected,
    );
  });

  testWidgets('tapping a segment reports its index', (tester) async {
    int? tapped;
    await tester.pumpWidget(
      _app(UikitTheme.dark(), onTap: (i) => tapped = i),
    );

    await tester.tap(find.text('Fall 2028'));
    await tester.pumpAndSettle();
    expect(tapped, 2);
    expect(
      (tester.widget<TabBar>(find.byType(TabBar)).indicator! as BoxDecoration)
          .color,
      darkSegmentColors.selected,
    );
  });
}
