// Flutter imports:
import 'package:flutter/material.dart';

// Package imports:
import 'package:uikit/uikit.dart';

class CardsExamplePage extends StatelessWidget {
  const CardsExamplePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Cards Example')),
      bottomNavigationBar: BottomActionBar(children: [Button(text: 'Save', onTap: () {})]),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          MenuCard(
            children: [
              MenuTile(
                icon: UikitAssets.icons.user,
                iconStyle: MenuTileIconStyle.tile,
                title: 'Profile',
                subtitle: 'Name, photo, contacts',
                onTap: () {},
              ),
              MenuTile(icon: UikitAssets.icons.sunMoon, title: 'Theme', value: 'Light', onTap: () {}),
              MenuTile(icon: UikitAssets.icons.logOut, title: 'Sign out', isDestructive: true, onTap: () {}),
            ],
          ),
          const SizedBox(height: 16),
          const SectionCard(
            title: 'Loading',
            subtitle: 'SkeletonBar stands in for the content',
            count: 2,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              spacing: 8,
              children: [SkeletonBar(height: 16, width: 160), SkeletonBar(height: 40)],
            ),
          ),
          const SizedBox(height: 16),
          SectionCard(title: 'Dashed line', child: DashedLine(color: context.borderColors.accent)),
          const SizedBox(height: 16),
          CardShell(
            child: Row(
              spacing: 12,
              children: [
                IconTile(
                  icon: UikitAssets.icons.phone,
                  color: context.badgeColors.goalText,
                  background: context.badgeColors.goal,
                ),
                const LabeledValue(label: 'Phone', value: '+998 90 123 45 67'),
                const LabeledValue(label: 'Email', value: null),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
