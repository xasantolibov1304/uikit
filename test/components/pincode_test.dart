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
}
