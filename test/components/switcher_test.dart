// Flutter imports:
import 'package:flutter/material.dart';

// Package imports:
import 'package:flutter_test/flutter_test.dart';

// Project imports:
import 'package:uikit/uikit.dart';

Widget _app(ThemeData theme, Widget child) => MaterialApp(
      theme: theme,
      home: Scaffold(body: Center(child: child)),
    );

List<BoxDecoration> _decorations(WidgetTester tester) => tester
    .widgetList<AnimatedContainer>(find.byType(AnimatedContainer))
    .map((c) => c.decoration! as BoxDecoration)
    .toList();

void main() {
  testWidgets('switcher is 44x28 and uses the on colors', (tester) async {
    await tester.pumpWidget(
      _app(UikitTheme.light(), Switcher(value: true, onChanged: (_) {})),
    );

    expect(tester.getSize(find.byType(AnimatedContainer).first),
        const Size(44, 28));
    final [track, thumb] = _decorations(tester);
    expect(track.color, lightSwitcherColors.activeTrack);
    expect(thumb.color, lightSwitcherColors.activeThumb);
  });

  testWidgets('dark off switcher uses the dark thumb', (tester) async {
    await tester.pumpWidget(
      _app(UikitTheme.dark(), Switcher(value: false, onChanged: (_) {})),
    );

    final [track, thumb] = _decorations(tester);
    expect(track.color, darkSwitcherColors.track);
    expect(thumb.color, darkSwitcherColors.thumb);
  });

  testWidgets('tap flips the value; disabled ignores taps', (tester) async {
    bool? changed;
    await tester.pumpWidget(
      _app(
        UikitTheme.light(),
        Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Switcher(value: false, onChanged: (v) => changed = v),
            Switcher(
              key: const Key('disabled'),
              value: false,
              isEnabled: false,
              onChanged: (_) => fail('disabled switcher changed'),
            ),
          ],
        ),
      ),
    );

    await tester.tap(find.byType(Switcher).first);
    expect(changed, isTrue);
    await tester.tap(find.byKey(const Key('disabled')));
  });
}
