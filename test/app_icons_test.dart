// Dart imports:
import 'dart:io';

// Flutter imports:
import 'package:flutter/material.dart';

// Package imports:
import 'package:flutter_svg/flutter_svg.dart';
import 'package:flutter_test/flutter_test.dart';

// Project imports:
import 'package:uikit/uikit.dart';

void main() {
  test('every design system icon is a valid single-color SVG', () async {
    final icons = UikitAssets.icons.values;
    expect(icons, isNotEmpty);

    for (final icon in icons) {
      final source = File(icon.path).readAsStringSync();
      expect(
        RegExp('#[0-9a-fA-F]{3,8}').hasMatch(source),
        isFalse,
        reason: '${icon.path} must use currentColor, not a hardcoded color',
      );
      final loader = SvgStringLoader(
        source,
        theme: const SvgTheme(currentColor: Colors.red),
      );
      await loader.loadBytes(null);
    }
  });
}
