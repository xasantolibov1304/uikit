// Flutter imports:
import 'package:flutter/material.dart';

// Package imports:
import 'package:flutter_svg/flutter_svg.dart';
import 'package:flutter_test/flutter_test.dart';

// Project imports:
import 'package:uikit/uikit.dart';

Widget _app(ThemeData theme, Widget child) => MaterialApp(
      theme: theme,
      home: Scaffold(body: Center(child: child)),
    );

BoxDecoration _decoration(WidgetTester tester) => tester
    .widget<Container>(
      find
          .descendant(
            of: find.byType(ChipWidget),
            matching: find.byType(Container),
          )
          .first,
    )
    .decoration! as BoxDecoration;

void main() {
  testWidgets('unselected chip has no check and the base colors',
      (tester) async {
    await tester.pumpWidget(
      _app(UikitTheme.light(), const ChipWidget(label: 'Physics')),
    );

    expect(tester.getSize(find.byType(ChipWidget)).height, 36);
    expect(find.byType(SvgPicture), findsNothing);
    expect(_decoration(tester).color, lightChipColors.fill);
    expect(
      (_decoration(tester).border! as Border).top.color,
      lightChipColors.border,
    );
    expect(
      tester.widget<Text>(find.text('Physics')).style!.color,
      lightChipColors.text,
    );
  });

  testWidgets('selected chip shows the check and selected colors',
      (tester) async {
    await tester.pumpWidget(
      _app(
        UikitTheme.dark(),
        const ChipWidget(label: 'Physics', isSelected: true),
      ),
    );

    expect(find.byType(AppIcon), findsOneWidget);
    expect(_decoration(tester).color, darkChipColors.selectedFill);
    expect(
      tester.widget<Text>(find.text('Physics')).style!.color,
      darkChipColors.selectedText,
    );
  });

  testWidgets('selecting and unselecting is animated', (tester) async {
    Future<void> pump({required bool isSelected}) => tester.pumpWidget(
          _app(
            UikitTheme.dark(),
            ChipWidget(label: 'Physics', isSelected: isSelected),
          ),
        );
    double width() => tester.getSize(find.byType(ChipWidget)).width;

    await pump(isSelected: false);
    final unselectedWidth = width();

    await pump(isSelected: true);
    await tester.pump(const Duration(milliseconds: 100));
    final midWidth = width();
    final midColor = _decoration(tester).color;
    expect(midColor, isNot(darkChipColors.fill));
    expect(midColor, isNot(darkChipColors.selectedFill));

    await tester.pumpAndSettle();
    // 16px icon + 6px gap.
    expect(width(), moreOrLessEquals(unselectedWidth + 22));
    expect(midWidth, greaterThan(unselectedWidth));
    expect(midWidth, lessThan(width()));
    expect(_decoration(tester).color, darkChipColors.selectedFill);

    await pump(isSelected: false);
    await tester.pump(const Duration(milliseconds: 100));
    expect(find.byType(AppIcon), findsOneWidget);

    await tester.pumpAndSettle();
    expect(find.byType(AppIcon), findsNothing);
    expect(width(), unselectedWidth);
    expect(_decoration(tester).color, darkChipColors.fill);
  });

  testWidgets('reduced motion switches the state at once', (tester) async {
    // One instance: a new one would start MaterialApp's own theme animation.
    final theme = UikitTheme.light();
    Future<void> pump({required bool isSelected}) => tester.pumpWidget(
          _app(
            theme,
            MediaQuery(
              data: const MediaQueryData(disableAnimations: true),
              child: ChipWidget(label: 'Physics', isSelected: isSelected),
            ),
          ),
        );

    await pump(isSelected: false);
    await pump(isSelected: true);
    await tester.pump();

    expect(find.byType(AppIcon), findsOneWidget);
    expect(_decoration(tester).color, lightChipColors.selectedFill);
    expect(tester.hasRunningAnimations, isFalse);
  });

  testWidgets('tap calls onTap', (tester) async {
    var taps = 0;
    await tester.pumpWidget(
      _app(
        UikitTheme.light(),
        ChipWidget(label: 'Physics', onTap: () => taps++),
      ),
    );

    await tester.tap(find.byType(ChipWidget));
    expect(taps, 1);
  });

  testWidgets('works in a horizontal list (unbounded width)', (tester) async {
    await tester.pumpWidget(
      _app(
        UikitTheme.light(),
        SizedBox(
          height: 36,
          child: ListView(
            scrollDirection: Axis.horizontal,
            children: const [ChipWidget(label: 'Computer Science')],
          ),
        ),
      ),
    );

    expect(tester.takeException(), isNull);
  });
}
