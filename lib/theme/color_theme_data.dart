// Flutter imports:
import 'package:flutter/material.dart';

// Project imports:
import 'package:uikit/theme/colors/colors.dart';

extension ColorThemeDataExtension on ThemeData {
  AdditionalColors get additionalColors => extension<AdditionalColors>() ?? lightAdditionalColors;

  AlertColors get alertColors => extension<AlertColors>() ?? lightAlertColors;

  AppBarColors get appBarColors => extension<AppBarColors>() ?? lightAppBarColors;

  BadgeColors get badgeColors => extension<BadgeColors>() ?? lightBadgeColors;

  BorderColors get borderColors => extension<BorderColors>() ?? lightBorderColors;

  ButtonColors get buttonColors => extension<ButtonColors>() ?? lightButtonColors;

  ChipColors get chipColors => extension<ChipColors>() ?? lightChipColors;

  IconColors get iconColors => extension<IconColors>() ?? lightIconColors;

  InputColors get inputColors => extension<InputColors>() ?? lightInputColors;

  ProgressColors get progressColors => extension<ProgressColors>() ?? lightProgressColors;

  SegmentColors get segmentColors => extension<SegmentColors>() ?? lightSegmentColors;

  SurfaceColors get surfaceColors => extension<SurfaceColors>() ?? lightSurfaceColors;

  SwitcherColors get switcherColors => extension<SwitcherColors>() ?? lightSwitcherColors;

  SystemColors get systemColors => extension<SystemColors>() ?? lightSystemColors;

  TextColors get textColors => extension<TextColors>() ?? lightTextColors;
}

extension ColorThemeDataContextExtension on BuildContext {
  AdditionalColors get additionalColors => Theme.of(this).additionalColors;

  AlertColors get alertColors => Theme.of(this).alertColors;

  AppBarColors get appBarColors => Theme.of(this).appBarColors;

  BadgeColors get badgeColors => Theme.of(this).badgeColors;

  BorderColors get borderColors => Theme.of(this).borderColors;

  ButtonColors get buttonColors => Theme.of(this).buttonColors;

  ChipColors get chipColors => Theme.of(this).chipColors;

  IconColors get iconColors => Theme.of(this).iconColors;

  InputColors get inputColors => Theme.of(this).inputColors;

  ProgressColors get progressColors => Theme.of(this).progressColors;

  SegmentColors get segmentColors => Theme.of(this).segmentColors;

  SurfaceColors get surfaceColors => Theme.of(this).surfaceColors;

  SwitcherColors get switcherColors => Theme.of(this).switcherColors;

  SystemColors get systemColors => Theme.of(this).systemColors;

  TextColors get textColors => Theme.of(this).textColors;
}
