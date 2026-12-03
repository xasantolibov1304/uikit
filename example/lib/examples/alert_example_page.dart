// Flutter imports:
import 'package:flutter/material.dart';

// Package imports:
import 'package:uikit/uikit.dart';

class AlertExamplePage extends StatelessWidget {
  const AlertExamplePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Alert Example'),
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          _buildSectionTitle(context, 'Light'),
          _buildPreview(UikitTheme.light()),
          const SizedBox(height: 24),
          _buildSectionTitle(context, 'Dark'),
          _buildPreview(UikitTheme.dark()),
        ],
      ),
    );
  }

  Widget _buildPreview(ThemeData theme) {
    return Theme(
      data: theme,
      child: Builder(
        builder: (context) => Container(
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            color: Palette.brand,
            borderRadius: BorderRadius.circular(8),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            spacing: 16,
            children: [
              AlertCard(
                type: AlertCardType.warning,
                icon: AppIcon(UikitAssets.icons.wifiOff),
                title: 'Internet yoʻq',
                description: 'Ilova ochilishi uchun internet kerak. '
                    'Wi-Fi yoki mobil internetni yoqing.',
                buttonText: 'Qayta urinish',
                buttonIcon: AppIcon(UikitAssets.icons.refreshCw),
                onButtonTap: () {},
              ),
              AlertCard(
                type: AlertCardType.success,
                icon: AppIcon(UikitAssets.icons.circleCheck),
                title: 'Internet tiklandi',
              ),
              Button(
                text: 'Dialog',
                type: ButtonType.secondary,
                onTap: () => _showDialog(context),
              ),
              Button(
                text: 'Dialog, ikki tugma',
                type: ButtonType.secondary,
                onTap: () => _showDialog(context, cancelButtonText: 'Keyinroq'),
              ),
            ],
          ),
        ),
      ),
    );
  }

  void _showDialog(BuildContext context, {String? cancelButtonText}) {
    final navigator = Navigator.of(context, rootNavigator: true);
    CustomDialog.showAlertDialog<void>(
      context,
      title: 'Yangi versiya kerak',
      description: 'Ilovani ishlatishda davom etish uchun 4Prep ni yangilang. '
          'Eski versiya endi qoʻllab-quvvatlanmaydi.',
      actionButtonText: 'Yangilash',
      onAction: navigator.pop,
      cancelButtonText: cancelButtonText,
      onCancel: navigator.pop,
    );
  }

  Widget _buildSectionTitle(BuildContext context, String title) {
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
