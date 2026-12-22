// Dart imports:
import 'dart:async';

// Flutter imports:
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';

// Package imports:
import 'package:flutter_test/flutter_test.dart';

// Project imports:
import 'package:uikit/common/island_refresher/island_drop_painter.dart';
import 'package:uikit/uikit.dart';

const _black = Color(0xFF000000);
const _white = Color(0xFFFFFFFF);

IslandDropPainter _painter(WidgetTester tester) => tester
    .widgetList<CustomPaint>(find.byType(CustomPaint))
    .map((paint) => paint.painter)
    .whereType<IslandDropPainter>()
    .single;

void main() {
  Future<void> pumpRefresher(WidgetTester tester, ThemeData theme, Future<void> Function() onRefresh) async {
    tester.view.physicalSize = const Size(402 * 3, 874 * 3);
    tester.view.devicePixelRatio = 3;
    tester.view.viewPadding = const FakeViewPadding(top: 62 * 3, bottom: 34 * 3);
    addTearDown(tester.view.reset);
    await tester.pumpWidget(
      MaterialApp(
        theme: theme,
        home: Scaffold(
          body: CommonRefresher(
            onRefresh: onRefresh,
            child: ListView(children: const [SizedBox(height: 400, child: Text('item'))]),
          ),
        ),
      ),
    );
  }

  /// Pulls, checks the drop at each stage, and lets it go back.
  Future<void> run(WidgetTester tester, ThemeData theme, {required Color free, required double shadow}) async {
    debugDefaultTargetPlatformOverride = TargetPlatform.iOS;
    final completer = Completer<void>();
    await pumpRefresher(tester, theme, () => completer.future);

    final gesture = await tester.startGesture(const Offset(200, 300));
    for (var i = 0; i < 6; i++) {
      await gesture.moveBy(const Offset(0, 15));
      await tester.pump(const Duration(milliseconds: 16));
    }
    expect(_painter(tester).drop.isAttached, isTrue);
    expect(_painter(tester).color, _black, reason: 'tied to the island');

    for (var i = 0; i < 20; i++) {
      await gesture.moveBy(const Offset(0, 15));
      await tester.pump(const Duration(milliseconds: 16));
    }
    await gesture.up();
    for (var i = 0; i < 60; i++) {
      await tester.pump(const Duration(milliseconds: 16));
    }
    expect(_painter(tester).drop.isAttached, isFalse);
    expect(_painter(tester).color, free, reason: 'hanging free while refreshing');
    expect(_painter(tester).shadowOpacity, shadow);

    completer.complete();
    Color? last;
    for (var i = 0; i < 60; i++) {
      await tester.pump(const Duration(milliseconds: 16));
      final painters = tester
          .widgetList<CustomPaint>(find.byType(CustomPaint))
          .map((paint) => paint.painter)
          .whereType<IslandDropPainter>();
      if (painters.isNotEmpty) last = painters.single.color;
    }
    expect(last, _black, reason: 'melts into the island');
    await tester.pumpAndSettle();
    debugDefaultTargetPlatformOverride = null;
  }

  testWidgets('light: the free drop is white, black at the island', (tester) async {
    await run(tester, UikitTheme.light(), free: _white, shadow: 1);
  });

  testWidgets('dark: the drop stays black', (tester) async {
    await run(tester, UikitTheme.dark(), free: _black, shadow: 0);
  });
}
