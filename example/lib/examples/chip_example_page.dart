// Flutter imports:
import 'package:flutter/material.dart';

// Package imports:
import 'package:uikit/uikit.dart';

class ChipExamplePage extends StatefulWidget {
  const ChipExamplePage({super.key});

  @override
  State<ChipExamplePage> createState() => _ChipExamplePageState();
}

class _ChipExamplePageState extends State<ChipExamplePage> {
  static const _subjects = [
    'Computer Science',
    'Mathematics',
    'Physics',
    'Biology',
    'Economics',
    'Design',
  ];

  final _selected = <String>{'Computer Science'};

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Chip Example'),
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          _buildSectionTitle('Light'),
          _buildPreview(UikitTheme.light()),
          const SizedBox(height: 24),
          _buildSectionTitle('Dark'),
          _buildPreview(UikitTheme.dark()),
          const SizedBox(height: 24),
          _buildSectionTitle('Horizontal list'),
          SizedBox(
            height: 36,
            child: ListView.separated(
              scrollDirection: Axis.horizontal,
              itemCount: _subjects.length,
              separatorBuilder: (_, _) => const SizedBox(width: 8),
              itemBuilder: (context, index) => _chip(_subjects[index]),
            ),
          ),
        ],
      ),
    );
  }

  Widget _chip(String label) => ChipWidget(
        label: label,
        isSelected: _selected.contains(label),
        onTap: () => setState(() {
          if (!_selected.remove(label)) _selected.add(label);
        }),
      );

  Widget _buildPreview(ThemeData theme) {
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
          child: Wrap(
            spacing: 8,
            runSpacing: 8,
            children: [for (final subject in _subjects) _chip(subject)],
          ),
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
}
