// Flutter imports:
import 'package:flutter/widgets.dart';

// Project imports:
import 'package:uikit/components/switcher/switcher.dart';

/// Same as [Switcher].
///
/// The 4Prep design has a single 44×28 toggle, which is already smaller
/// than the old mini (52×32), so this now draws a [Switcher].
@Deprecated('Use Switcher')
class SwitcherMini extends StatelessWidget {
  const SwitcherMini({
    required this.value,
    required this.onChanged,
    this.readonly = false,
    this.isEnabled = true,
    super.key,
  });

  final bool value;
  final void Function(bool) onChanged;

  final bool readonly;
  final bool isEnabled;

  @override
  Widget build(BuildContext context) => Switcher(
        value: value,
        onChanged: onChanged,
        readonly: readonly,
        isEnabled: isEnabled,
      );
}
