// Flutter imports:
import 'package:flutter/material.dart';

// Package imports:
import 'package:uikit/uikit.dart';

class BadgeExamplePage extends StatefulWidget {
  const BadgeExamplePage({super.key});

  @override
  State<BadgeExamplePage> createState() => _BadgeExamplePageState();
}

class _BadgeExamplePageState extends State<BadgeExamplePage> {
  String _label = 'Goal';
  BadgeWidgetType _type = BadgeWidgetType.goal;
  bool _showIcon = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Badge Example'),
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          _buildSectionTitle('Badge Preview'),
          _buildPreview(
            theme: Theme.of(context),
            children: [
              BadgeWidget(
                label: _label,
                type: _type,
                icon: _showIcon ? AppIcon(UikitAssets.icons.check) : null,
              ),
            ],
          ),
          const SizedBox(height: 24),
          _buildSectionTitle('Light'),
          _buildPreview(theme: UikitTheme.light(), children: _allTypes()),
          const SizedBox(height: 12),
          _buildPreview(
            theme: UikitTheme.light(),
            children: _allTypes(withIcon: true),
          ),
          const SizedBox(height: 24),
          _buildSectionTitle('Dark'),
          _buildPreview(theme: UikitTheme.dark(), children: _allTypes()),
          const SizedBox(height: 12),
          _buildPreview(
            theme: UikitTheme.dark(),
            children: _allTypes(withIcon: true),
          ),
          const SizedBox(height: 24),
          _buildSectionTitle('Badge Controls'),
          _buildControls(),
        ],
      ),
    );
  }

  List<Widget> _allTypes({bool withIcon = false}) => [
        for (final type in BadgeWidgetType.values)
          BadgeWidget(
            label: _labelOf(type),
            type: type,
            icon: withIcon ? AppIcon(UikitAssets.icons.check) : null,
          ),
      ];

  String _labelOf(BadgeWidgetType type) =>
      type.name[0].toUpperCase() + type.name.substring(1);

  Widget _buildPreview({
    required ThemeData theme,
    required List<Widget> children,
  }) {
    return Theme(
      data: theme,
      child: Builder(
        builder: (context) => Container(
          width: double.infinity,
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            color: context.surfaceColors.primary,
            borderRadius: BorderRadius.circular(8),
          ),
          child: Wrap(spacing: 12, runSpacing: 12, children: children),
        ),
      ),
    );
  }

  Widget _buildSectionTitle(String title) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 16),
      child: Text(
        title,
        style: Theme.of(context)
            .textTheme
            .headlineSmall
            ?.copyWith(fontWeight: FontWeight.bold),
      ),
    );
  }

  Widget _buildControls() {
    return Column(
      children: [
        Row(
          children: [
            const SizedBox(width: 120, child: Text('Type')),
            Expanded(
              child: DropdownButtonFormField<BadgeWidgetType>(
                initialValue: _type,
                items: [
                  for (final type in BadgeWidgetType.values)
                    DropdownMenuItem(value: type, child: Text(_labelOf(type))),
                ],
                onChanged: (value) => setState(() => _type = value!),
                decoration: const InputDecoration(
                  border: OutlineInputBorder(),
                  isDense: true,
                ),
              ),
            ),
          ],
        ),
        const SizedBox(height: 16),
        Row(
          children: [
            const SizedBox(width: 120, child: Text('Label')),
            Expanded(
              child: TextFormField(
                initialValue: _label,
                onChanged: (value) => setState(() => _label = value),
                decoration: const InputDecoration(
                  border: OutlineInputBorder(),
                  isDense: true,
                ),
              ),
            ),
          ],
        ),
        SwitchListTile(
          contentPadding: EdgeInsets.zero,
          title: const Text('Show icon'),
          value: _showIcon,
          onChanged: (value) => setState(() => _showIcon = value),
        ),
      ],
    );
  }
}
