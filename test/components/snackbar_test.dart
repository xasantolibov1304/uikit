import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:uikit/uikit.dart';

void main() {
  late BuildContext context;

  Widget app() => MaterialApp(
        theme: UikitTheme.light(),
        home: Scaffold(
          body: Builder(builder: (c) {
            context = c;
            return const SizedBox();
          }),
        ),
      );

  double opacity(WidgetTester tester, String title) => tester
      .widget<FadeTransition>(find.ancestor(of: find.text(title), matching: find.byType(FadeTransition)).first)
      .opacity
      .value;

  testWidgets('has only the type icon, no close button', (tester) async {
    await tester.pumpWidget(app());
    showTopSnack(context, Snack.success('Saved', 'Message'));
    await tester.pumpAndSettle();

    expect(find.descendant(of: find.byType(SnackBar), matching: find.byType(SvgPicture)), findsOneWidget);
  });

  testWidgets('is one line high without a message', (tester) async {
    await tester.pumpWidget(app());
    double height() => tester.getSize(find.byType(SnackBar)).height;

    showTopSnack(context, Snack.success('Saved'));
    await tester.pumpAndSettle();
    final line = tester.getSize(find.text('Saved')).height;
    expect(height(), (line > 24 ? line : 24) + 24);
    final thin = height();

    showTopSnack(context, Snack.success('Saved', 'Message'));
    await tester.pumpAndSettle();
    expect(height(), greaterThan(thin));
  });

  testWidgets('the success icon is white', (tester) async {
    await tester.pumpWidget(app());
    showTopSnack(context, Snack.success('Saved'));
    await tester.pumpAndSettle();

    final icon = tester.widget<SvgPicture>(find.descendant(of: find.byType(SnackBar), matching: find.byType(SvgPicture)));
    expect(icon.colorFilter, const ColorFilter.mode(Color(0xFFFFFFFF), BlendMode.srcIn));
  });

  testWidgets('fades in and out', (tester) async {
    await tester.pumpWidget(app());
    showTopSnack(context, Snack.info('Hello'));
    await tester.pump();
    expect(opacity(tester, 'Hello'), 0);
    await tester.pump(const Duration(milliseconds: 100));
    expect(opacity(tester, 'Hello'), inExclusiveRange(0, 1));
    await tester.pumpAndSettle();
    expect(opacity(tester, 'Hello'), 1);

    await tester.pump(const Duration(seconds: 4));
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 150));
    expect(opacity(tester, 'Hello'), inExclusiveRange(0, 1));
    await tester.pumpAndSettle();
    expect(find.text('Hello'), findsNothing);
  });

  testWidgets('a new one replaces the current one and the queue', (tester) async {
    await tester.pumpWidget(app());
    // An app's own snackbars, one shown and one waiting.
    ScaffoldMessenger.of(context)
      ..showSnackBar(const SnackBar(content: Text('own 1')))
      ..showSnackBar(const SnackBar(content: Text('own 2')));
    await tester.pumpAndSettle();

    // In one frame, mid-animation and when fully shown.
    for (final pause in [0, 100, 1000]) {
      for (var i = 0; i < 10; i++) {
        showTopSnack(context, Snack.error('$pause-$i'));
        if (pause > 0) {
          await tester.pump();
          await tester.pump(Duration(milliseconds: pause));
          expect(find.byType(SnackBar), findsOneWidget);
          expect(find.text('$pause-$i'), findsOneWidget);
        }
      }
    }
    await tester.pumpAndSettle();
    expect(find.text('1000-9'), findsOneWidget);

    // Nothing is left waiting after the last one.
    await tester.pump(const Duration(seconds: 4));
    await tester.pumpAndSettle();
    expect(find.byType(SnackBar), findsNothing);
  });
}
