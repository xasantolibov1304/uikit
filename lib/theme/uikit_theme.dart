// Flutter imports:
import 'package:flutter/material.dart';

// Project imports:
import 'package:uikit/theme/colors/colors.dart';
import 'package:uikit/theme/gradients/gradients.dart';
import 'package:uikit/theme/radii/uikit_radii.dart';
import 'package:uikit/theme/theme_helper.dart';
import 'package:uikit/theme/typographies/typographies.dart';

/// Builds a uikit [ThemeData] where every token is optional.
///
/// Anything not passed falls back to uikit's defaults for the given
/// brightness, so an app only overrides what differs:
///
/// ```dart
/// MaterialApp(
///   theme: UikitTheme.light(
///     fontFamily: 'Inter',
///     fontPackage: null, // font declared in the app's pubspec
///     buttonColors: myButtonColors,
///   ),
///   darkTheme: UikitTheme.dark(fontFamily: 'Inter', fontPackage: null),
/// );
/// ```
///
/// [fontFamily], [fontPackage] and [textColors] are also applied to the
/// default typography. Passing explicit text styles (e.g. [baseTextStyles])
/// replaces that group entirely. [radii] overrides corner radius tokens.
///
/// [extensions] adds the app's own [ThemeExtension]s (e.g. its brand colors)
/// next to uikit's, readable via `Theme.of(context).extension<T>()`.
abstract final class UikitTheme {
  static ThemeData light({
    AdditionalColors? additionalColors,
    AlertColors? alertColors,
    AppBarColors? appBarColors,
    BadgeColors? badgeColors,
    BorderColors? borderColors,
    ButtonColors? buttonColors,
    ChipColors? chipColors,
    IconColors? iconColors,
    InputColors? inputColors,
    ProgressColors? progressColors,
    SegmentColors? segmentColors,
    SurfaceColors? surfaceColors,
    SwitcherColors? switcherColors,
    SystemColors? systemColors,
    TextColors? textColors,
    AppGradients? appGradients,
    DisplayTextStyles? displayTextStyles,
    TitleTextStyles? titleTextStyles,
    BaseTextStyles? baseTextStyles,
    OthersTextStyles? othersTextStyles,
    UikitRadii? radii,
    Iterable<ThemeExtension<dynamic>> extensions = const [],
    String fontFamily = UikitFont.family,
    String? fontPackage = UikitFont.package,
  }) =>
      create(
        brightness: Brightness.light,
        additionalColors: additionalColors,
        alertColors: alertColors,
        appBarColors: appBarColors,
        badgeColors: badgeColors,
        borderColors: borderColors,
        buttonColors: buttonColors,
        chipColors: chipColors,
        iconColors: iconColors,
        inputColors: inputColors,
        progressColors: progressColors,
        segmentColors: segmentColors,
        surfaceColors: surfaceColors,
        switcherColors: switcherColors,
        systemColors: systemColors,
        textColors: textColors,
        appGradients: appGradients,
        displayTextStyles: displayTextStyles,
        titleTextStyles: titleTextStyles,
        baseTextStyles: baseTextStyles,
        othersTextStyles: othersTextStyles,
        radii: radii,
        extensions: extensions,
        fontFamily: fontFamily,
        fontPackage: fontPackage,
      );

  static ThemeData dark({
    AdditionalColors? additionalColors,
    AlertColors? alertColors,
    AppBarColors? appBarColors,
    BadgeColors? badgeColors,
    BorderColors? borderColors,
    ButtonColors? buttonColors,
    ChipColors? chipColors,
    IconColors? iconColors,
    InputColors? inputColors,
    ProgressColors? progressColors,
    SegmentColors? segmentColors,
    SurfaceColors? surfaceColors,
    SwitcherColors? switcherColors,
    SystemColors? systemColors,
    TextColors? textColors,
    AppGradients? appGradients,
    DisplayTextStyles? displayTextStyles,
    TitleTextStyles? titleTextStyles,
    BaseTextStyles? baseTextStyles,
    OthersTextStyles? othersTextStyles,
    UikitRadii? radii,
    Iterable<ThemeExtension<dynamic>> extensions = const [],
    String fontFamily = UikitFont.family,
    String? fontPackage = UikitFont.package,
  }) =>
      create(
        brightness: Brightness.dark,
        additionalColors: additionalColors,
        alertColors: alertColors,
        appBarColors: appBarColors,
        badgeColors: badgeColors,
        borderColors: borderColors,
        buttonColors: buttonColors,
        chipColors: chipColors,
        iconColors: iconColors,
        inputColors: inputColors,
        progressColors: progressColors,
        segmentColors: segmentColors,
        surfaceColors: surfaceColors,
        switcherColors: switcherColors,
        systemColors: systemColors,
        textColors: textColors,
        appGradients: appGradients,
        displayTextStyles: displayTextStyles,
        titleTextStyles: titleTextStyles,
        baseTextStyles: baseTextStyles,
        othersTextStyles: othersTextStyles,
        radii: radii,
        extensions: extensions,
        fontFamily: fontFamily,
        fontPackage: fontPackage,
      );

  static ThemeData create({
    required Brightness brightness,
    AdditionalColors? additionalColors,
    AlertColors? alertColors,
    AppBarColors? appBarColors,
    BadgeColors? badgeColors,
    BorderColors? borderColors,
    ButtonColors? buttonColors,
    ChipColors? chipColors,
    IconColors? iconColors,
    InputColors? inputColors,
    ProgressColors? progressColors,
    SegmentColors? segmentColors,
    SurfaceColors? surfaceColors,
    SwitcherColors? switcherColors,
    SystemColors? systemColors,
    TextColors? textColors,
    AppGradients? appGradients,
    DisplayTextStyles? displayTextStyles,
    TitleTextStyles? titleTextStyles,
    BaseTextStyles? baseTextStyles,
    OthersTextStyles? othersTextStyles,
    UikitRadii? radii,
    Iterable<ThemeExtension<dynamic>> extensions = const [],
    String fontFamily = UikitFont.family,
    String? fontPackage = UikitFont.package,
  }) {
    final isLight = brightness == Brightness.light;
    final resolvedTextColors =
        textColors ?? (isLight ? lightTextColors : darkTextColors);

    return createThemeData(
      brightness: brightness,

      /// ---- Colors ----
      additionalColors: additionalColors ??
          (isLight ? lightAdditionalColors : darkAdditionalColors),
      alertColors:
          alertColors ?? (isLight ? lightAlertColors : darkAlertColors),
      appBarColors:
          appBarColors ?? (isLight ? lightAppBarColors : darkAppBarColors),
      badgeColors:
          badgeColors ?? (isLight ? lightBadgeColors : darkBadgeColors),
      borderColors:
          borderColors ?? (isLight ? lightBorderColors : darkBorderColors),
      buttonColors:
          buttonColors ?? (isLight ? lightButtonColors : darkButtonColors),
      chipColors: chipColors ?? (isLight ? lightChipColors : darkChipColors),
      iconColors: iconColors ?? (isLight ? lightIconColors : darkIconColors),
      inputColors:
          inputColors ?? (isLight ? lightInputColors : darkInputColors),
      progressColors: progressColors ??
          (isLight ? lightProgressColors : darkProgressColors),
      segmentColors: segmentColors ??
          (isLight ? lightSegmentColors : darkSegmentColors),
      surfaceColors:
          surfaceColors ?? (isLight ? lightSurfaceColors : darkSurfaceColors),
      switcherColors: switcherColors ??
          (isLight ? lightSwitcherColors : darkSwitcherColors),
      systemColors:
          systemColors ?? (isLight ? lightSystemColors : darkSystemColors),
      textColors: resolvedTextColors,

      /// ---- Gradients ----
      appGradients: appGradients ?? _defaultGradients(isLight),

      /// ---- Typographies ----
      displayTextStyles: displayTextStyles ??
          createDisplayTextStyles(
            brightness: brightness,
            fontFamily: fontFamily,
            fontPackage: fontPackage,
            textColors: resolvedTextColors,
          ),
      titleTextStyles: titleTextStyles ??
          createTitleTextStyles(
            brightness: brightness,
            fontFamily: fontFamily,
            fontPackage: fontPackage,
            textColors: resolvedTextColors,
          ),
      baseTextStyles: baseTextStyles ??
          createBaseTextStyles(
            brightness: brightness,
            fontFamily: fontFamily,
            fontPackage: fontPackage,
            textColors: resolvedTextColors,
          ),
      othersTextStyles: othersTextStyles ??
          createOthersTextStyles(
            brightness: brightness,
            fontFamily: fontFamily,
            fontPackage: fontPackage,
            textColors: resolvedTextColors,
          ),

      /// ---- Shape ----
      radii: radii ?? const UikitRadii(),

      /// ---- App extensions ----
      extensions: extensions,

      /// ---- Font ----
      fontFamily: fontFamily,
      fontPackage: fontPackage,
    );
  }

  static AppGradients _defaultGradients(bool isLight) => isLight
      ? AppGradients(
          toast: lightToastGradients,
          shimmer: lightShimmerGradients,
          button: lightButtonGradients,
          background: lightBackgroundGradients,
          card: lightCardGradients,
        )
      : AppGradients(
          toast: darkToastGradients,
          shimmer: darkShimmerGradients,
          button: darkButtonGradients,
          background: darkBackgroundGradients,
          card: darkCardGradients,
        );
}
