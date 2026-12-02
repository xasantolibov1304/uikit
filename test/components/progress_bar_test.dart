// Flutter imports:
import 'package:flutter/material.dart';

// Package imports:
import 'package:flutter_test/flutter_test.dart';
import 'package:percent_indicator/percent_indicator.dart';

// Project imports:
import 'package:uikit/uikit.dart';

Widget _app(ThemeData theme, Widget child) => MaterialApp(
      theme: theme,
      home: Scaffold(body: Center(child: SizedBox(width: 300, child: child))),
    );

void main() {
  testWidgets('default bar is 6px with brand fill and track', (tester) async {
    await tester.pumpWidget(
      _app(
        UikitTheme.light(),
        const CommonLinearProgressIndicator(percent: 0.4),
      ),
    );
    await tester.pumpAndSettle();

    final bar = tester.widget<LinearPercentIndicator>(
      find.byType(LinearPercentIndicator),
    );
    expect(bar.lineHeight, 6);
    expect(bar.barRadius, const Radius.circular(3));
    expect(bar.progressColor, lightProgressColors.value);
    expect(bar.backgroundColor, lightProgressColors.track);
  });

  testWidgets('dark theme and status types', (tester) async {
    await tester.pumpWidget(
      _app(
        UikitTheme.dark(),
        const Column(
          children: [
            CommonLinearProgressIndicator(percent: 0.4),
            CommonLinearProgressIndicator(
              percent: 0.4,
              type: LinearProgressIndicatorType.error,
            ),
          ],
        ),
      ),
    );
    await tester.pumpAndSettle();

    final bars = tester
        .widgetList<LinearPercentIndicator>(find.byType(LinearPercentIndicator))
        .toList();
    expect(bars[0].progressColor, darkProgressColors.value);
    expect(bars[0].backgroundColor, darkProgressColors.track);
    expect(bars[1].progressColor, darkBorderColors.error);
  });
}
