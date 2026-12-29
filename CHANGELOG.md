## 2.33.0

### Changed
* The message of a `Snack` is optional: `Snack.success('Saved')`.
* The icon of `Snack.success` is white (dark in dark mode, where the snackbar
  itself is white).

## 2.32.0

### Added
* `showTopSnack` fades and scales the snackbar as it slides in and out.

### Changed
* `showTopSnack` replaces the snackbar on the screen at once instead of waiting
  for it to close. The queue is emptied too, including snackbars an app showed
  through `ScaffoldMessenger` itself.

### Removed
* The close button of the snackbar. It closes by itself or with a swipe down.

## 2.31.0

### Added
* `CardShell.onTap` — makes the whole card tappable, with ink over it.

## 2.30.0

### Added
* `CardShell` — the card surface sections of a screen are drawn on.
* `UikitCardTheme` — an app's own corners and shadow for `CardShell`,
  `SectionCard` and `MenuCard`, passed via `extensions:`.
* `LabeledValue` — a small label over its value, with a placeholder.
* `IconTile` — an icon on a small rounded square.
* `BottomActionBar` — the bar for a screen's buttons at its bottom.
* `SkeletonBar.radius`, `FocusRemover.onUnfocus`.

### Changed
* `SkeletonBar` has a light running over it, unless the system asks for less
  motion; its colors are `appGradients.shimmer.primary`. A widget test that
  shows one can no longer `pumpAndSettle`.
* `appGradients.shimmer.primary` / `base` have the design's skeleton colors
  (all three light ones used to be the same gray).

### Fixed
* `FocusRemover` also reacts to a tap on its empty space.

## 2.29.0

### Added
* `EmptyStateModel.buttonIcon` — an icon before the button's text.

### Changed
* `EmptyState` with an `icon` has the design's smaller texts: a `title2` title
  (was `display4`) and a `base2` description (was `base1`), closer together.
  The `imagePath` and text-only variants are unchanged.

## 2.28.0

### Added
* `MenuCard` + `MenuTile` — settings / profile menu rows on a card: icon
  (`MenuTileIconStyle`), title, subtitle, value, trailing widget or chevron.
* `SectionCard` — a screen section as a card: title, optional count badge and
  subtitle, content.
* `SkeletonBar` — gray placeholder bar while content loads.
* `DashedLine` — horizontal or vertical dashed line.

## 2.27.0

### Changed
* The `EmptyStateModel.icon` icon has 23 px of padding inside its circle (was
  34), which is now 80 px (was 102).

## 2.26.0

### Changed
* The `EmptyStateModel.icon` icon has 34 px of padding inside its circle, which
  grows from 56 to 102 px.

## 2.25.0

### Changed
* The `EmptyStateModel.icon` icon is 34 px (was 24); its circle stays 56 px.

## 2.24.1

### Changed
* `liquid_glass_ios_widgets` is upgraded to `^0.7.1` (was `^0.7.0`).

### Fixed
* Liquid Glass app bar buttons (`AppBarButton` and the back button of
  `AppBarInternal`, iOS 26+) no longer stay enlarged while a route they opened
  is showing, and no longer get a dark patch around them under a bottom sheet
  or dialog.

## 2.24.0

### Changed
* The Dynamic Island refresher's drop (`CommonRefresher`) is white in light
  mode: it leaves the island black, turns white (`SurfaceColors.elevated`)
  with a soft shadow once its neck snaps, and turns black again on its way
  back. Dark mode keeps the black drop.

## 2.23.0

### Changed
* `liquid_glass_ios_widgets` ^0.7.0 (was ^0.6.1): SVG and other Flutter
  assets as glass button and tab bar icons, `LiquidGlassButton.icon` without
  a `systemImage`. Brings in `flutter_svg`, which uikit already uses.

## 2.22.0

### Added
* `EmptyStateModel.icon` — an icon in a brand-tinted circle (`BadgeColors.goal`
  / `goalText`) above the title, a lighter alternative to `imagePath`
  (which wins when both are given).

## 2.21.0

### Changed
* `AppBarButton.systemImage` is optional. Without it the Liquid Glass button
  shows `icon` itself (in `AppBarColors.buttonIcon`) on a glass circle, so an
  icon with no SF Symbol, such as `checkCheck`, looks the same on every
  platform.

## 2.20.0

### Added
* `AppBarButton` — the round app bar button on its own, for `actions` (and
  `leading`): native Liquid Glass with an SF Symbol (`systemImage`) on iOS 26+,
  a flat circle in `AppBarColors` with an `icon` elsewhere; `isLoading` shows a
  loader. `kAppBarButtonSize` (44) is its size.

### Changed
* `AppBarInternal`'s back button is now an `AppBarButton`; it looks and
  behaves the same.

## 2.19.0

### Added
* `UikitRadii.xxl` (24) — featured cards and large hero surfaces.

## 2.18.0

### Added
* 24 icons from the 4Prep Figma icon set, so `UikitAssets.icons` now covers
  every icon there: `arrowLeft`, `bookOpen`, `calculator`, `calendarX`,
  `checkCheck`, `circleDashed`, `fileAudio`, `fileImage`, `flag`, `link2Off`,
  `lockKeyhole`, `messageCircle`, `messageSquarePlus`, `micOff`,
  `notebookPen`, `pencilLine`, `presentation`, `squarePen`, `timer`,
  `timerReset`, `triangleAlert`, `undo2`, `usersRound`, `wifiLow`.

## 2.17.0

### Added
* `CommonBottomNavigationBar(activeLabelColor:, inactiveLabelColor:)` — the
  labels' colors for the open tab and the others; the defaults are unchanged.

## 2.16.0

### Added
* `SurfaceColors.card` — a card on `canvas`: `Palette.gray[0]` in light mode,
  `Palette.ink[90]` (`#121A18`) in dark mode.
* `SurfaceColors.accent` (`Palette.lilac[40]`, `#E3A3F2`) and
  `SurfaceColors.accentCalm` (`Palette.sky[40]`, `#55D3F7`) — fills of a
  featured card, the same in both modes.
* `SurfaceColors.marker` (`Palette.yellow[20]`) — a "now" marker on a timeline.
* `TextColors.onAccent` (`Palette.gray[100]` in both modes) — text and icons on
  `accent`, `accentCalm` and `marker`.
* `Palette.lilac` and `Palette.sky`.
  `SurfaceColors(...)` now needs `card`, `accent`, `accentCalm` and `marker`;
  `TextColors(...)` needs `onAccent`. `copyWith` is unchanged for callers.

### Changed
* Light `BorderColors.accent` reads `Palette.lilac[40]` (same color as before).

## 2.15.0

### Added
* `SurfaceColors.canvas` — the page background of screens whose fields and
  keys stand out as white cards: `Palette.gray[10]` in light mode, the dark
  page background `Palette.ink[110]` (`#0D1412`) in dark mode.
  `SurfaceColors(...)` now needs `canvas`; `copyWith` is unchanged for callers.

## 2.14.0

### Added
* `Palette.ink[110]` (`#0D1412`) — the dark mode page background.

### Changed
* Dark `SurfaceColors.primary` (the scaffold background) is `Palette.ink[110]`
  (`#0D1412`) instead of `Palette.gray[100]`, as in the 4Prep dark design.
  Dark `InputColors` already match it (fill Ink 90, border Ink 70).
* Dark `ChipColors.selectedText` uses `Palette.ink[110]` (same color as before).

## 2.13.0

### Added
* `PagedSegmentProgressIndicator(transition: PagedSegmentTransition.cube)` —
  the pages turn like the faces of a cube, as stories do (the leaving page
  hinges on its right edge, the coming one on its left, both dimming a little
  as they turn away). `PagedSegmentTransition.slide` stays the default.
* `pageDuration` / `pageCurve` — the length and easing of a page change
  (300 ms, `Curves.easeInOut` as before).
* `fillDuration` — without `autoplay`, how long the opening page's segment
  takes to fill.

### Changed
* Without `autoplay`, the opening page's segment fills over 700 ms with
  `Curves.easeInOutCubic` (it was a 300 ms linear fill), so the progress is
  seen to move.

## 2.12.0

### Added
* `PagedSegmentProgressIndicator` works as a step-by-step (story-like) flow of
  interactive pages:
  * `tapToNavigate: false` drops the tap-left / tap-right layer, so the pages'
    own buttons, fields and keypads take the taps;
  * `swipeable: false` stops swiping, so only `currentPageIndex` moves on;
  * `type` colors the segments like `SegmentProgressIndicator`
    (e.g. `SegmentProgressIndicatorType.accent`); `null` keeps the dark look;
  * `indicatorPadding` sets the space around the segments.
* `SegmentProgressIndicatorType.color(context)` — a type's fill color.

### Changed
* Without `autoplay`, the current page's segment now fills as the page opens
  (it used to stay empty).

## 2.11.0

### Added
* `AvatarWidget(shape: AvatarShape.rounded)` — a rounded square (`radii.xl`
  corners) instead of the default circle; an image is clipped the same way.

## 2.10.1

### Fixed
* `Pincode` lets go of `errorMessage` once the next digit is typed: the error
  line hides and the dots show the new attempt again (every dot used to stay
  in the error color, so typing looked frozen). A new `errorMessage` shows
  again.

## 2.10.0

### Added
* `PincodeColors` — the colors of a `Pincode` (keys, digits, icons, dots,
  error line). `Pincode(colors: ...)` takes them; by default they follow the
  theme (`PincodeColors.of(context)`), and `PincodeColors.onBrand` gives
  translucent keys and light digits for the brand backdrop.
* `Pincode(biometricIcon: ...)` — an SVG for the biometric key (e.g.
  `UikitAssets.icons.scanFace` for Face ID), tinted like the other icons.
* `appGradients.background.brand` (`BackgroundGradientColors.brandStart` /
  `brandEnd`) — the deep brand backdrop of the 4Prep lock screen, top to
  bottom. Apps that build `BackgroundGradients(...)` or
  `BackgroundGradientColors(...)` themselves must pass it.
* `AvatarWidget(size: ...)` — the diameter (44 by default).

### Fixed
* The `Pincode` delete icon follows the theme instead of staying black, so it
  shows on a dark background.
* `AvatarWidget` is only as wide as the avatar, so a parent can center it (it
  used to stretch a `Row` across the whole width and sit on the left).

## 2.9.2

### Changed
* `Pincode` fills a typed digit's dot with `borderColors.accent` (the 4Prep
  pink) instead of `borderColors.black`. The error and complete colors are
  unchanged.

## 2.9.1

### Fixed
* `Pincode` shows each digit as it is typed: the dots now fill (and empty on
  delete or long-press clear) right away — they used to stay blank because
  the keypad never rebuilt.

## 2.9.0

### Added
* `BorderColors.accent` — the pink accent of the 4Prep design (`#E3A3F2`
  light, `#9C5BB0` dark): `context.borderColors.accent`. Apps that build
  `BorderColors(...)` themselves must pass it; `copyWith` is unaffected.
* `SegmentProgressIndicatorType.accent` fills the segments with it.

## 2.8.0

### Added
* `TextColors.accent` — the purple accent text of the 4Prep design
  (`#6B2B80` light, `#E8B4F5` dark), for highlighted labels such as the
  current step's name: `context.textColors.accent`. Apps that build
  `TextColors(...)` themselves must pass it; `copyWith` is unaffected.

## 2.7.3

### Changed
* `ChipWidget` animates between its unselected and selected states (200ms):
  the colors fade and the check icon grows in or out together with the chip
  width. With reduced motion turned on in the system the state changes at once.

## 2.7.2

### Changed
* The Liquid Glass back button of `AppBarInternal` (iOS 26+) shows the
  `chevron.backward` SF Symbol instead of the SVG icon. The system colors the
  glass and the icon to suit the background, so `AppBarColors` now only applies
  to the flat button.

## 2.7.1

### Fixed
* The Liquid Glass back button of `AppBarInternal` is tinted with
  `AppBarColors.button`, so its icon stays visible when the page background
  does not match the theme (a light page in the dark theme, or the reverse).

## 2.7.0

### Changed
* `AppBarInternal` follows the 4Prep design: the back button is a 44px circle
  with a 1px outline and a 20px chevron, side padding is 20px (was 16), the
  title starts 12px after the button and the bar is 64px high (was 56).
  The back icon color now comes from `AppBarColors`, not `IconColors`.
* The `AppBarInternal` back button is native Liquid Glass on iOS 26+. Older
  iOS versions and other platforms keep the flat circle.
* **Apps must target iOS 15.0+ and build with Xcode 26+**, required by the new
  `liquid_glass_ios_widgets` dependency.
* Without a back button or custom `leading`, the title starts at the side
  padding instead of leaving an empty leading slot.

### Added
* `AppBarColors` theme extension (`context.appBarColors`, `lightAppBarColors`,
  `darkAppBarColors`, `UikitTheme.light/dark(appBarColors:)`).

## 2.6.0

### Added
* `ButtonColors.primaryDisabled` / `primaryDisabledText`: a disabled
  `ButtonType.primary` button is a faded brand fill (#A6EFE2, text #8E9C99 in
  light, as in the 4Prep Figma) instead of the grey `disabled`. Other types keep
  `disabled` / `disabledText`. Both are optional: `null` falls back to the grey.

## 2.5.2

### Fixed
* `Notice` with only a description centres its icon on the text; it used to
  sit at the top of a one-line description. With a title or a button the icon
  still lines up with the first line.

## 2.5.1

### Changed
* `Notice` writes its description in the dark shade of its type, as in the
  4Prep Figma: `info` #1D3A8A (`badgeColors.safetyText`), `error`
  `dangerText`, `warning` `warningText`, `success` `doneText`. `neutral` keeps
  `textColors.secondary`.

## 2.5.0

### Added
* `icon` in `Notice`: an `SvgGenImage` (e.g. `UikitAssets.icons.wifiOff`) that
  replaces the `iconType` icon, tinted with the `iconType` color at 24px.

## 2.4.0

### Changed
* `CustomDialog.showAlertDialog` follows the 4Prep design: a 24px-corner card
  with a 20/26 title, 15/22 description and full-width 52px buttons over a
  40% scrim (was 80% black).
* `axis` now defaults to `Axis.vertical` (action on top, cancel under it);
  `Axis.horizontal` puts cancel and action side by side in equal widths.
* `actionButtonType` now defaults to `ButtonType.primary` and is applied; it
  used to be ignored and the button was always `ghost`.

### Added
* `AlertCard`: floating card with an icon tile, title, description and a
  full-width button (the splash "No internet" card), in `neutral`, `warning`,
  `danger` and `success` types.
* `barrierDismissible` in `CustomDialog.showAlertDialog`.
* `AlertColors` theme extension (`context.alertColors`, `lightAlertColors`,
  `darkAlertColors`, `UikitTheme.light/dark(alertColors:)`).
* `CommonShadows.overlayShadow`.

## 2.3.3 — new design

### Changed
* `Button` follows the 4Prep design: `ButtonSize.large` is 52px (was 56),
  icons are 20px and take the button's text color through `IconTheme`,
  horizontal padding defaults to 20px (14px for `small`), corners are
  `radii.lg` (`radii.md` for `small`), `small` text is `title4`, and the
  secondary button has a 1px `secondaryBorder` outline. `padding` is now
  nullable; passing one still overrides the default.
* `ButtonColors` carries the text color of every type (`primaryText`,
  `secondaryText`, `tertiaryText`, `invertedText`, `ghostText`,
  `positiveText`, `negativeText`, `disabledText`) and `secondaryBorder`.
  Apps that build their own `ButtonColors(...)` must pass these.
* Default button colors use the new `Palette.brand` (mint) and
  `Palette.ink` (green-tinted neutrals). Primary is `brand 50` in both
  modes; tertiary is `brand 10` / `brand 90`; ghost text is `brand 80` /
  `brand 40`.
* `InputField` (and every input built on it) follows the 4Prep design:
  the label sits above the field instead of floating inside it, the field
  is 52px with `radii.lg` corners, a 1px `InputColors.border` outline and
  14px padding, the value is 15/22, and focus draws a 1.5px accent border
  with a 3px soft ring. Error / warning / success outline the field in the
  matching text color. Leading / trailing icons get 20px and
  `InputColors.icon` through `IconTheme`; the clear button uses the new
  `circle-x` icon.
* Password, date, time, select, search, ID, phone, double-parameter and
  currency inputs use the new `AppIcon` set instead of the old colored
  24px SVGs. Chevron down / up are `chevron-right` turned with
  `RotatedBox`; the phone contacts button is `user-round`.
* **Breaking:** `InputFieldSize` is now `small` 40, `medium` 48, `large` 52
  (was 48 / 56 / 64). `InputField.floatingLabelBehavior` is removed.
* `Switcher` follows the 4Prep "Toggle": a 44×28 track (was 68×32) with a
  22px round thumb 3px in, brand track when on, and colors from the new
  `SwitcherColors`. Disabled and read-only switchers are drawn at 50%
  opacity. `SwitcherMini` is deprecated and now draws a `Switcher`.
* `CommonLinearProgressIndicator` (and `LinearProgressBarIndicator`)
  follows the 4Prep "Progress bar": 6px high (was 4) with pill ends and a
  `ProgressColors.track` background. New `LinearProgressIndicatorType.brand`
  (brand 80 / brand 40 fill) is the default; it was `success`. Pass
  `type: LinearProgressIndicatorType.success` to keep the old green bar.
* `CommonTabBar` follows the 4Prep "Segment": 36px segments with 8px
  corners in a 44px track (4px padding and gap, 12px corners). The selected
  segment is filled with a soft shadow and a 14/18 semibold label;
  unselected labels are 14/20 medium. Colors come from the new
  `SegmentColors`.
* **Breaking:** `BadgeWidget` follows the 4Prep design: a 24px label with
  `label` (was `title`), `type` and an optional `icon` widget (was
  `leadingIcon: SvgPicture`) that gets the text color and 14px size through
  `IconTheme`. `count` and `isEnabled` are removed. `BadgeWidgetType` is now
  `reach`, `goal`, `safety`, `warning`, `done`, `neutral`, `danger` and
  `paid` (outline only); the default is `neutral`.

### Added
* `SegmentColors` theme extension (`context.segmentColors`,
  `lightSegmentColors`, `darkSegmentColors`,
  `UikitTheme.light/dark(segmentColors:)`).
* `ProgressColors` theme extension (`context.progressColors`,
  `lightProgressColors`, `darkProgressColors`,
  `UikitTheme.light/dark(progressColors:)`).
* `SwitcherColors` theme extension (`context.switcherColors`,
  `lightSwitcherColors`, `darkSwitcherColors`,
  `UikitTheme.light/dark(switcherColors:)`).
* `InputColors` theme extension (`context.inputColors`, `lightInputColors`,
  `darkInputColors`, `UikitTheme.light/dark(inputColors:)`).
* `ChipWidget`: selectable filter / option chip (36px pill, 14px medium
  label, check icon when `isSelected`). Colors come from the new
  `ChipColors` theme extension (`context.chipColors`, `lightChipColors`,
  `darkChipColors`, `UikitTheme.light/dark(chipColors:)`).
* `BadgeColors` theme extension (`context.badgeColors`, `lightBadgeColors`,
  `darkBadgeColors`), overridable through `UikitTheme.light/dark(badgeColors:)`.
* 119 design system icons in `UikitAssets.icons` and the `AppIcon` widget,
  which takes its size and color from `IconTheme`. `eye-off` (Lucide) is
  added on top of the Figma set for the password field.

## 2.3.0

### Changed
* Real dark defaults. `darkSurfaceColors`, `darkTextColors`,
  `darkIconColors`, `darkBorderColors` and `darkButtonColors` were copies of
  the light palettes, so `UikitTheme.dark()` looked light. They are now the
  gray scale turned over — dark surfaces (`gray 100`/`90`/`80`), light text
  and icons — with the lighter step of each accent (`cyan 40`, `red 40`,
  `yellow 30`, `green 40`) so it reads on dark.
* Dark primary, inverted, positive and negative buttons have light fills:
  their text is `textColors.invert`, which is dark in the dark theme.
* `systemColors` and `additionalColors` are unchanged.

### Fixed
* `StaticBottomSheet` was always white (`systemColors.white`); it now takes
  `surfaceColors.primary` like `ScrollableBottomSheet`, so it is dark in the
  dark theme. Unchanged in light, where that token is white too.

Apps that already pass their own dark tokens to `UikitTheme.dark(...)` see
no change.

## 2.2.0

### Added
* `CommonRefresher` drips out of the Dynamic Island on an iPhone that has
  one (`IslandRefresher`): a black drop swells out of the island on a gooey
  neck and follows the finger; at the trigger point the neck snaps with a
  haptic tick and the drop wobbles free; it hangs below the island while
  the refresh runs and is sucked back in when `onRefresh` completes. The
  drop shows the same indicator as elsewhere — the theme Lottie, the logo,
  or a spinner.
  Only in portrait, with system animations on; Android, notched iPhones,
  iPads and landscape keep the indicator they had.
  Opt out with `UikitRefresherTheme(dynamicIsland: false)`.
* `DynamicIsland.rectOf(context)`: the island's rectangle on screen, or
  `null` when the device has none.

## 2.1.1

### Changed
* Lottie refresher: the animation now plays on its own as soon as the
  indicator appears and loops until the refresh completes. Before, it only
  followed the finger while pulling, so it looked frozen until release.
  The old behavior is available with `UikitRefresherTheme(lottieScrubOnPull: true)`
  (`lottiePullEnd` applies only then).
* The Lottie is paused while the indicator is hidden.

## 2.1.0

### Added
* `CommonRefresher` can show a Lottie animation or the app's logo instead of
  the spinner. Set it once for the app with `UikitRefresherTheme` in
  `UikitTheme.light(extensions: [...])`:
  `lottieAsset` / `lottiePackage` / `lottiePullEnd` (takes priority) or
  `logo` / `color`. A single refresher can pass `logo:`.
  Without either the refresher is unchanged (Flutter `RefreshIndicator`).
* `LottieLoader`: plays a Lottie as a loader. While pulling, the animation
  follows the finger up to `pullEnd` of its timeline; while loading, it loops
  from there.
* `LogoLoader`: animated logo loader. While pulling, the logo spins in and
  the ring fills with the pull progress; while loading, the ring rotates and
  the logo pulses. Usable on its own as a loader.
* New dependency: `custom_refresh_indicator`.

## 2.0.3

### Fixed
* `CommonRefresher` made the page jump once after the indicator hid.
  `pull_to_refresh` swaps the scroll physics twice when a refresh completes,
  and every swap rebuilds the scroll position. `CommonRefresher` is now built
  on Flutter's own `RefreshIndicator`, which looks the same and waits for
  `onRefresh`'s `Future`.
* A child without its own `physics` can now be pulled when its content is
  shorter than the screen.

### Deprecated
* `CommonRefresher.scrollController` is ignored. Pass the controller to the
  child scroll view.

## 2.0.2

### Fixed
* `CommonRefresher` froze when pulled far down: `enableTwoLevel` was on, so a
  pull past 150 px opened the unused "second floor" instead of refreshing, and
  `onRefresh` was never called. Two-level mode is now off.
* `CommonRefresher` hid its indicator the moment `onRefresh` was called, so the
  list jumped when the data arrived afterwards. `onRefresh` may now return a
  `Future` (`FutureOr<void> Function()`); the indicator stays until it
  completes. A plain `void` callback still works and hides at once.
* `CommonRefresher` never disposed its `RefreshController`.

## 2.0.1

### Fixed
* `PasswordInputField` ignored its `controller` — the text never reached it.
* `PasswordInputField` forced `TextCapitalization.characters`, so the keyboard
  upper-cased every letter (`Demo-4Prep` was typed as `DEMO-4PREP`). It is now
  `TextCapitalization.none`.
* `InputField` disposed a `controller` / `focusNode` passed in by the caller,
  which then failed with "used after being disposed" when the caller disposed
  it too. It now disposes only what it created.
* `InputField` cleared a passed-in `controller`'s text when no `initialValue`
  was given.

## 2.0.0

Makes uikit themeable per project. See README → "Customizing per project".

### Breaking
* Package renamed to `uikit` (`import 'package:uikit/uikit.dart'`).
* Removed `BrandColors` (`context.brandColors`, `lightBrandColors`, …).
  Apps that need brand colors define their own `ThemeExtension` and pass it
  via `UikitTheme.light(extensions: [...])`.
* `createThemeData` no longer takes `brandColors`.

### Added
* `UikitTheme.light/dark/create` — every token optional, defaults from uikit.
* `UikitFont` and `create{Base,Title,Display,Others}TextStyles` with
  `fontFamily`, `fontPackage`, `textColors`.
* `UikitRadii` corner radius tokens (`context.radii.xl`, …).
* `extensions` parameter for app-owned `ThemeExtension`s.
* All design tokens (colors, gradients, palette, shadows, typography) are
  exported from `package:uikit/uikit.dart`.

### Changed
* Components no longer use hardcoded colors or radii; everything comes from
  the theme.
* `copyWith` / `lerp` of theme extensions return concrete types (no `as` casts).
* Fixed package font not loading in consuming apps.
* Dependency constraints relaxed to caret ranges; Flutter `>=3.32.0`.

## 1.0.0

* Initial version.
