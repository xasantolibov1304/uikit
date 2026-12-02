// Flutter imports:
import 'package:flutter/material.dart';

// Package imports:
import 'package:flutter_test/flutter_test.dart';

// Project imports:
import 'package:uikit/uikit.dart';

Widget _app(ThemeData theme, Widget child) => MaterialApp(
      theme: theme,
      home: Scaffold(body: Center(child: child)),
    );

BoxDecoration _decoration(WidgetTester tester) => tester
    .widget<Container>(
      find.descendant(
        of: find.byType(BadgeWidget),
        matching: find.byType(Container),
      ),
    )
    .decoration! as BoxDecoration;

void main() {
  testWidgets('badge is 24px high with the type colors', (tester) async {
    await tester.pumpWidget(
      _app(
        UikitTheme.light(),
        const BadgeWidget(label: 'Goal', type: BadgeWidgetType.goal),
      ),
    );

    expect(tester.getSize(find.byType(BadgeWidget)).height, 24);
    expect(_decoration(tester).color, lightBadgeColors.goal);
    expect(_decoration(tester).border, isNull);
    expect(
      tester.widget<Text>(find.text('Goal')).style!.color,
      lightBadgeColors.goalText,
    );
  });

  testWidgets('dark theme uses dark badge colors', (tester) async {
    await tester.pumpWidget(
      _app(
        UikitTheme.dark(),
        const BadgeWidget(label: 'Reach', type: BadgeWidgetType.reach),
      ),
    );

    expect(_decoration(tester).color, darkBadgeColors.reach);
    expect(darkBadgeColors.reach, isNot(lightBadgeColors.reach));
  });

  testWidgets('paid badge is an outline without fill', (tester) async {
    await tester.pumpWidget(
      _app(
        UikitTheme.light(),
        const BadgeWidget(label: 'Paid', type: BadgeWidgetType.paid),
      ),
    );

    final decoration = _decoration(tester);
    expect(decoration.color, isNull);
    expect(
      (decoration.border! as Border).top.color,
      lightBadgeColors.paidText,
    );
  });

  testWidgets('icon gets the text color and 14px size', (tester) async {
    late IconThemeData iconTheme;
    await tester.pumpWidget(
      _app(
        UikitTheme.light(),
        BadgeWidget(
          label: 'Done',
          type: BadgeWidgetType.done,
          icon: Builder(
            builder: (context) {
              iconTheme = IconTheme.of(context);
              return const SizedBox();
            },
          ),
        ),
      ),
    );

    expect(iconTheme.size, 14);
    expect(iconTheme.color, lightBadgeColors.doneText);
  });
}
