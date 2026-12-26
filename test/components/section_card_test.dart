import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:uikit/uikit.dart';

void main() {
  Widget app(Widget child) => MaterialApp(theme: UikitTheme.light(), home: Scaffold(body: Center(child: child)));

  testWidgets('SectionCard shows the subtitle and count when given', (tester) async {
    await tester.pumpWidget(app(const SectionCard(title: 'Documents', subtitle: 'To check', count: 3, child: Text('x'))));

    expect(find.text('Documents'), findsOneWidget);
    expect(find.text('To check'), findsOneWidget);
    expect(find.widgetWithText(BadgeWidget, '3'), findsOneWidget);
  });

  testWidgets('SectionCard has no badge or subtitle by default', (tester) async {
    await tester.pumpWidget(app(const SectionCard(title: 'Documents', child: Text('x'))));

    expect(find.byType(BadgeWidget), findsNothing);
    expect(find.byType(Text), findsNWidgets(2));
  });

  testWidgets('SkeletonBar is as wide as it may be without a width', (tester) async {
    await tester.pumpWidget(app(const SizedBox(width: 200, child: SkeletonBar(height: 16))));
    expect(tester.getSize(find.byType(SkeletonBar)), const Size(200, 16));

    await tester.pumpWidget(app(const SkeletonBar(height: 16, width: 80)));
    expect(tester.getSize(find.byType(SkeletonBar)), const Size(80, 16));
  });

  testWidgets('DashedLine fills its box along the axis', (tester) async {
    Widget box(Axis axis) =>
        app(SizedBox(width: 100, height: 60, child: Center(child: DashedLine(color: const Color(0xFF000000), axis: axis))));

    await tester.pumpWidget(box(Axis.horizontal));
    expect(tester.getSize(find.byType(DashedLine)).width, 100);

    await tester.pumpWidget(box(Axis.vertical));
    expect(tester.getSize(find.byType(DashedLine)).height, 60);
  });
}
