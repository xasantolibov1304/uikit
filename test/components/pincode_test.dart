import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:uikit/uikit.dart';

void main() {
  Widget app(Widget child) => MaterialApp(theme: UikitTheme.light(), home: Scaffold(body: child));

  Color dotColor(WidgetTester tester, int index) {
    final dots = tester
        .widgetList<Container>(find.byType(Container))
        .where((c) => c.decoration is BoxDecoration && (c.decoration! as BoxDecoration).shape == BoxShape.circle)
        .toList();
    return (dots[index].decoration! as BoxDecoration).color!;
  }

  testWidgets('Pincode fills a dot for every digit typed and empties it on delete', (tester) async {
    final changes = <String>[];
    await tester.pumpWidget(app(Pincode(onChanged: changes.add)));
    final context = tester.element(find.byType(Pincode));
    final empty = context.borderColors.primary;
    final filled = context.borderColors.accent;

    expect(dotColor(tester, 0), empty);

    await tester.tap(find.text('1'));
    await tester.pump();
    expect(dotColor(tester, 0), filled);
    expect(dotColor(tester, 1), empty);

    await tester.tap(find.text('2'));
    await tester.pump();
    expect(dotColor(tester, 1), filled);

    await tester.tap(find.byType(CommonInkWell).last);
    await tester.pump();
    expect(dotColor(tester, 1), empty);
    expect(changes, ['1', '12', '1']);
  });

  testWidgets('Pincode takes its colors from PincodeColors when given', (tester) async {
    await tester.pumpWidget(app(Pincode(colors: PincodeColors.onBrand)));

    expect(dotColor(tester, 0), PincodeColors.onBrand.dotEmpty);
    await tester.tap(find.text('7'));
    await tester.pump();
    expect(dotColor(tester, 0), PincodeColors.onBrand.dotFilled);
    expect(tester.widget<Text>(find.text('7')).style?.color, PincodeColors.onBrand.keyText);
  });

  testWidgets('Pincode shows the error until the next digit is typed', (tester) async {
    await tester.pumpWidget(app(const Pincode(errorMessage: 'Wrong PIN')));
    final context = tester.element(find.byType(Pincode));

    expect(find.text('Wrong PIN'), findsOneWidget);
    expect(dotColor(tester, 0), context.borderColors.error);

    await tester.tap(find.text('1'));
    await tester.pump();
    expect(find.text('Wrong PIN'), findsNothing);
    expect(dotColor(tester, 0), context.borderColors.accent);
    expect(dotColor(tester, 1), context.borderColors.primary);
  });
}
