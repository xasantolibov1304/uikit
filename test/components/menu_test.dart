import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:uikit/uikit.dart';

void main() {
  Widget app(Widget child) => MaterialApp(theme: UikitTheme.light(), home: Scaffold(body: Center(child: child)));

  // Without a trailing widget a tile draws its own icon, plus the chevron.
  final icons = find.byType(AppIcon);

  testWidgets('MenuTile shows a chevron only when it opens something', (tester) async {
    await tester.pumpWidget(app(MenuTile(icon: UikitAssets.icons.user, title: 'Profile')));
    expect(icons, findsOneWidget);

    var taps = 0;
    await tester.pumpWidget(app(MenuTile(icon: UikitAssets.icons.user, title: 'Profile', onTap: () => taps++)));
    expect(icons, findsNWidgets(2));
    await tester.tap(find.text('Profile'));
    expect(taps, 1);

    await tester.pumpWidget(
      app(MenuTile(icon: UikitAssets.icons.user, title: 'Profile', showChevron: false, onTap: () {})),
    );
    expect(icons, findsOneWidget);
  });

  testWidgets('MenuTile trailing takes the place of the chevron', (tester) async {
    await tester.pumpWidget(
      app(MenuTile(icon: UikitAssets.icons.user, title: 'Profile', trailing: const Text('on'), onTap: () {})),
    );

    expect(find.text('on'), findsOneWidget);
    expect(icons, findsOneWidget);
  });

  testWidgets('MenuTile isDestructive has the error color', (tester) async {
    await tester.pumpWidget(app(MenuTile(icon: UikitAssets.icons.logOut, title: 'Sign out', isDestructive: true)));
    final context = tester.element(find.byType(MenuTile));

    expect(tester.widget<Text>(find.text('Sign out')).style!.color, context.textColors.error);
    expect(tester.widget<AppIcon>(icons).color, context.iconColors.error);
  });

  testWidgets('MenuCard draws a line between rows only', (tester) async {
    await tester.pumpWidget(app(const MenuCard(children: [Text('a'), Text('b'), Text('c')])));
    expect(find.byType(Divider), findsNWidgets(2));

    await tester.pumpWidget(app(const MenuCard(children: [Text('a')])));
    expect(find.byType(Divider), findsNothing);
  });
}
