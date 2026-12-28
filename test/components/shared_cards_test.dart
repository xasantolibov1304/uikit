import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:uikit/uikit.dart';

void main() {
  Widget app(Widget child, {UikitCardTheme? cards}) => MaterialApp(
        theme: UikitTheme.light(extensions: [?cards]),
        home: Scaffold(body: Center(child: child)),
      );

  Container surfaceOf(WidgetTester tester, Type card) =>
      tester.widget<Container>(find.descendant(of: find.byType(card), matching: find.byType(Container)).first);

  const looks = UikitCardTheme(radius: 16, shadow: CommonShadows.smallShadow, menuRadius: 18, menuHasBorder: true);

  testWidgets('cards have the default look without a UikitCardTheme', (tester) async {
    await tester.pumpWidget(app(const CardShell(child: Text('x'))));
    final radii = tester.element(find.byType(CardShell)).radii;
    final shell = surfaceOf(tester, CardShell).decoration! as BoxDecoration;
    expect(shell.borderRadius, BorderRadius.circular(radii.lg));
    expect(shell.boxShadow, isEmpty);

    await tester.pumpWidget(app(const MenuCard(children: [Text('x')])));
    final menu = surfaceOf(tester, MenuCard);
    expect((menu.decoration! as BoxDecoration).borderRadius, BorderRadius.circular(radii.xxl));
    expect(menu.foregroundDecoration, isNull);
  });

  testWidgets('UikitCardTheme shapes CardShell, SectionCard and MenuCard', (tester) async {
    for (final card in const [CardShell(child: Text('x')), SectionCard(title: 't', child: Text('x'))]) {
      await tester.pumpWidget(app(card, cards: looks));
      final decoration = surfaceOf(tester, CardShell).decoration! as BoxDecoration;
      expect(decoration.borderRadius, BorderRadius.circular(16));
      expect(decoration.boxShadow, CommonShadows.smallShadow);
    }

    await tester.pumpWidget(app(const MenuCard(children: [Text('x')]), cards: looks));
    final menu = surfaceOf(tester, MenuCard);
    expect((menu.decoration! as BoxDecoration).borderRadius, BorderRadius.circular(18));
    expect((menu.foregroundDecoration! as BoxDecoration).border, isNotNull);
  });

  testWidgets('CardShell keeps its look and size with an onTap', (tester) async {
    await tester.pumpWidget(app(const CardShell(child: Text('x')), cards: looks));
    final plain = surfaceOf(tester, CardShell).decoration;
    final size = tester.getSize(find.byType(CardShell));

    var taps = 0;
    await tester.pumpWidget(app(CardShell(onTap: () => taps++, child: const Text('x')), cards: looks));
    expect(surfaceOf(tester, CardShell).decoration, plain);
    expect(tester.getSize(find.byType(CardShell)), size);

    // The padding is a part of the card too.
    await tester.tapAt(tester.getTopLeft(find.byType(CardShell)) + Offset(size.width / 2, 6));
    expect(taps, 1);
  });

  testWidgets('CardShell keeps its child while it cannot be tapped', (tester) async {
    Widget card(VoidCallback? onTap) => app(CardShell(onTap: onTap, child: const TextField()));

    await tester.pumpWidget(card(() {}));
    final state = tester.state(find.byType(TextField));
    await tester.pumpWidget(card(null));
    expect(tester.state(find.byType(TextField)), same(state));
  });

  testWidgets('LabeledValue shows the placeholder for a missing value', (tester) async {
    for (final value in [null, '']) {
      await tester.pumpWidget(app(LabeledValue(label: 'Phone', value: value, placeholder: 'Not specified')));
      expect(find.text('Not specified'), findsOneWidget);
    }

    await tester.pumpWidget(app(const LabeledValue(label: 'Phone', value: '+998')));
    expect(find.text('+998'), findsOneWidget);
    expect(find.text('—'), findsNothing);
  });

  testWidgets('IconTile takes its size and colors', (tester) async {
    const color = Color(0xFF112233);
    await tester.pumpWidget(
      app(IconTile(icon: UikitAssets.icons.bell, color: color, background: const Color(0xFFEEEEEE), size: 36)),
    );

    expect(tester.getSize(find.byType(IconTile)), const Size(36, 36));
    expect(tester.widget<AppIcon>(find.byType(AppIcon)).color, color);
  });

  testWidgets('BottomActionBar stretches its buttons and stays above the home indicator', (tester) async {
    await tester.pumpWidget(
      MaterialApp(
        theme: UikitTheme.light(),
        home: MediaQuery(
          data: const MediaQueryData(size: Size(400, 800), padding: EdgeInsets.only(bottom: 34)),
          child: Align(
            alignment: Alignment.bottomCenter,
            child: BottomActionBar(children: [Button(text: 'Save', onTap: () {})]),
          ),
        ),
      ),
    );
    final bar = tester.getRect(find.byType(BottomActionBar));
    final button = tester.getRect(find.byType(Button));

    expect(button.width, bar.width - 40);
    expect(bar.bottom - button.bottom, 34);
  });

  testWidgets('SkeletonBar stands still when animations are off', (tester) async {
    Widget bar({required bool still}) => app(
          Builder(
            builder: (context) => MediaQuery(
              data: MediaQuery.of(context).copyWith(disableAnimations: still),
              child: const SkeletonBar(height: 16, width: 80, radius: 4),
            ),
          ),
        );

    await tester.pumpWidget(bar(still: false));
    expect(find.byType(ShaderMask), findsOneWidget);
    expect(tester.hasRunningAnimations, isTrue);

    await tester.pumpWidget(bar(still: true));
    // Lets MaterialApp finish fading between the two (equal) themes.
    await tester.pump(const Duration(seconds: 1));
    expect(find.byType(ShaderMask), findsNothing);
    expect(tester.hasRunningAnimations, isFalse);
  });

  testWidgets('FocusRemover hides the keyboard on a tap on empty space', (tester) async {
    var unfocused = 0;
    final focus = FocusNode();
    addTearDown(focus.dispose);
    await tester.pumpWidget(
      app(
        FocusRemover(
          onUnfocus: () => unfocused++,
          child: SizedBox(
            width: 200,
            height: 200,
            child: Align(alignment: Alignment.topCenter, child: TextField(focusNode: focus)),
          ),
        ),
      ),
    );
    focus.requestFocus();
    await tester.pump();
    expect(focus.hasFocus, isTrue);

    await tester.tapAt(tester.getBottomLeft(find.byType(FocusRemover)) + const Offset(20, -20));
    await tester.pump();
    expect(focus.hasFocus, isFalse);
    expect(unfocused, 1);
  });
}
