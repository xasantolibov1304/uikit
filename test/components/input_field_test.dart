// Flutter imports:
import 'package:flutter/material.dart';

// Package imports:
import 'package:flutter_test/flutter_test.dart';

// Project imports:
import 'package:uikit/uikit.dart';

Widget _app(ThemeData theme, Widget child) => MaterialApp(
      theme: theme,
      home: Scaffold(
        body: Padding(padding: const EdgeInsets.all(16), child: child),
      ),
    );

BoxDecoration _fieldDecoration(WidgetTester tester) => tester
    .widget<Container>(
      find
          .descendant(
            of: find.byType(InputField),
            matching: find.byWidgetPredicate(
              (w) => w is Container && w.decoration is BoxDecoration,
            ),
          )
          .first,
    )
    .decoration! as BoxDecoration;

void main() {
  testWidgets('label sits above a 52px field with the rest colors',
      (tester) async {
    await tester.pumpWidget(
      _app(
        UikitTheme.light(),
        const InputField(label: 'Telefon yoki email', hintText: 'Kiriting'),
      ),
    );

    final labelBottom = tester.getBottomLeft(find.text('Telefon yoki email'));
    final field = find.byType(TextField);
    expect(labelBottom.dy, lessThan(tester.getTopLeft(field).dy));

    final decoration = _fieldDecoration(tester);
    expect(decoration.color, lightInputColors.fill);
    expect((decoration.border! as Border).top.color, lightInputColors.border);
    expect((decoration.border! as Border).top.width, 1);
    expect(decoration.boxShadow, isNull);
  });

  testWidgets('focus draws the accent border and the soft ring',
      (tester) async {
    await tester.pumpWidget(
      _app(UikitTheme.dark(), const InputField(label: 'Email')),
    );

    await tester.tap(find.byType(TextField));
    await tester.pump();

    final decoration = _fieldDecoration(tester);
    final border = (decoration.border! as Border).top;
    expect(border.color, darkInputColors.focusBorder);
    expect(border.width, 1.5);
    expect(decoration.boxShadow!.single.color, darkInputColors.focusRing);
    expect(decoration.boxShadow!.single.spreadRadius, 3);
  });

  testWidgets('validation error outlines the field in the error color',
      (tester) async {
    await tester.pumpWidget(
      _app(
        UikitTheme.light(),
        InputField(
          label: 'Email',
          initialValue: 'x',
          validator: (_) => 'Wrong email',
        ),
      ),
    );

    final border = (_fieldDecoration(tester).border! as Border).top;
    expect(border.color, lightTextColors.error);
    expect(find.text('Wrong email'), findsOneWidget);
  });
}
