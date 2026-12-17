// Software Name: OUDS Flutter
// SPDX-FileCopyrightText: Copyright (c) Orange SA
// SPDX-License-Identifier: MIT
//
// This software is distributed under the MIT license,
// the text of which is available at https://opensource.org/license/MIT/
// or see the "LICENSE" file for more details.
//
// Software description: Flutter library of reusable graphical components
//

/// {@category Switch}
library;

import 'package:material_ui/material_ui.dart';
import 'package:ouds_core/components/card/internal/ouds_card_scope.dart';
import 'package:ouds_core/components/common/ouds_icon.dart';
import 'package:ouds_core/components/control/ouds_control_item.dart';
import 'package:ouds_core/components/switch/ouds_switch.dart';
import 'package:ouds_core/l10n/gen/ouds_localizations.dart';

///
/// [OUDS Switch Design Guidelines](https://r.orange.fr/r/S-ouds-doc-switch)
///
/// **Reference design version : 1.5.0**
///
/// Switch item is a UI element that allows to toggle between two states, typically "On" and "Off", and used to enable or disable features,
/// options or settings. Switch Item covers a wider range of contexts by allowing to toggle the visibility of additional text labels and icon assets.
///
/// The OUDS Switch item layout contains an [OudsSwitch]. By clicking on a Switch item, the user changes the selected state of its switch.
///
/// If you want to use a standalone switch please use [OudsSwitch].
///
/// Parameters:
/// - [value]: The value represented by this switch. Used to determine selection.
/// - [onChanged]: Callback triggered when the user selects this switch. If `null`, the switch is disabled and non-interactive.
/// - [isError]: Indicates whether the switch is in an error state.
/// - [title]: The main label of the switch item.
/// - [helperTitle]: Optional text displayed below the label.
/// - [icon]: Optional icon displayed in the item. By default, it has a trailing position. If [reversed] is set to `true`, it is displayed as a leading element.
/// - [reversed]: When `false`, the switch has a leading position and the optional [icon] has a trailing position. Otherwise, it is reversed.
/// - [readOnly]: Controls the read only state of the switch item. When `true` the item's switch is disabled but the texts, the icon and the outlined remain in
///   enabled color. Note that if it is set to `true` and [enabled] is set to `false`, the switch item will be displayed in disabled state.
/// - [enabled]: Controls the enabled state of the switch item. When `false`, the switch, the texts and the optional icon are disabled, and the item
///   will not be clickable
/// - [divider]: Controls the display of a divider at the bottom of the switch item.
/// - [constrainedMaxWidth]: When `true`, the item width is constrained to a maximum value defined by the design system.
///   When `false`, no specific width constraint is applied, allowing the component to size itself or follow external modifiers.
///   Defaults to `false`.
/// - [errorText]: Text shown below the switch item indicating an error state. Supports only strong text formatting using `**bold**`.
///   Rich text is supported only for error messages.
/// - [edgeToEdge]: Controls the horizontal layout of the checkbox item. When `true`, the checkbox item is designed to span the full width of the screen or container. When `false`,
///   it is adapted for use within constrained layouts or containers with their own padding. Defaults to `true`.
/// - [skeleton]: Whether to display a skeleton in place of the switch item.
///
///
/// ### You can use [OudsSwitchItem] component in your project, customizing parameters as needed :
///
/// **State enabled :**
///
/// The default active state where the switch is functional and selectable.
/// It may show an unselected or selected style, with a label and helper text visible.
///
/// ```dart
///  OudsSwitchButtonItem(
///     value: true,
///     onChanged: (bool? value) {
///       /// Handle switch change state.
///     },
///    title: 'Label',
///     helperTitle: null,
///     reversed: false,
///     readOnly: false,
///     icon: null,
///     isError: false,
///     divider: true,
///     edgeToEdge: true,
///     skeleton: true,
///     );
/// ```
///

class OudsSwitchButtonItem extends StatelessWidget {
  final bool value;
  final ValueChanged<bool>? onChanged;
  final String title;
  final String? helperTitle;
  final OudsIcon? icon;
  final bool reversed;
  final bool readOnly;
  final bool isError;
  final String? errorText;
  final bool enabled;
  final bool divider;
  final bool constrainedMaxWidth;
  final bool edgeToEdge;
  final bool skeleton;

  const OudsSwitchButtonItem({
    super.key,
    required this.value,
    required this.onChanged,
    required this.title,
    this.helperTitle,
    this.icon,
    this.reversed = false,
    this.readOnly = false,
    this.isError = false,
    this.errorText,
    this.enabled = true,
    this.divider = false,
    this.constrainedMaxWidth = false,
    this.edgeToEdge = true,
    this.skeleton = false,
  });

  @override
  Widget build(BuildContext context) {
    final l10n = OudsLocalizations.of(context);
    final cardEnabled = OudsCardScope.enabledOf(context);
    final isReadOnly = readOnly && cardEnabled;

    return Semantics(
      toggled: value,
      readOnly: isReadOnly,
      enabled: cardEnabled && onChanged != null && !isReadOnly,
      hint: isError ? l10n?.core_common_error_a11y : null,
      child: OudsControlItem(
        text: title,
        description: helperTitle,
        icon: icon,
        error: isError,
        errorText: errorText,
        readOnly: isReadOnly,
        errorComponentName: "OudsSwitchButtonItem",
        componentType: OudsControlItemType.switchButton,
        divider: divider,
        edgeToEdge: edgeToEdge,
        constrainedMaxWidth: constrainedMaxWidth,
        reversed: reversed,
        skeleton: skeleton,
        onTap: onChanged != null
            ? () {
                bool? newValue;
                newValue = !(value);
                onChanged!(newValue);
              }
            : null,
        indicator: () => ExcludeSemantics(
          child: OudsSwitch(
            value: value,
            onChanged: !isReadOnly && onChanged != null ? onChanged : null,
            readOnly: isReadOnly,
          ),
        ),
      ),
    );
  }
}
