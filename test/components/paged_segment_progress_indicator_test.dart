import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:uikit/uikit.dart';

void main() {
  Widget app(Widget child) => MaterialApp(
    theme: UikitTheme.light(),
    home: Scaffold(body: child),
  );

  PagedSegmentProgressIndicator steps({
    required int index,
    required VoidCallback onTap,
  }) => PagedSegmentProgressIndicator(
    currentPageIndex: index,
    onPageChanged: (_) {},
    autoplay: false,
    tapToNavigate: false,
    swipeable: false,
    type: SegmentProgressIndicatorType.accent,
    pages: [
      Center(
        child: ElevatedButton(onPressed: onTap, child: const Text('first')),
      ),
      const Center(child: Text('second')),
    ],
  );

  testWidgets(
    'a step flow lets its pages take taps and moves only on currentPageIndex',
    (tester) async {
      var taps = 0;
      await tester.pumpWidget(app(steps(index: 0, onTap: () => taps++)));
      await tester.pumpAndSettle();

      await tester.tap(find.text('first'));
      expect(taps, 1);

      await tester.drag(find.text('first'), const Offset(-400, 0));
      await tester.pumpAndSettle();
      expect(find.text('first'), findsOneWidget);
      expect(find.text('second'), findsNothing);

      await tester.pumpWidget(app(steps(index: 1, onTap: () => taps++)));
      await tester.pumpAndSettle();
      expect(find.text('second'), findsOneWidget);
    },
  );

  testWidgets('without autoplay the current segment fills in the type color', (
    tester,
  ) async {
    await tester.pumpWidget(app(steps(index: 0, onTap: () {})));
    await tester.pumpAndSettle();
    final accent = tester
        .element(find.byType(PagedSegmentProgressIndicator))
        .borderColors
        .accent;

    final fill = tester.widget<FractionallySizedBox>(
      find.byType(FractionallySizedBox),
    );
    expect(fill.widthFactor, 1);
    final bar = (fill.child! as Container).decoration! as BoxDecoration;
    expect(bar.color, accent);
  });

  testWidgets(
    'the cube transition turns both pages midway and the new segment fills over time',
    (tester) async {
      Widget cube(int index) => app(
        PagedSegmentProgressIndicator(
          currentPageIndex: index,
          onPageChanged: (_) {},
          autoplay: false,
          tapToNavigate: false,
          swipeable: false,
          transition: PagedSegmentTransition.cube,
          pages: const [
            Center(child: Text('first')),
            Center(child: Text('second')),
          ],
        ),
      );

      await tester.pumpWidget(cube(0));
      await tester.pumpAndSettle();
      expect(find.text('second'), findsNothing);

      await tester.pumpWidget(cube(1));
      await tester.pump(const Duration(milliseconds: 150));
      // Midway: the leaving and the coming face are both on screen.
      expect(find.text('first'), findsOneWidget);
      expect(find.text('second'), findsOneWidget);
      final fill = tester.widget<FractionallySizedBox>(
        find.byType(FractionallySizedBox),
      );
      expect(fill.widthFactor, inExclusiveRange(0, 1));

      await tester.pumpAndSettle();
      expect(find.text('first'), findsNothing);
      expect(find.text('second'), findsOneWidget);
      expect(
        tester
            .widget<FractionallySizedBox>(find.byType(FractionallySizedBox))
            .widthFactor,
        1,
      );
    },
  );
}
