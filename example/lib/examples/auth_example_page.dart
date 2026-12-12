// Flutter imports:
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

// Package imports:
import 'package:uikit/uikit.dart';

const _codeLength = 6;

/// "B03 · Kodni tasdiqlash" auth screen from the 4Prep Figma, with
/// [AppBarInternal] on top.
class AuthExamplePage extends StatefulWidget {
  const AuthExamplePage({super.key});

  @override
  State<AuthExamplePage> createState() => _AuthExamplePageState();
}

class _AuthExamplePageState extends State<AuthExamplePage> {
  // The 4Prep colors go through the theme, the way an app would set them.
  static final _theme = UikitTheme.light(
    textColors: lightTextColors.copyWith(
      primary: Palette.ink[100],
      secondary: const Color(0xFF4E5C58),
    ),
    surfaceColors: lightSurfaceColors.copyWith(
      secondary: const Color(0xFFF4F7F6),
      grey: const Color(0xFFEAF0EE),
    ),
    borderColors: lightBorderColors.copyWith(
      primary: const Color(0xFFE2E8E6),
    ),
  );

  final _codeController = TextEditingController(text: '4819');

  @override
  void dispose() {
    _codeController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Theme(
      data: _theme,
      child: Builder(builder: _buildPage),
    );
  }

  Widget _buildPage(BuildContext context) {
    final secondaryStyle = context.baseTextStyle.base2.copyWith(
      height: 22 / 15,
      color: context.textColors.secondary,
    );

    return Scaffold(
      backgroundColor: context.surfaceColors.secondary,
      appBar: const AppBarInternal(),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(20, 12, 20, 20),
        children: [
          Text('Kodni kiriting', style: _headingStyle(context)),
          const SizedBox(height: 6),
          Text(
            '+998 90 123 •• 67 raqamiga SMS orqali 6 xonali kod yubordik.',
            style: secondaryStyle,
          ),
          const SizedBox(height: 20),
          _buildCode(context),
          const SizedBox(height: 20),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            spacing: 8,
            children: [
              AppIcon(
                UikitAssets.icons.clock,
                size: 18,
                color: context.textColors.secondary,
              ),
              Text('Kodni qayta yuborish 0:42', style: secondaryStyle),
            ],
          ),
          const SizedBox(height: 20),
          Center(
            child: GestureDetector(
              onTap: () => Navigator.of(context).pop(),
              child: Text(
                'Raqamni oʻzgartirish',
                style: context.baseTextStyle.base3.medium.copyWith(
                  height: 20 / 14,
                  color: context.progressColors.value,
                ),
              ),
            ),
          ),
        ],
      ),
      bottomNavigationBar: ColoredBox(
        color: context.surfaceColors.primary,
        child: SafeArea(
          top: false,
          child: Padding(
            padding: const EdgeInsets.fromLTRB(20, 12, 20, 0),
            child: Button(text: 'Tasdiqlash', onTap: () {}),
          ),
        ),
      ),
    );
  }

  TextStyle _headingStyle(BuildContext context) =>
      context.titleTextStyle.title1.copyWith(
        fontSize: 26,
        height: 32 / 26,
        letterSpacing: -0.018 * 26,
        color: context.textColors.primary,
      );

  /// Code boxes with an invisible text field over them that takes the input.
  Widget _buildCode(BuildContext context) {
    return Stack(
      children: [
        ValueListenableBuilder(
          valueListenable: _codeController,
          builder: (context, value, _) => Row(
            mainAxisAlignment: MainAxisAlignment.center,
            spacing: 8,
            children: [
              for (var i = 0; i < _codeLength; i++)
                _buildCodeBox(context, value.text, i),
            ],
          ),
        ),
        Positioned.fill(
          child: Opacity(
            opacity: 0,
            child: TextField(
              controller: _codeController,
              keyboardType: TextInputType.number,
              autofillHints: const [AutofillHints.oneTimeCode],
              showCursor: false,
              enableInteractiveSelection: false,
              inputFormatters: [
                FilteringTextInputFormatter.digitsOnly,
                LengthLimitingTextInputFormatter(_codeLength),
              ],
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildCodeBox(BuildContext context, String code, int index) {
    final isActive = index == code.length;
    final accentColor = context.progressColors.value;

    return Container(
      width: 50,
      height: 58,
      alignment: Alignment.center,
      decoration: BoxDecoration(
        color: context.surfaceColors.grey,
        border: Border.all(
          color: isActive ? accentColor : context.borderColors.primary,
          width: isActive ? 2 : 1,
        ),
        borderRadius: BorderRadius.circular(context.radii.lg),
      ),
      child: isActive
          ? Container(width: 2, height: 26, color: accentColor)
          : Text(
              index < code.length ? code[index] : '',
              style: _headingStyle(context),
            ),
    );
  }
}
