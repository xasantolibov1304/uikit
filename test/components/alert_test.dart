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

Future<void> _openDialog(
  WidgetTester tester, {
  ThemeData? theme,
  String? cancelButtonText,
  Axis axis = Axis.vertical,
  ButtonType actionButtonType = ButtonType.primary,
  bool barrierDismissible = true,
  VoidCallback? onAction,
}) async {
  await tester.pumpWidget(
    _app(
      theme ?? UikitTheme.light(),
      Builder(
        builder: (context) => TextButton(
          onPressed: () => CustomDialog.showAlertDialog<void>(
            context,
            title: 'Update',
            description: 'A new version is required',
            actionButtonText: 'Action',
            actionButtonType: actionButtonType,
            cancelButtonText: cancelButtonText,
            axis: axis,
            barrierDismissible: barrierDismissible,
            onAction: onAction ?? () {},
            onCancel: () {},
          ),
          child: const Text('open'),
        ),
      ),
    ),
  );
  await tester.tap(find.text('open'));
  await tester.pumpAndSettle();
}

BoxDecoration _decorationOf(WidgetTester tester, Finder ancestor) => tester
    .widget<Container>(
      find.descendant(of: ancestor, matching: find.byType(Container)).first,
    )
    .decoration! as BoxDecoration;

void main() {
  group('AlertCard', () {
    testWidgets('gives the icon its type color and reports taps',
        (tester) async {
      var taps = 0;
      late IconThemeData iconTheme;
      await tester.pumpWidget(
        _app(
          UikitTheme.light(),
          AlertCard(
            type: AlertCardType.warning,
            title: 'No internet',
            icon: Builder(
              builder: (context) {
                iconTheme = IconTheme.of(context);
                return const SizedBox();
              },
            ),
            buttonText: 'Retry',
            onButtonTap: () => taps++,
          ),
        ),
      );

      expect(iconTheme.size, 22);
      expect(iconTheme.color, lightAlertColors.warningIcon);

      await tester.tap(find.text('Retry'));
      expect(taps, 1);
    });

    testWidgets('has no button without buttonText', (tester) async {
      await tester.pumpWidget(
        _app(UikitTheme.light(), const AlertCard(title: 'Hello')),
      );

      expect(find.byType(Button), findsNothing);
    });

    testWidgets('dark theme uses dark alert colors', (tester) async {
      await tester.pumpWidget(
        _app(UikitTheme.dark(), const AlertCard(title: 'Hello')),
      );

      expect(
        _decorationOf(tester, find.byType(AlertCard)).color,
        darkAlertColors.surface,
      );
    });
  });

  group('alert dialog', () {
    testWidgets('has a full-width action of the given type', (tester) async {
      var taps = 0;
      await _openDialog(
        tester,
        actionButtonType: ButtonType.negative,
        onAction: () => taps++,
      );

      final button = find.byType(Button);
      expect(tester.widget<Button>(button).type, ButtonType.negative);
      expect(
        tester.getSize(button).width,
        tester.getSize(find.text('Update')).width,
      );

      await tester.tap(find.text('Action'));
      expect(taps, 1);
    });

    testWidgets('stacks the action above cancel by default', (tester) async {
      await _openDialog(tester, cancelButtonText: 'Cancel');

      expect(
        tester.getCenter(find.text('Action')).dy,
        lessThan(tester.getCenter(find.text('Cancel')).dy),
      );
    });

    testWidgets('horizontal axis puts cancel before the action',
        (tester) async {
      await _openDialog(
        tester,
        cancelButtonText: 'Cancel',
        axis: Axis.horizontal,
      );

      final action = tester.getCenter(find.text('Action'));
      final cancel = tester.getCenter(find.text('Cancel'));
      expect(cancel.dy, action.dy);
      expect(cancel.dx, lessThan(action.dx));
    });

    testWidgets('barrierDismissible: false keeps the dialog open',
        (tester) async {
      await _openDialog(tester, barrierDismissible: false);

      await tester.tapAt(const Offset(5, 5));
      await tester.pumpAndSettle();

      expect(find.text('Update'), findsOneWidget);
    });
  });
}
