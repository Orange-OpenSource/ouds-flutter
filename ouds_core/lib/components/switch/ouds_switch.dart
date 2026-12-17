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

import 'package:ouds_core/components/card/internal/ouds_card_scope.dart';
import 'package:material_ui/material_ui.dart';
import 'package:flutter/scheduler.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:ouds_accessibility_plugin/ouds_accessibility_plugin.dart';
import 'package:ouds_core/components/control/internal/interaction/ouds_inherited_interaction_model.dart';
import 'package:ouds_core/components/control/internal/modifier/ouds_control_tick_modifier.dart';
import 'package:ouds_core/components/control/internal/ouds_control_state.dart';
import 'package:ouds_core/components/skeleton/internal/ouds_skeleton_layout.dart';
import 'package:ouds_core/components/skeleton/ouds_skeleton_provider.dart';
import 'package:ouds_core/components/utilities/app_assets.dart';
import 'package:ouds_theme_contract/ouds_theme.dart';
import 'package:ouds_theme_contract/theme/tokens/components/ouds_switch_tokens.dart';

///
/// [OUDS Switch Design Guidelines](https://r.orange.fr/r/S-ouds-doc-switch)
///
/// **Reference design version : 1.5.0**
///
/// Switch is a UI element that allows to toggle between two states, typically "On" and "Off",
/// and used to enable or disable features, options or settings. Switch that does not show icon or text,
/// provides greater flexibility when creating other components that require a Switch to be displayed.
///
/// The **standalone switch variant** can be used when the switch selector control is nested within another component and an alternative label is provided.
///
/// This widget displays a switch that is part of a group. It determines its selected state
/// by comparing its own [value] with the current [groupValue]. It also supports an error state
/// and notifies changes through [onChanged].
///
///  Parameters:
/// - [value]: The value represented by this switch. Used to determine selection.
/// - [onChanged]: Callback triggered when the user selects this switch.
/// If `null`, switch is disabled and non-interactive.
/// - [readOnly]: Controls the read only state of the switch. When `true` the switch is disabled.
/// - [skeleton]: Whether to display a skeleton in place of the switch.
///
/// ### You can use [OudsSwitch] component in your project, customizing parameters as needed :
///
/// ```dart
///  OudsSwitch(
///     value: true,
///     onChanged: (newValue) {
///           // Handle switch change state.
///       }
///     readOnly: false,
///     skeleton: true,
///   );
/// ```
///

class OudsSwitch extends StatefulWidget {
  final bool value;
  final ValueChanged<bool>? onChanged;
  final bool readOnly;
  final bool skeleton;

  const OudsSwitch({
    super.key,
    required this.value,
    this.onChanged,
    this.readOnly = false,
    this.skeleton = false,
  });

  @override
  State<OudsSwitch> createState() => _OudsSwitchState();
}

class _OudsSwitchState extends State<OudsSwitch> {
  // A disabled card disables its OUDS content.
  ValueChanged<bool>? get _onChanged =>
      OudsCardScope.enabledOf(context) ? widget.onChanged : null;

  bool _isHovered = false;
  bool _isPressed = false;
  bool _isFocused = false;
  bool _isHighContrast = false;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    OudsAccessibilityPlugin.isHighContrastEnabled(context).then((value) {
      if (mounted) {
        setState(() {
          _isHighContrast = value;
        });
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    // The InkWell and its semantics are outside the skeleton layout,
    // so they must also respond to the shared skeleton state.
    final isSkeletonVisible =
        widget.skeleton || OudsSkeletonProvider.isEnabledOf(context);
    final interactionModelHover = OudsInheritedInteractionModel.of(
      context,
      InteractionAspect.hover,
    );
    final interactionModelPressed = OudsInheritedInteractionModel.of(
      context,
      InteractionAspect.pressed,
    );
    final interactionModelFocused = OudsInheritedInteractionModel.of(
      context,
      InteractionAspect.focused,
    );
    final isHoveredInherited = interactionModelHover?.state.isHovered ?? false;
    final isPressedInherited =
        interactionModelPressed?.state.isPressed ?? false;
    final isFocused = interactionModelFocused?.state.isFocused ?? false;
    final isReadOnly = widget.readOnly && OudsCardScope.enabledOf(context);

    final switchStateDeterminer = OudsControlStateDeterminer(
      enabled: _onChanged != null || isReadOnly,
      isPressed: (!isReadOnly) && (isPressedInherited || _isPressed),
      isHovered: (!isReadOnly) && (isHoveredInherited || _isHovered),
      isReadOnly: isReadOnly,
      isFocused: isFocused || _isFocused,
    );
    final switchState = switchStateDeterminer.determineControlState();
    final switchTickModifier = OudsControlTickModifier(context);
    final switchButton = OudsTheme.of(context)
        .componentsTokens(context)
        .switchButton;

    return MergeSemantics(
      child: Semantics(
        enabled: isSkeletonVisible ? null : _onChanged != null && !isReadOnly,
        toggled: isSkeletonVisible ? null : widget.value,
        button: isSkeletonVisible ? null : true,
        child: Material(
          color: Colors.transparent,
          child: SizedBox(
            height: switchButton.sizeMinHeightInteractiveArea,
            child: InkWell(
              canRequestFocus: !isSkeletonVisible,
              onTap:
                  (!isSkeletonVisible &&
                      !isReadOnly &&
                      widget.onChanged != null)
                  ? () {
                      _isPressed = true;
                      // Added to improve visual rendering fluidity by allowing Flutter
                      // to complete the current frame before executing the state change logic.
                      SchedulerBinding.instance.addPostFrameCallback((_) {
                        if (!mounted) return;
                        _onChanged?.call(!widget.value);
                        if (mounted) _isPressed = false;
                      });
                    }
                  : null,
              splashFactory: NoSplash.splashFactory,
              highlightColor: Colors.transparent,
              onHover: (hovering) {
                setState(() {
                  _isHovered = hovering;
                });
              },
              onHighlightChanged: (highlighted) {
                setState(() {
                  _isPressed = highlighted;
                });
              },
              onFocusChange: (focused) {
                setState(() {
                  _isFocused = focused;
                });
              },
              child: Align(
                alignment: Alignment.center,
                child: OudsSkeletonLayout(
                  visible: widget.skeleton,
                  hasSecurityMargin: false,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(
                      switchButton.borderRadiusTrack,
                    ),
                  ),
                  content: (context) => Container(
                    width: switchButton.sizeWidthTrack,
                    height: switchButton.sizeHeightTrack,
                    constraints: BoxConstraints(
                      minHeight: switchButton.sizeMinHeight,
                      minWidth: switchButton.sizeMinWidth,
                      maxHeight: switchButton.sizeMaxHeight,
                    ),
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(
                        switchButton.borderRadiusTrack,
                      ),
                      color: switchTickModifier.getBackgroundSwitchColor(
                        switchState,
                        widget.value,
                        _isHighContrast,
                      ),
                    ),
                    child: _buildCursorIndicator(
                      context,
                      switchState,
                      isPressedInherited,
                      isHoveredInherited,
                      _isHighContrast,
                    ),
                  ),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildCursorIndicator(
    BuildContext context,
    OudsControlState switchState,
    bool isPressed,
    bool isHovered,
    bool isHighContrast,
  ) {
    final switchButton = OudsTheme.of(context)
        .componentsTokens(context)
        .switchButton;
    const animationDuration = Duration(milliseconds: 150);
    const customCurve = Cubic(0.2, 0.0, 0.0, 1.0);
    final switchTickModifier = OudsControlTickModifier(context);

    return AnimatedContainer(
      duration: animationDuration,
      curve: customCurve,
      width: switchButton.sizeWidthTrack,
      height: switchButton.sizeHeightTrack,
      padding: widget.value
          ? EdgeInsets.all(switchButton.spacePaddingInlineSelected)
          : EdgeInsets.all(switchButton.spacePaddingInlineUnselected),
      child: AnimatedAlign(
        duration: animationDuration,
        curve: customCurve,
        alignment: widget.value ? Alignment.centerRight : Alignment.centerLeft,
        child: AnimatedContainer(
          duration: animationDuration,
          curve: customCurve,
          width: _getCursorSize(switchButton, isPressed, isHovered).width,
          height: _getCursorSize(switchButton, isPressed, isHovered).height,
          decoration: BoxDecoration(
            color: switchButton.colorCursor,
            borderRadius: BorderRadius.circular(
              switchButton.borderRadiusCursor,
            ),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withAlpha((0.30 * 255).round()),
                offset: Offset(0, 1),
                blurRadius: 2,
                spreadRadius: 0,
              ),
            ],
          ),
          child: widget.value && !isPressed && !_isPressed
              ? Align(
                  child: Opacity(
                    opacity: switchButton.opacityCheck,
                    child: SvgPicture.asset(
                      AppAssets.icons.componentSwitchChecked,
                      package: OudsTheme.of(context).packageName,
                      fit: BoxFit.contain,
                      colorFilter: ColorFilter.mode(
                        switchTickModifier.getTickSwitchColor(
                          switchState,
                          false,
                          isHighContrast,
                        ),
                        BlendMode.srcIn,
                      ),
                    ),
                  ),
                )
              : null,
        ),
      ),
    );
  }

  Size _getCursorSize(
    OudsSwitchTokens switchButton,
    bool isPressed,
    bool isHover,
  ) {
    final isActive = _isPressed || isPressed;

    final double width = widget.value
        ? (isActive
              ? switchButton.sizeWidthCursorSelectedPressed
              : switchButton.sizeWidthCursorSelected)
        : (isActive
              ? switchButton.sizeWidthCursorUnselectedPressed
              : switchButton.sizeWidthCursorUnselected);

    final double height = widget.value
        ? switchButton.sizeHeightCursorSelected
        : switchButton.sizeHeightCursorUnselected;

    return Size(width, height);
  }
}
