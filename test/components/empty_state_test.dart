import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:uikit/uikit.dart';

void main() {
  Widget app(EmptyStateModel model) => MaterialApp(
        theme: UikitTheme.light(),
        home: Scaffold(body: EmptyState(viewModelBuilder: (_) => model)),
      );

  double? sizeOf(WidgetTester tester, String text) => tester.widget<Text>(find.text(text)).style!.fontSize;

  testWidgets('EmptyState with an icon has the smaller texts', (tester) async {
    await tester.pumpWidget(app(EmptyStateModel(icon: UikitAssets.icons.bell, title: 'Title', description: 'Why')));
    final context = tester.element(find.byType(EmptyState));

    expect(sizeOf(tester, 'Title'), context.titleTextStyle.title2.fontSize);
    expect(sizeOf(tester, 'Why'), context.baseTextStyle.base2.fontSize);
  });

  testWidgets('EmptyState without an icon keeps the large texts', (tester) async {
    await tester.pumpWidget(app(const EmptyStateModel(title: 'Title', description: 'Why')));
    final context = tester.element(find.byType(EmptyState));

    expect(sizeOf(tester, 'Title'), context.displayTextStyle.display4.fontSize);
    expect(sizeOf(tester, 'Why'), context.baseTextStyle.base1.fontSize);
  });

  testWidgets('EmptyState shows buttonIcon in the button', (tester) async {
    var taps = 0;
    await tester.pumpWidget(
      app(
        EmptyStateModel(
          title: 'Title',
          buttonText: 'Retry',
          buttonIcon: AppIcon(UikitAssets.icons.refreshCw),
          onButtonPressed: () => taps++,
        ),
      ),
    );

    expect(find.descendant(of: find.byType(Button), matching: find.byType(AppIcon)), findsOneWidget);
    await tester.tap(find.text('Retry'));
    expect(taps, 1);
  });
}
