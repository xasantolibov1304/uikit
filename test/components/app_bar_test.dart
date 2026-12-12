// Flutter imports:
import 'package:flutter/material.dart';

// Package imports:
import 'package:flutter_test/flutter_test.dart';
import 'package:liquid_glass_ios_widgets/liquid_glass_ios_widgets.dart';

// Project imports:
import 'package:uikit/uikit.dart';

/// Pushes a page with [appBar], so it can be popped.
Future<void> _pushPage(
  WidgetTester tester,
  AppBarInternal appBar, {
  ThemeData? theme,
}) async {
  final navigator = GlobalKey<NavigatorState>();
  await tester.pumpWidget(
    MaterialApp(
      navigatorKey: navigator,
      theme: theme ?? UikitTheme.light(),
      home: const Scaffold(body: Text('home')),
    ),
  );
  navigator.currentState!.push(
    MaterialPageRoute<void>(builder: (_) => Scaffold(appBar: appBar)),
  );
  await tester.pumpAndSettle();
}

final _backIcon = find.byType(AppIcon);
final _backButton = find.byType(LiquidGlassAdaptive);
final _backCircle =
    find.descendant(of: _backButton, matching: find.byType(DecoratedBox));

void main() {
  group('AppBarInternal', () {
    testWidgets('matches the Figma "App bar" geometry', (tester) async {
      await _pushPage(tester, const AppBarInternal(title: 'Title'));

      expect(tester.getSize(find.byType(AppBar)).height, 64);
      expect(
        tester.getRect(_backButton),
        const Rect.fromLTWH(20, 10, 44, 44),
      );
      expect(tester.getSize(_backIcon), const Size.square(20));
      expect(tester.getTopLeft(find.text('Title')).dx, 76);
    });

    for (final (theme, colors) in [
      (UikitTheme.light(), lightAppBarColors),
      (UikitTheme.dark(), darkAppBarColors),
    ]) {
      testWidgets('back button uses ${theme.brightness.name} colors',
          (tester) async {
        await _pushPage(tester, const AppBarInternal(), theme: theme);

        final decoration = tester
            .widget<DecoratedBox>(_backCircle)
            .decoration as BoxDecoration;
        expect(decoration.color, colors.button);
        expect(decoration.border, Border.all(color: colors.buttonBorder));
        expect(tester.widget<AppIcon>(_backIcon).color, colors.buttonIcon);
      });

      testWidgets('glass is tinted with the ${theme.brightness.name} fill',
          (tester) async {
        addTearDown(() => LiquidGlass.debugIsSupportLiquidGlassOverride = null);
        LiquidGlass.debugIsSupportLiquidGlassOverride = true;
        await _pushPage(tester, const AppBarInternal(), theme: theme);

        final glass = tester
            .widget<LiquidGlassContainer>(find.byType(LiquidGlassContainer));
        expect(glass.tint, colors.button.withValues(alpha: 0.7));
      });
    }

    testWidgets('back button pops the page', (tester) async {
      await _pushPage(tester, const AppBarInternal());

      await tester.tap(_backButton);
      await tester.pumpAndSettle();

      expect(find.text('home'), findsOneWidget);
    });

    testWidgets('back button is glass only where Liquid Glass is supported',
        (tester) async {
      addTearDown(() => LiquidGlass.debugIsSupportLiquidGlassOverride = null);

      LiquidGlass.debugIsSupportLiquidGlassOverride = false;
      await _pushPage(tester, const AppBarInternal());
      expect(find.byType(LiquidGlassContainer), findsNothing);

      LiquidGlass.debugIsSupportLiquidGlassOverride = true;
      await _pushPage(tester, const AppBarInternal());
      expect(
        tester.getRect(find.byType(LiquidGlassContainer)),
        const Rect.fromLTWH(20, 10, 44, 44),
      );

      // On the icon itself: it must let the touch through to the glass.
      await tester.tap(_backIcon, warnIfMissed: false);
      await tester.pumpAndSettle();
      expect(find.text('home'), findsOneWidget);
    });

    testWidgets('onPop replaces the default pop', (tester) async {
      var pops = 0;
      await _pushPage(tester, AppBarInternal(onPop: () => pops++));

      await tester.tap(_backButton);
      await tester.pumpAndSettle();

      expect(pops, 1);
      expect(_backIcon, findsOneWidget);
    });

    testWidgets('custom leading replaces the back button', (tester) async {
      await _pushPage(
        tester,
        AppBarInternal(
          leading: IconButton(icon: const Icon(Icons.menu), onPressed: () {}),
        ),
      );

      expect(_backIcon, findsNothing);
      expect(tester.getCenter(find.byIcon(Icons.menu)), const Offset(42, 32));
    });

    testWidgets('without a back button the title starts at the side padding',
        (tester) async {
      await _pushPage(
        tester,
        const AppBarInternal(title: 'Title', canPop: false),
      );

      expect(_backIcon, findsNothing);
      expect(tester.getTopLeft(find.text('Title')).dx, 20);
    });
  });
}
