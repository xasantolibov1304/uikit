// Flutter imports:
import 'package:flutter/material.dart';

// Project imports:
import 'package:uikit/components/buttons/button.dart';
import 'package:uikit/components/icon/app_icon.dart';
import 'package:uikit/states/empty_state/models/empty_state_model.dart';
import 'package:uikit/theme/app_typography_theme_data.dart';
import 'package:uikit/theme/color_theme_data.dart';

const _imageSize = 192.0;
const _iconSize = 34.0;
const _iconPadding = 23.0;
const _iconCircleSize = _iconSize + _iconPadding * 2;

class EmptyState extends StatelessWidget {
  const EmptyState({required this.viewModelBuilder, super.key});

  final EmptyStateModelBuilder viewModelBuilder;

  @override
  Widget build(BuildContext context) {
    final viewModel = viewModelBuilder.call(context);
    // The icon variant has smaller texts than the picture one.
    final isIconVariant =
        viewModel.imagePath == null && viewModel.icon != null;
    final isButtonVisible =
        viewModel.buttonText != null && viewModel.onButtonPressed != null;

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: Center(
        child: Column(
          children: [
            if (viewModel.imagePath != null) ...[
              Padding(
                padding: const EdgeInsets.all(4),
                child: Image.asset(
                  viewModel.imagePath!,
                  width: _imageSize,
                  height: _imageSize,
                  fit: BoxFit.contain,
                ),
              ),
              const SizedBox(height: 24),
            ] else if (viewModel.icon != null) ...[
              Container(
                width: _iconCircleSize,
                height: _iconCircleSize,
                alignment: Alignment.center,
                decoration: BoxDecoration(
                  color: context.badgeColors.goal,
                  shape: BoxShape.circle,
                ),
                child: AppIcon(
                  viewModel.icon!,
                  size: _iconSize,
                  color: context.badgeColors.goalText,
                ),
              ),
              const SizedBox(height: 16),
            ],
            Text(
              viewModel.title,
              textAlign: TextAlign.center,
              style: isIconVariant
                  ? context.titleTextStyle.title2
                  : context.displayTextStyle.display4,
            ),
            if (viewModel.description != null) ...[
              SizedBox(height: isIconVariant ? 8 : 12),
              Text(
                viewModel.description!,
                textAlign: TextAlign.center,
                style: (isIconVariant
                        ? context.baseTextStyle.base2
                        : context.baseTextStyle.base1)
                    .copyWith(color: context.textColors.secondary),
              ),
            ],
            if (viewModel.extraContent != null) ...[viewModel.extraContent!],
            if (isButtonVisible) ...[
              SizedBox(height: isIconVariant ? 16 : 24),
              Button(
                text: viewModel.buttonText!,
                iconStart: viewModel.buttonIcon,
                onTap: viewModel.onButtonPressed!,
              ),
            ],
          ],
        ),
      ),
    );
  }
}
