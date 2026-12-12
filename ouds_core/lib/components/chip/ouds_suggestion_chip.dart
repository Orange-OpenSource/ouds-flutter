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

/// {@category Chip}
library;

import 'package:ouds_core/components/card/internal/ouds_card_scope.dart';
import 'package:material_ui/material_ui.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:ouds_accessibility_plugin/ouds_accessibility_plugin.dart';
import 'package:ouds_core/components/chip/internal/ouds_chip_background_modifier.dart';
import 'package:ouds_core/components/chip/internal/ouds_chip_border_modifier.dart';
import 'package:ouds_core/components/chip/internal/ouds_chip_control_state.dart';
import 'package:ouds_core/components/chip/internal/ouds_chip_icon_style_modifier.dart';
import 'package:ouds_core/components/chip/internal/ouds_chip_text_style_modifier.dart';
import 'package:ouds_core/components/common/ouds_border.dart';
import 'package:ouds_core/components/common/ouds_icon.dart';
import 'package:ouds_core/components/control/internal/interaction/ouds_inherited_interaction_model.dart';
import 'package:ouds_core/components/skeleton/internal/ouds_skeleton_layout.dart';
import 'package:ouds_core/components/skeleton/ouds_skeleton_provider.dart';
import 'package:ouds_core/l10n/gen/ouds_localizations.dart';
import 'package:ouds_theme_contract/ouds_theme.dart';

///The [OudsChipLayout] defines the layout of the chip’s content.
///
/// This enum controls whether the chip displays text, an icon, or both.
enum OudsChipLayout { textOnly, iconAndText, iconOnly }

/// The [OudsChipStyle] defines the chip's visual behavior and feedback.
enum OudsChipStyle { defaultStyle, selected }

///
/// [OUDS Chip design guidelines](https://r.orange.fr/r/S-ouds-doc-suggestion-chip)
///
/// **Reference design version : 1.5.0**
///
/// Suggestion chip is a UI element that allows to present recommended or predictive options
/// based on user’s input or context, and is commonly used to capture filtering decisions.
///
/// This version of the suggestion chip uses the *text only* layout which is the most used layout.
/// Other layouts are available for this component: *text + icon* and *icon only*.
///
/// Parameters:
/// - [label]: Label displayed in the suggestion chip which describes the chip option.
/// - [icon]: Icon displayed in the suggestion chip. Use an icon to add additional affordance where the icon has a clear and well-established meaning.
/// - [onPressed]: Callback invoked when the suggestion chip is clicked.
/// - [skeleton]: Whether to display a skeleton in place of the suggestion chip.
///
/// ### You can use [OudsSuggestionChip] component in your project, customizing parameters as needed :
///
/// **Text only suggestion chip :**
/// This is the default layout of the component.
///
///
/// ```dart
/// OudsSuggestionChip(
///       label: 'Label',
///       onPressed: () {}
///     );
/// ```
///
/// **Text with icon suggestion chip :**
///
/// ```dart
/// OudsSuggestionChip.icon(
///   label: 'Label',
///   icon: OudsIcon('assets/ic_chip_heart.svg'),
///   onPressed: () {},
/// )
/// ```
///
/// **Text only suggestion chip with Skeleton :**
///
/// ```dart
/// OudsSuggestionChip(
///       label: 'Label',
///       onPressed: () {},
///       skeleton: true,
///     );
/// ```
///
class OudsSuggestionChip extends StatefulWidget {
  final String? label;
  @Deprecated(
    "This parameter is deprecated and will be removed in a future version. Use icon instead in OudsSuggestionChip.icon constructor .",
  )
  final String? avatar;
  final OudsIcon? icon;
  @Deprecated(
    "This parameter is deprecated and will be removed in a future version. Use icon.semanticsLabel instead in OudsSuggestionChip.icon constructor .",
  )
  final String? contentDescription;
  final VoidCallback? onPressed;
  final bool skeleton;

  /// Creates a text-only [OudsSuggestionChip].
  ///
  /// This is the default constructor. The [label] parameter must be provided to display the text.
  const OudsSuggestionChip({
    super.key,
    this.label,
    @Deprecated(
      "This parameter is deprecated and will be removed in a future version. Use icon instead in OudsSuggestionChip.icon constructor .",
    )
    this.avatar,
    @Deprecated(
      "This parameter is deprecated and will be removed in a future version. Use icon.semanticsLabel instead in OudsSuggestionChip.icon constructor .",
    )
    this.contentDescription,
    this.onPressed,
    this.skeleton = false,
  }) : icon = null;

  /// Creates an [OudsSuggestionChip] with a text and an icon.
  ///
  /// Use this constructor to display an [icon] alongside the [label].
  /// If only an icon is provided (without a label), it acts as an icon-only chip.
  const OudsSuggestionChip.icon({
    super.key,
    this.label,
    this.icon,
    this.onPressed,
    this.skeleton = false,
  }) : avatar = null,
       contentDescription = null;

  @override
  State<OudsSuggestionChip> createState() => _OudsSuggestionChipState();

  /// Property that detects and returns the chip layout based on the provided elements (text and/or icon)
  OudsChipLayout get layout => _detectLayout(label, avatar, icon?.assetsName);

  static OudsChipLayout _detectLayout(
    String? label,
    String? avatar,
    String? icon,
  ) {
    if (label != null && (icon != null || avatar != null)) {
      return OudsChipLayout.iconAndText;
    } else if (label != null) {
      return OudsChipLayout.textOnly;
    } else if (icon != null || avatar != null) {
      return OudsChipLayout.iconOnly;
    }
    return OudsChipLayout.textOnly;
  }
}

class _OudsSuggestionChipState extends State<OudsSuggestionChip> {
  // A disabled card disables its OUDS content.
  VoidCallback? get _onPressed =>
      OudsCardScope.enabledOf(context) ? widget.onPressed : null;

  late FocusNode _focusNode;
  bool _isHovered = false;
  bool _isPressed = false;
  bool _isFocused = false;
  bool _isHighContrast = false;

  @override
  void initState() {
    super.initState();
    _focusNode = FocusNode();
    _focusNode.addListener(() {
      setState(() {
        _handleFocusChange(_focusNode.hasFocus);
      });
    });
  }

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
  void dispose() {
    _focusNode.dispose();
    super.dispose();
  }

  void _handleFocusChange(bool focus) {
    if (_onPressed == null) {
      _isFocused = false; // Ignore focus changes if disabled
    }
    setState(() => _isFocused = focus);
  }

  @override
  Widget build(BuildContext context) {
    final isDisabled = _onPressed == null;
    final interactionModelHover = OudsInheritedInteractionModel.of(
      context,
      InteractionAspect.hover,
    );
    final interactionModelPressed = OudsInheritedInteractionModel.of(
      context,
      InteractionAspect.pressed,
    );
    // The focus border is outside the skeleton layout.
    if (widget.skeleton || OudsSkeletonProvider.isEnabledOf(context)) {
      _isFocused = false;
    }
    final isHovered = interactionModelHover?.state.isHovered ?? false;
    final isPressed = interactionModelPressed?.state.isPressed ?? false;
    final chipStateDeterminer = OudsChipControlStateDeterminer(
      enabled: !isDisabled,
      isPressed: isPressed || _isPressed,
      isHovered: isHovered || _isHovered,
      isFocused: _isFocused,
    );
    final chipState = chipStateDeterminer.determineControlState();
    final chipBorderModifier = OudsChipControlBorderModifier(context);
    final chipTextColorModifier = OudsChipControlTextColorModifier(context);
    final chipIconColorModifier = OudsChipControlIconColorModifier(context);
    final chipBackgroundColorModifier = OudsChipControlBackgroundColorModifier(
      context,
    );

    return _buildSuggestionChip(
      context,
      chipBorderModifier,
      chipTextColorModifier,
      chipBackgroundColorModifier,
      chipIconColorModifier,
      chipState,
      isDisabled,
    );
  }

  Widget _buildSuggestionChip(
    BuildContext context,
    OudsChipControlBorderModifier chipBorderModifier,
    OudsChipControlTextColorModifier chipTextColorModifier,
    OudsChipControlBackgroundColorModifier chipBgColorModifier,
    OudsChipControlIconColorModifier chipIconColorModifier,
    OudsChipControlState chipState,
    bool isDisabled,
  ) {
    // The InkWell and semantics wrap the skeleton layout and must also
    // respond to the local or shared skeleton state.
    final isSkeletonVisible =
        widget.skeleton || OudsSkeletonProvider.isEnabledOf(context);
    final chipToken = OudsTheme.of(context).componentsTokens(context).chip;
    final borderTokens = OudsTheme.of(context).borderTokens;
    return Semantics(
      enabled: isSkeletonVisible ? null : !isDisabled,
      child: Material(
        color: Colors.transparent,
        child: Container(
          constraints: BoxConstraints(
            minHeight: chipToken.sizeMinHeightInteractiveArea,
          ),
          child: InkWell(
            onTap: isSkeletonVisible ? null : widget.onPressed,
            focusNode: _focusNode,
            canRequestFocus: !isDisabled && !isSkeletonVisible,
            splashColor: Colors.transparent,
            highlightColor: Colors.transparent,
            focusColor: Colors.transparent,
            hoverColor: Colors.transparent,
            onHover: (hovering) {
              setState(() {
                if (!isDisabled) {
                  _isHovered = hovering;
                }
              });
            },
            onHighlightChanged: (highlighted) {
              setState(() {
                if (!isDisabled) {
                  _isPressed = highlighted;
                }
              });
            },
            child: Stack(
              clipBehavior: Clip.none,
              alignment: Alignment.center,
              children: [
                // Border exterior
                if (_isFocused)
                  Positioned(
                    top: borderTokens.widthFocus / 2,
                    bottom: borderTokens.widthFocus / 2,
                    left: -borderTokens.widthFocus / 2,

                    /// to be changed to enhancement the focus.
                    right: -borderTokens.widthFocus / 2,

                    /// to be changed to enhancement the focus.
                    child: Container(
                      decoration: BoxDecoration(
                        border: OudsBorder().borderAll(
                          color: OudsTheme.of(context)
                              .colorScheme(context)
                              .borderFocus,
                          width: OudsTheme.of(context).borderTokens.widthFocus,
                        ),
                        borderRadius: BorderRadius.circular(
                          OudsTheme.of(context)
                                  .componentsTokens(context)
                                  .chip
                                  .borderRadius +
                              OudsTheme.of(context).borderTokens.widthFocus,
                        ),
                      ),
                    ),
                  ),
                // Border interior + content
                OudsSkeletonLayout(
                  visible: widget.skeleton,
                  hasSecurityMargin: false,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(
                      OudsTheme.of(context)
                          .componentsTokens(context)
                          .chip
                          .borderRadius,
                    ),
                  ),
                  content: (context) => Container(
                    decoration: BoxDecoration(
                      border: OudsBorder().borderAll(
                        color: _isFocused
                            ? OudsTheme.of(context)
                                  .colorScheme(context)
                                  .borderFocusInset
                            : Colors.transparent,
                        width: borderTokens.widthFocusInset,
                      ),
                      borderRadius: BorderRadius.circular(
                        OudsTheme.of(context)
                            .componentsTokens(context)
                            .chip
                            .borderRadius,
                      ),
                    ),
                    child: _buildLayout(
                      context,
                      chipBorderModifier,
                      chipIconColorModifier,
                      chipBgColorModifier,
                      chipTextColorModifier,
                      chipState,
                      isDisabled,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildLayout(
    BuildContext context,
    OudsChipControlBorderModifier chipBorderModifier,
    OudsChipControlIconColorModifier chipIconColorModifier,
    OudsChipControlBackgroundColorModifier chipBgColorModifier,
    OudsChipControlTextColorModifier chipTextColorModifier,
    OudsChipControlState chipState,
    bool isDisabled,
  ) {
    final chipBackgroundColorModifier = OudsChipControlBackgroundColorModifier(
      context,
    );

    switch (widget.layout) {
      case OudsChipLayout.iconOnly:
        return _buildChipIconOnly(
          context,
          chipBorderModifier,
          chipIconColorModifier,
          chipBgColorModifier,
          chipState,
          isDisabled,
        );
      case OudsChipLayout.iconAndText:
        return _buildChipIconAndText(
          context,
          chipBorderModifier,
          chipTextColorModifier,
          chipIconColorModifier,
          chipBgColorModifier,
          chipState,
          isDisabled,
        );
      case OudsChipLayout.textOnly:
        return _buildChipTextOnly(
          context,
          chipBorderModifier,
          chipTextColorModifier,
          chipBackgroundColorModifier,
          chipState,
          isDisabled,
        );
    }
  }

  Widget _buildChipIconOnly(
    BuildContext context,
    OudsChipControlBorderModifier chipBorderModifier,
    OudsChipControlIconColorModifier chipIconColorModifier,
    OudsChipControlBackgroundColorModifier chipBgColorModifier,
    OudsChipControlState chipState,
    bool isDisabled,
  ) {
    final chipToken = OudsTheme.of(context).componentsTokens(context).chip;
    final l10n = OudsLocalizations.of(context);
    final resolvedSemanticsLabel =
        widget.icon != null && widget.icon!.semanticsLabel != null
        ? widget.icon!.semanticsLabel
        : widget.contentDescription ?? l10n?.core_chip_chip_icon_a11y;

    return Semantics(
      label: resolvedSemanticsLabel,
      button: true,
      enabled: _onPressed != null,
      child: Stack(
        children: [
          // Draws the border behind the content without affecting layout size.
          // This allows the border (e.g. thickness or color) to change dynamically
          // without causing layout shifts or visual "jumps" in the UI.
          // Positioned.fill ensures the border exactly wraps the content's area
          Positioned.fill(
            child: Container(
              decoration: BoxDecoration(
                border: chipBorderModifier.getBorder(
                  chipState,
                  _isHighContrast,
                ),
                borderRadius: BorderRadius.circular(
                  OudsTheme.of(context)
                      .componentsTokens(context)
                      .chip
                      .borderRadius,
                ),
              ),
            ),
          ),
          // Content (e.g., Row with label)...
          ClipRRect(
            borderRadius: BorderRadius.circular(
              OudsTheme.of(context).componentsTokens(context).chip.borderRadius,
            ),
            child: Container(
              color: chipBgColorModifier.getBackgroundColor(chipState),
              width: chipToken.sizeMinWidth,
              padding: EdgeInsetsDirectional.symmetric(
                vertical: chipToken.spacePaddingBlockIconOnly,
                horizontal: chipToken.spacePaddingInlineIcon,
              ),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                mainAxisAlignment: MainAxisAlignment.center,
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  ExcludeSemantics(
                    child: _buildIcon(
                      context,
                      widget.avatar ?? widget.icon?.assetsName ?? "",
                      chipState,
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildChipIconAndText(
    BuildContext context,
    OudsChipControlBorderModifier chipBorderModifier,
    OudsChipControlTextColorModifier chipTextColorModifier,
    OudsChipControlIconColorModifier chipIconColorModifier,
    OudsChipControlBackgroundColorModifier chipBgColorModifier,
    OudsChipControlState chipState,
    bool isDisabled,
  ) {
    final chipToken = OudsTheme.of(context).componentsTokens(context).chip;

    return Semantics(
      button: true,
      enabled: _onPressed != null,
      child: Stack(
        children: [
          // Draws the border behind the content without affecting layout size.
          // This allows the border (e.g. thickness or color) to change dynamically
          // without causing layout shifts or visual "jumps" in the UI.
          // Positioned.fill ensures the border exactly wraps the content's area
          Positioned.fill(
            child: Container(
              decoration: BoxDecoration(
                border: chipBorderModifier.getBorder(
                  chipState,
                  _isHighContrast,
                ),
                borderRadius: BorderRadius.circular(
                  OudsTheme.of(context)
                      .componentsTokens(context)
                      .chip
                      .borderRadius,
                ),
              ),
            ),
          ),
          // Content (e.g., Row with icon and label)...
          ClipRRect(
            borderRadius: BorderRadius.circular(
              OudsTheme.of(context).componentsTokens(context).chip.borderRadius,
            ),
            child: Container(
              color: chipBgColorModifier.getBackgroundColor(chipState),
              padding: EdgeInsetsDirectional.only(
                top: chipToken.spacePaddingBlock,
                bottom: chipToken.spacePaddingBlock,
                start: chipToken.spacePaddingInlineIcon,
                end: chipToken.spacePaddingInlineIconNone,
              ),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                mainAxisAlignment: MainAxisAlignment.center,
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  ExcludeSemantics(
                    child: _buildIcon(
                      context,
                      widget.avatar ?? widget.icon?.assetsName ?? "",
                      chipState,
                    ),
                  ),
                  SizedBox(width: chipToken.spaceColumnGapIcon),
                  Flexible(
                    child: Text(
                      widget.label ?? "",
                      textAlign: TextAlign.start,
                      style: OudsTheme.of(context).typographyTokens
                          .typeLabelModerateMedium(context)
                          .copyWith(
                            color: chipTextColorModifier.getTextColor(
                              chipState,
                              _isHighContrast,
                            ),
                          ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildChipTextOnly(
    BuildContext context,
    OudsChipControlBorderModifier chipBorderModifier,
    OudsChipControlTextColorModifier chipTextColorModifier,
    OudsChipControlBackgroundColorModifier chipBgColorModifier,
    OudsChipControlState chipState,
    bool isDisabled,
  ) {
    final chipToken = OudsTheme.of(context).componentsTokens(context).chip;

    return Semantics(
      button: true,
      enabled: _onPressed != null,
      child: Stack(
        children: [
          // Draws the border behind the content without affecting layout size.
          // This allows the border (e.g. thickness or color) to change dynamically
          // without causing layout shifts or visual "jumps" in the UI.
          // Positioned.fill ensures the border exactly wraps the content's area
          Positioned.fill(
            child: Container(
              decoration: BoxDecoration(
                border: chipBorderModifier.getBorder(
                  chipState,
                  _isHighContrast,
                ),
                borderRadius: BorderRadius.circular(
                  OudsTheme.of(context)
                      .componentsTokens(context)
                      .chip
                      .borderRadius,
                ),
              ),
            ),
          ),
          // Content (e.g., Row with label)...
          ClipRRect(
            borderRadius: BorderRadius.circular(
              OudsTheme.of(context).componentsTokens(context).chip.borderRadius,
            ),
            child: Container(
              color: chipBgColorModifier.getBackgroundColor(chipState),
              padding: EdgeInsetsDirectional.symmetric(
                vertical: chipToken.spacePaddingBlock,
                horizontal: chipToken.spacePaddingInlineIconNone,
              ),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                mainAxisAlignment: MainAxisAlignment.center,
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  Flexible(
                    child: Text(
                      widget.label ?? "",
                      textAlign: TextAlign.start,
                      style: OudsTheme.of(context).typographyTokens
                          .typeLabelModerateMedium(context)
                          .copyWith(
                            color: chipTextColorModifier.getTextColor(
                              chipState,
                              _isHighContrast,
                            ),
                          ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  /// Constructs and returns an SVG icon widget, styled according to the current control state and theme,
  /// with appropriate size and color filtering.
  Widget _buildIcon(
    BuildContext context,
    String assetName,
    OudsChipControlState controlItemState,
  ) {
    final controlIconModifier = OudsChipControlIconColorModifier(context);
    final sizeIcon = OudsTheme.of(context)
        .componentsTokens(context)
        .chip
        .sizeIcon;

    final isTinted = widget.icon != null && widget.icon!.tinted;

    return Container(
      color: isTinted ? null : widget.icon?.backgroundColor,
      child: SvgPicture.asset(
        matchTextDirection: true,
        assetName,
        fit: BoxFit.contain,
        width: sizeIcon,
        height: sizeIcon,
        colorFilter: isTinted
            ? ColorFilter.mode(
                controlIconModifier.getIconColor(
                  controlItemState,
                  _isHighContrast,
                ),
                BlendMode.srcIn,
              )
            : null,
      ),
    );
  }
}
