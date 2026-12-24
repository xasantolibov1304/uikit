import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:uikit/uikit.dart';

void main() {
  Widget app(Widget child) => MaterialApp(theme: UikitTheme.light(), home: Scaffold(body: Center(child: child)));

  BorderRadius? radiusOf(WidgetTester tester) {
    final box = tester.widget<Container>(
      find.descendant(of: find.byType(AvatarWidget), matching: find.byType(Container)).first,
    );
    return (box.decoration! as BoxDecoration).borderRadius as BorderRadius?;
  }

  testWidgets('AvatarWidget is a circle by default', (tester) async {
    await tester.pumpWidget(app(const AvatarWidget.initials(initials: 'D', size: 80)));
    final radii = tester.element(find.byType(AvatarWidget)).radii;

    expect(radiusOf(tester), BorderRadius.circular(radii.full));
    expect(tester.getSize(find.byType(AvatarWidget)), const Size(80, 80));
  });

  testWidgets('AvatarWidget with AvatarShape.rounded has radii.xl corners', (tester) async {
    await tester.pumpWidget(
      app(const AvatarWidget.initials(initials: 'D', size: 80, shape: AvatarShape.rounded)),
    );
    final radii = tester.element(find.byType(AvatarWidget)).radii;

    expect(radiusOf(tester), BorderRadius.circular(radii.xl));
  });
}
