// Flutter imports:
import 'package:flutter/material.dart';

// Project imports:
import 'package:uikit/theme/app_typography_theme_data.dart';
import 'package:uikit/theme/colors/colors.dart';
import 'package:uikit/theme/gradients/gradients.dart';
import 'package:uikit/theme/radii/uikit_radii.dart';
import 'package:uikit/theme/system_overlay.dart';
import 'package:uikit/theme/typographies/typographies.dart';
import 'package:uikit/theme/uikit_theme.dart';

/// uikit's default themes. Use [UikitTheme] to customize tokens per app.
final lightTheme = UikitTheme.light();
final darkTheme = UikitTheme.dark();

ThemeData createThemeData({
  required Brightness brightness,

  /// ---- Colors ----
  required AdditionalColors additionalColors,
  required AlertColors alertColors,
  required AppBarColors appBarColors,
  required BadgeColors badgeColors,
  required BorderColors borderColors,
  required ButtonColors buttonColors,
  required ChipColors chipColors,
  required IconColors iconColors,
  required InputColors inputColors,
  required ProgressColors progressColors,
  required SegmentColors segmentColors,
  required SurfaceColors surfaceColors,
  required SwitcherColors switcherColors,
  required SystemColors systemColors,
  required TextColors textColors,

  /// ---- Gradients ----
  required AppGradients appGradients,

  /// ---- Typographies ----
  required DisplayTextStyles displayTextStyles,
  required TitleTextStyles titleTextStyles,
  required BaseTextStyles baseTextStyles,
  required OthersTextStyles othersTextStyles,

  /// ---- Shape ----
  UikitRadii radii = const UikitRadii(),

  /// ---- App extensions ----
  /// Extra [ThemeExtension]s owned by the app (e.g. its own brand colors).
  Iterable<ThemeExtension<dynamic>> extensions = const [],

  /// ---- Font ----
  /// Font for Material widgets that don't use uikit text styles.
  /// Pass `fontPackage: null` for a font declared in the app itself.
  String fontFamily = UikitFont.family,
  String? fontPackage = UikitFont.package,
}) =>
    ThemeData(
      brightness: brightness,
      extensions: {
        /// ---- Colors ----
        additionalColors,
        alertColors,
        appBarColors,
        badgeColors,
        borderColors,
        buttonColors,
        chipColors,
        iconColors,
        inputColors,
        progressColors,
        segmentColors,
        surfaceColors,
        switcherColors,
        systemColors,
        textColors,

        /// ---- Gradients ----
        appGradients,

        /// ---- Typographies ----
        displayTextStyles,
        titleTextStyles,
        baseTextStyles,
        othersTextStyles,

        /// ---- Shape ----
        radii,

        /// ---- App extensions ----
        ...extensions,
      },
      fontFamily: UikitFont.resolve(fontFamily, fontPackage),
      dividerColor: borderColors.primary,
      disabledColor: surfaceColors.muted,
      primaryColor: surfaceColors.primary,
      scaffoldBackgroundColor: surfaceColors.primary,

      /// ---- Text Theme ----
      textTheme: TextTheme(
        displayLarge: displayTextStyles.display1,
        displayMedium: displayTextStyles.display2,
        displaySmall: displayTextStyles.display3,
        headlineLarge: titleTextStyles.title1,
        headlineMedium: titleTextStyles.title2,
        headlineSmall: titleTextStyles.title3,
        titleLarge: titleTextStyles.title1,
        titleMedium: titleTextStyles.title2,
        titleSmall: titleTextStyles.title3,
        bodyLarge: baseTextStyles.base1,
        bodyMedium: baseTextStyles.base2,
        bodySmall: baseTextStyles.base3,
        labelLarge: baseTextStyles.base4,
        labelMedium: baseTextStyles.base5,
        labelSmall: baseTextStyles.base6,
      ),
      primaryTextTheme: TextTheme(
        displayLarge: displayTextStyles.display1,
        displayMedium: displayTextStyles.display2,
        displaySmall: displayTextStyles.display3,
        headlineLarge: titleTextStyles.title1,
        headlineMedium: titleTextStyles.title2,
        headlineSmall: titleTextStyles.title3,
        titleLarge: titleTextStyles.title1,
        titleMedium: titleTextStyles.title2,
        titleSmall: titleTextStyles.title3,
        bodyLarge: baseTextStyles.base1,
        bodyMedium: baseTextStyles.base2,
        bodySmall: baseTextStyles.base3,
        labelLarge: baseTextStyles.base4,
        labelMedium: baseTextStyles.base5,
        labelSmall: baseTextStyles.base6,
      ),

      /// ---- App Bar Theme ----
      appBarTheme: AppBarTheme(
        backgroundColor: surfaceColors.primary,
        elevation: 0,
        centerTitle: true,
        systemOverlayStyle:
            brightness == Brightness.light ? AppSystemUiOverlayStyle.light : AppSystemUiOverlayStyle.dark,
        titleTextStyle: titleTextStyles.title1.bold.copyWith(
          color: textColors.primary,
        ),
        iconTheme: IconThemeData(
          color: iconColors.primary,
          size: 24,
        ),
      ),

      /// ---- Tooltip Theme ----
      tooltipTheme: TooltipThemeData(
        decoration: BoxDecoration(
          color: surfaceColors.dark,
          borderRadius: BorderRadius.circular(8),
        ),
        textStyle: baseTextStyles.base2.copyWith(
          color: textColors.primary,
        ),
        padding: const EdgeInsets.symmetric(
          vertical: 8,
          horizontal: 12,
        ),
        margin: const EdgeInsets.symmetric(
          vertical: 8,
          horizontal: 12,
        ),
        showDuration: const Duration(seconds: 4),
        waitDuration: const Duration(seconds: 1),
        triggerMode: TooltipTriggerMode.longPress,
      ),

      /// ---- Chip Theme ----
      chipTheme: ChipThemeData(
        backgroundColor: systemColors.black,
        disabledColor: systemColors.transparent,
        selectedColor: systemColors.red,
        secondarySelectedColor: systemColors.red,
        padding: const EdgeInsets.symmetric(
          vertical: 8,
          horizontal: 12,
        ),
        labelStyle: baseTextStyles.base4.copyWith(
          color: textColors.primary,
        ),
        secondaryLabelStyle: baseTextStyles.base4.copyWith(
          color: Colors.white,
        ),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(100),
        ),
        deleteIconColor: textColors.primary,
        color: WidgetStateProperty.all(systemColors.black),
      ),

      /// ---- Switcher Theme ----
      switchTheme: SwitchThemeData(
        trackColor: WidgetStateProperty.all(
          surfaceColors.primary,
        ),
        thumbColor: WidgetStateProperty.all(
          surfaceColors.tertiary,
        ),
        trackOutlineColor: WidgetStateProperty.all(
          surfaceColors.primary,
        ),
      ),

      /// ---- Button Theme ----
      buttonTheme: ButtonThemeData(
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(100),
        ),
        textTheme: ButtonTextTheme.normal,
        padding: const EdgeInsets.symmetric(
          vertical: 12,
          horizontal: 24,
        ),
        colorScheme: ColorScheme.fromSwatch().copyWith(
          primary: buttonColors.primary,
          onPrimary: Colors.white,
          secondary: buttonColors.secondary,
          onSecondary: Colors.white,
          tertiary: buttonColors.tertiary,
          onTertiary: Colors.white,
          surface: surfaceColors.primary,
          onSurface: textColors.primary,
        ),
        disabledColor: buttonColors.disabled,
        focusColor: buttonColors.primary,
      ),
      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          backgroundColor: buttonColors.primary,
          foregroundColor: Colors.white,
          elevation: 2,
          padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
          ),
          textStyle: titleTextStyles.title3.copyWith(
            fontWeight: FontWeight.w600,
          ),
        ),
      ),

      /// ---- Input Field Theme ----
      inputDecorationTheme: InputDecorationTheme(
        border: InputBorder.none,
        enabledBorder: InputBorder.none,
        disabledBorder: InputBorder.none,
        focusedBorder: InputBorder.none,
        errorBorder: InputBorder.none,
        hoverColor: borderColors.secondary,
      ),

      /// Checkbox Theme
      checkboxTheme: CheckboxThemeData(
        splashRadius: 24,
        side: BorderSide(
          width: 2,
          color: borderColors.secondary,
        ),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(4),
        ),
        checkColor: WidgetStateProperty.all(systemColors.white),
        fillColor: WidgetStateProperty.resolveWith((states) {
          if (states.contains(WidgetState.selected)) {
            return borderColors.success;
          }
          return systemColors.transparent;
        }),
        overlayColor: WidgetStateProperty.all(systemColors.transparent),
      ),

      /// Radio Theme
      radioTheme: RadioThemeData(
        splashRadius: 24,
        fillColor: WidgetStateProperty.resolveWith((states) {
          if (states.contains(WidgetState.selected)) {
            return borderColors.success;
          }
          return borderColors.secondary;
        }),
        overlayColor: WidgetStateProperty.all(systemColors.black),
      ),

      /// Bottom Sheet Theme
      bottomSheetTheme: BottomSheetThemeData(
        backgroundColor: surfaceColors.primary,
        surfaceTintColor: surfaceColors.primary,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(16),
        ),
      ),
    );
