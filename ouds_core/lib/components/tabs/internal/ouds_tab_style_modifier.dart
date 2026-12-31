/*
 * // Software Name: OUDS Flutter
 * // SPDX-FileCopyrightText: Copyright (c) Orange SA
 * // SPDX-License-Identifier: MIT
 * //
 * // This software is distributed under the MIT license,
 * // the text of which is available at https://opensource.org/license/MIT/
 * // or see the "LICENSE" file for more details.
 * //
 * // Software description: Flutter library of reusable graphical components
 * //
 */
/// @nodoc
library;

import 'package:flutter_svg/svg.dart';
import 'package:material_ui/material_ui.dart';
import 'package:ouds_core/components/common/ouds_icon.dart';
import 'package:ouds_theme_contract/ouds_theme.dart';

/// Style modifier for [OudsTab] computing content colors, indicator colors,
/// and interaction background states based on the active OUDS theme.
class OudsTabStyleModifier {
  const OudsTabStyleModifier._();

  /// Computes the background color for a line tab based on its state.
  static Color getBackgroundColor(
    BuildContext context,
    bool selected,
    bool enabled,
    bool isHovered,
    bool isPressed,
    bool isFocused,
  ) {
    final lineTabsTokens = OudsTheme.of(context)
        .componentsTokens(context)
        .lineTabs;

    if (selected) {
      if (!enabled) {
        return lineTabsTokens.colorBgSelectedDisabled;
      }
      if (isFocused) {
        return lineTabsTokens.colorBgSelectedFocus;
      }
      if (isHovered) {
        return lineTabsTokens.colorBgSelectedHover;
      }
      if (isPressed) {
        return lineTabsTokens.colorBgSelectedPressed;
      }
      //enabled
      return lineTabsTokens.colorBgSelectedEnabled;
    } else {
      if (isFocused) {
        return lineTabsTokens.colorBgUnselectedFocus;
      }
      if (isHovered) {
        return lineTabsTokens.colorBgUnselectedHover;
      }
      if (isPressed) {
        return lineTabsTokens.colorBgUnselectedPressed;
      }
    }
    return Colors.transparent;
  }

  /// Computes the background color for a contained tab based on its state.
  static Color getContainedBackgroundColor(
    BuildContext context,
    bool selected,
    bool enabled,
    bool isHovered,
    bool isPressed,
    bool isFocused,
  ) {
    final lineTabsTokens = OudsTheme.of(context)
        .componentsTokens(context)
        .lineTabs; // TODO when containedTabs tokens will be available

    if (selected) {
      if (!enabled) {
        return lineTabsTokens.colorBgSelectedDisabled;
      }
      if (isFocused) {
        return lineTabsTokens.colorBgSelectedFocus;
      }
      if (isHovered) {
        return lineTabsTokens.colorBgSelectedHover;
      }
      if (isPressed) {
        return lineTabsTokens.colorBgSelectedPressed;
      }
      //enabled
      return lineTabsTokens.colorBgSelectedEnabled;
    } else {
      if (isFocused) {
        return lineTabsTokens.colorBgUnselectedFocus;
      }
      if (isHovered) {
        return lineTabsTokens.colorBgUnselectedHover;
      }
      if (isPressed) {
        return lineTabsTokens.colorBgUnselectedPressed;
      }
    }
    return Colors.transparent;
  }

  /// Computes the description text color for a tab state.
  static Color getDescriptionColor({
    required BuildContext context,
    required bool selected,
    required bool enabled,
    required bool isPressed,
  }) {
    final theme = OudsTheme.of(context);
    final lineTabsTokens = theme.componentsTokens(context).lineTabs;
    final colors = theme.colorScheme(context);

    if (isPressed) {
      return lineTabsTokens.colorContentSelectedPressed;
    }
    if (!enabled) {
      return colors.actionDisabled;
    }

    if (!selected) {
      return lineTabsTokens.colorContentUnselectedEnabledDescription;
    }

    return lineTabsTokens.colorContentSelectedEnabledDescription;
  }

  /// Computes the content (texts & icon) color for a tabs state.
  static Color getContentColor({
    required BuildContext context,
    required bool selected,
    required bool enabled,
    required bool isHovered,
    required bool isPressed,
    required bool isFocused,
  }) {
    final theme = OudsTheme.of(context);
    final lineTabsTokens = theme.componentsTokens(context).lineTabs;
    final colors = theme.colorScheme(context);

    if (!enabled) {
      return colors.actionDisabled;
    }

    if (selected) {
      if (isPressed) {
        return lineTabsTokens.colorContentSelectedPressed;
      }
      if (isHovered) {
        return lineTabsTokens.colorContentSelectedHover;
      }
      if (isFocused) {
        return lineTabsTokens.colorContentSelectedFocus;
      }
      return lineTabsTokens.colorContentSelectedEnabled;
    }

    //unselected
    if (isPressed) {
      return lineTabsTokens.colorContentUnselectedPressed;
    }
    if (isHovered) {
      return lineTabsTokens.colorContentUnselectedHover;
    }
    if (isFocused) {
      return lineTabsTokens.colorContentUnselectedFocus;
    }
    return lineTabsTokens.colorContentUnselectedEnabled;
  }

  /// Computes the content (texts & icon) color for a contained tabs state.
  static Color getContainedContentColor({
    required BuildContext context,
    required bool selected,
    required bool enabled,
    required bool isHovered,
    required bool isPressed,
    required bool isFocused,
  }) {
    final theme = OudsTheme.of(context);
    final lineTabsTokens = theme
        .componentsTokens(context)
        .lineTabs; // TODO need contained tabs tokens
    final colors = theme.colorScheme(context);

    if (!enabled) {
      return colors.actionDisabled;
    }

    if (selected) {
      if (isPressed) {
        return lineTabsTokens.colorContentSelectedPressed;
      }
      if (isHovered) {
        return lineTabsTokens.colorContentSelectedHover;
      }
      if (isFocused) {
        return lineTabsTokens.colorContentSelectedFocus;
      }
      return lineTabsTokens.colorContentSelectedEnabled;
    }

    //unselected
    if (isPressed) {
      return lineTabsTokens.colorContentUnselectedPressed;
    }
    if (isHovered) {
      return lineTabsTokens.colorContentUnselectedHover;
    }
    if (isFocused) {
      return lineTabsTokens.colorContentUnselectedFocus;
    }
    return lineTabsTokens.colorContentUnselectedEnabled;
  }

  /// Computes the underline indicator color for a selected line tabs.
  static Color getUnderlineColor({
    required BuildContext context,
    required bool selected,
    required bool enabled,
    required bool isHovered,
    required bool isPressed,
    required bool isFocused,
  }) {
    final theme = OudsTheme.of(context);
    final colors = theme.colorScheme(context);

    if (isPressed) {
      return colors.borderBrandPrimary;
    }
    if (isFocused) {
      return colors.actionFocus;
    }
    if (!selected && isHovered) {
      return colors.actionHover;
    }
    if (!selected) {
      return Colors.transparent;
    }
    if (!enabled) {
      return colors.contentDisabled;
    }
    if (isHovered) {
      return colors.actionHover;
    }
    return colors.borderBrandPrimary;
  }

  /// Computes the separator indicator color for a line tabs.
  static Color getSeparatorColor({
    required BuildContext context,
    required bool selected,
  }) {
    final theme = OudsTheme.of(context);
    final colorTokens = theme.colorScheme(context);

    if (selected) {
      return colorTokens.bgPrimary;
    }
    return Colors.transparent;
  }

  /// Computes the hover/pressed overlay color for a tabs.
  static Color getOverlayColor({
    required BuildContext context,
    required bool enabled,
    required bool isHovered,
    required bool isPressed,
  }) {
    final theme = OudsTheme.of(context);
    final colors = theme.colorScheme(context);

    if (!enabled) {
      return Colors.transparent;
    }
    if (isPressed) {
      return colors.actionPressed;
    }
    if (isHovered) {
      return colors.actionHover;
    }
    return Colors.transparent;
  }

  /// Computes padding around tabs content based on layout type and space tokens.
  static EdgeInsets getPadding({
    required BuildContext context,
    required bool isTopAsset,
  }) {
    final spaces = OudsTheme.of(context).spaceScheme(context);
    final topBottomPadding = isTopAsset
        ? spaces.fixedMedium
        : spaces.fixedSmall;
    final inlinePadding = spaces.fixedMedium;

    return EdgeInsets.symmetric(
      horizontal: inlinePadding,
      vertical: topBottomPadding,
    );
  }

  /// Builds and returns the icon widget with proper tinting and dimensions.
  static Widget getIcon(
    BuildContext context,
    OudsIcon icon, {
    required bool tinted,
    required Color contentColor,
  }) {
    final iconSize = OudsTheme.of(context)
        .sizeScheme(context)
        .iconWithBodyMediumSizeLarge;
    return Container(
      color: !tinted && icon.backgroundColor != null
          ? icon.backgroundColor
          : null,
      child: SvgPicture.asset(
        excludeFromSemantics: true,
        icon.assetsName,
        matchTextDirection: true,
        fit: BoxFit.contain,
        width: iconSize,
        height: iconSize,
        colorFilter: tinted
            ? ColorFilter.mode(contentColor, BlendMode.srcIn)
            : null,
      ),
    );
  }

  /// Computes the border radius geometry for the line tab indicator.
  static BorderRadiusGeometry getLineTabIndicatorBorderRadius(
    BuildContext context,
  ) {
    final lineTabs = OudsTheme.of(context).componentsTokens(context).lineTabs;
    return BorderRadius.only(
      topLeft: Radius.circular(lineTabs.borderRadiusTopCurrentIndicator),
      topRight: Radius.circular(lineTabs.borderRadiusTopCurrentIndicator),
      bottomRight: Radius.circular(lineTabs.borderRadiusBottomCurrentIndicator),
      bottomLeft: Radius.circular(lineTabs.borderRadiusBottomCurrentIndicator),
    );
  }

  /// Computes the border radius geometry for a line tab.
  static BorderRadiusGeometry getLineTabBorderRadius(BuildContext context) {
    final lineTabs = OudsTheme.of(context).componentsTokens(context).lineTabs;
    return BorderRadius.only(
      topLeft: Radius.circular(lineTabs.borderRadiusTopTab),
      topRight: Radius.circular(lineTabs.borderRadiusTopTab),
      bottomRight: Radius.circular(lineTabs.borderRadiusBottomTab),
      bottomLeft: Radius.circular(lineTabs.borderRadiusBottomTab),
    );
  }

  /// Computes the border radius geometry for a contained tab.
  static BorderRadiusGeometry getContainedTabBorderRadius(
    BuildContext context,
  ) {
    //TODO contained tabs
    final lineTabs = OudsTheme.of(context).componentsTokens(context).lineTabs;
    return BorderRadius.only(
      topLeft: Radius.circular(lineTabs.borderRadiusTopTab),
      topRight: Radius.circular(lineTabs.borderRadiusTopTab),
      bottomRight: Radius.circular(lineTabs.borderRadiusBottomTab),
      bottomLeft: Radius.circular(lineTabs.borderRadiusBottomTab),
    );
  }
}
