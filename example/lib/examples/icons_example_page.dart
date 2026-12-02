// Flutter imports:
import 'package:flutter/material.dart';

// Package imports:
import 'package:uikit/uikit.dart';

class IconsExamplePage extends StatefulWidget {
  const IconsExamplePage({super.key});

  @override
  State<IconsExamplePage> createState() => _IconsExamplePageState();
}

class _IconsExamplePageState extends State<IconsExamplePage> {
  static const _sizes = [16.0, 20.0, 24.0, 32.0];

  String _query = '';
  double _size = kAppIconSize;

  @override
  Widget build(BuildContext context) {
    final icons = UikitAssets.icons.values
        .where((icon) => _name(icon).contains(_query.toLowerCase()))
        .toList();

    return Scaffold(
      appBar: AppBar(
        title: Text('Icons (${UikitAssets.icons.values.length})'),
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
      ),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 16, 16, 8),
            child: TextField(
              decoration: const InputDecoration(
                hintText: 'Search',
                border: OutlineInputBorder(),
                isDense: true,
              ),
              onChanged: (value) => setState(() => _query = value),
            ),
          ),
          SegmentedButton<double>(
            segments: [
              for (final size in _sizes)
                ButtonSegment(value: size, label: Text('${size.toInt()}')),
            ],
            selected: {_size},
            onSelectionChanged: (value) => setState(() => _size = value.first),
          ),
          Expanded(
            child: GridView.builder(
              padding: const EdgeInsets.all(16),
              gridDelegate: const SliverGridDelegateWithMaxCrossAxisExtent(
                maxCrossAxisExtent: 96,
                mainAxisSpacing: 8,
                crossAxisSpacing: 8,
              ),
              itemCount: icons.length,
              itemBuilder: (context, index) {
                final icon = icons[index];
                return Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    AppIcon(icon, size: _size),
                    const SizedBox(height: 8),
                    Text(
                      _name(icon),
                      maxLines: 2,
                      textAlign: TextAlign.center,
                      overflow: TextOverflow.ellipsis,
                      style: const TextStyle(fontSize: 10),
                    ),
                  ],
                );
              },
            ),
          ),
        ],
      ),
    );
  }

  String _name(SvgGenImage icon) =>
      icon.path.split('/').last.replaceAll('.svg', '');
}
