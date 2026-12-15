//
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
///@nodoc
library;

import 'package:material_ui/material_ui.dart';
import 'package:ouds_core/components/card/internal/ouds_card_on_background_color.dart';
import 'package:ouds_core/components/card/internal/ouds_card_style.dart';
import 'package:ouds_theme_contract/config/ouds_theme_config_model.dart';
import 'package:ouds_theme_contract/ouds_theme.dart';

/// Handles card surface colors.
class OudsCardModifier {
  final BuildContext context;

  OudsCardModifier(this.context);

  /// Returns border and overlay colors in interaction-state priority order.
  ({Color? borderColor, Color? overlayColor}) getInteractionColors({
    required OudsCardStyle style,
    required bool enabled,
    required bool loading,
    required bool pressed,
    required bool focused,
    required bool hovered,
    required bool backgroundColor,
  }) {
    final colors = OudsTheme.of(context).colorScheme(context);
    if (style == OudsCardStyle.outlined) {
      return (
        borderColor: !enabled
            ? colors.actionDisabled
            : loading
            ? colors.actionLoading
            : pressed
            ? colors.actionPressed
            : focused
            ? colors.actionFocus
            : hovered
            ? colors.actionHover
            : colors.borderDefault,
        overlayColor: null,
      );
    }
    if (style == OudsCardStyle.elevated) {
      return (
        borderColor: null,
        overlayColor: !enabled
            ? null
            : loading
            ? colors.actionSupportLoading
            : pressed
            ? colors.actionSupportPressed
            : focused
            ? colors.actionSupportFocus
            : hovered
            ? colors.actionSupportHover
            : null,
      );
    }
    return (
      borderColor: null,
      overlayColor: !enabled
          ? colors.actionSupportDisabled
          : loading
          ? colors.actionSupportLoading
          : pressed
          ? colors.actionSupportPressed
          : focused
          ? colors.actionSupportFocus
          : hovered
          ? colors.actionSupportHover
          : backgroundColor
          ? colors.actionSupportEnabled
          : null,
    );
  }

  /// Returns the background color based on the card.
  Color? getBackgroundColor(
    OudsCardStyle style,
    bool enabled,
    bool alternativeBackground,
    OudsCardOnBackgroundColor? onBackgroundColor,
  ) {
    if (style == OudsCardStyle.elevated) {
      final theme = OudsTheme.of(context);
      final colors = theme.colorScheme(context);
      final cardTokens = theme.componentsTokens(context).card;
      final cardColor = alternativeBackground
          ? enabled
                ? colors.actionSupportEnabled
                : colors.actionSupportDisabled
          : enabled
          ? cardTokens.colorBgElevatedEnabled
          : cardTokens.colorBgElevatedDisabled;
      final backgroundColor =
          (onBackgroundColor ?? OudsCardOnBackgroundColor.defaultColor)
              .getValue(context);

      // Blend translucent elevated colors onto the actual background.
      // This keeps the surface opaque so elevated shadows stay outside it.
      return Color.alphaBlend(cardColor, backgroundColor);
    }
    return Colors.transparent;
  }

  /// Static method to get the border radius for an action card in focus state based on the border parameter.
  /// Returns a [BorderRadius] object with the appropriate radius value.
  static BorderRadius getBorderRadiusFocus(BuildContext context) {
    final card = OudsTheme.of(context).componentsTokens(context).card;
    final cardRounded =
        OudsThemeConfigModel.of(context)?.card?.rounded ?? false;
    switch (cardRounded) {
      case true:
        return BorderRadius.circular(
          card.borderRadiusRounded +
              (OudsTheme.of(context).borderTokens.widthFocus / 1.2),
        );
      case false:
        return BorderRadius.circular(card.borderRadiusDefault);
    }
  }
}
