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

/// @nodoc
library;

import 'package:material_ui/material_ui.dart';
import 'package:ouds_core/components/button/ouds_button.dart';
import 'package:ouds_core/components/card/internal/ouds_card_on_background_color.dart';
import 'package:ouds_core/theme/ouds_theme_tweak.dart';
import 'package:ouds_theme_contract/ouds_theme.dart';

///
/// An OUDS colored box is a [Box] where content color is automatically adjusted to maximize the contrast with the chosen background [color].
///
/// Moreover, the colors of several OUDS components are also automatically adjusted.
/// Some tokens associated with these specific colors can be customized and are identified with the `Mono` suffix (for instance [OudsButtonTokens.colorBgDefaultEnabledMono]).
/// Content of inverse-low colors is forced to dark mode and content of
/// inverse-high colors is switched to the opposite theme mode.
/// Descendant elevated cards using `OudsCardOnBackgroundColor.defaultColor`
/// automatically resolve this box's background color when it is a background
/// or overlay color.
///
/// [color] The background color of the colored box.
/// [child] content The content of this colored box.
///
///
/// ## Yo can use [OudsColoredBox] with [OudsButton] like this
///
///
/// ```dart
/// OudsColoredBox(
///       color: OudsColoredBoxColor.brandPrimary
///       child: OudsButton(
///         label: "Label",
///         onPressed: () {}
///       ),
///     );
/// ```
///
///
class OudsColoredBox extends StatelessWidget {
  final Widget child;
  final OudsColoredBoxColor? color;

  const OudsColoredBox({required this.child, this.color, super.key});

  @override
  Widget build(BuildContext context) {
    // Resolved before the tweak so it matches the painted background.
    final backgroundColor = color?.getValue(context);
    final tweak = color?._tweak;
    final content = tweak == null
        ? child
        : OudsThemeTweak(tweak: tweak, child: child);
    final box = Container(
      width: double.infinity,
      color: backgroundColor,
      child: Padding(
        padding: EdgeInsetsDirectional.symmetric(
          vertical: OudsTheme.of(context).spaceScheme(context).fixedMedium,
          horizontal: OudsTheme.of(context).gridScheme(context).margin,
        ),
        child: Center(child: content),
      ),
    );
    final boxColor = color;
    if (boxColor == null) return box;
    final cardBackground = boxColor._cardBackground;
    return OudsCardOnBackgroundColorScope(
      color: cardBackground == null ? null : backgroundColor,
      background: cardBackground,
      child: box,
    );
  }
}

///Represents the possible background colors of an [OudsColoredBox].
enum OudsColoredBoxColor {
  backgroundInverseHigh,
  backgroundInverseLow,
  backgroundPrimary,
  backgroundSecondary,
  backgroundTertiary,
  brandPrimary,
  brandSecondary,
  brandTertiary,
  overlayDropdown,
  overlayModal,
  overlayTooltip,
  statusAccentEmphasized,
  statusAccentMuted,
  statusInfoEmphasized,
  statusInfoMuted,
  statusNegativeEmphasized,
  statusNegativeMuted,
  statusNeutralEmphasized,
  statusNeutralMuted,
  statusPositiveEmphasized,
  statusPositiveMuted,
  statusWarningEmphasized,
  statusWarningMuted,
  surfaceInverseHigh,
  surfaceInverseLow,
  surfacePrimary,
  surfaceSecondary,
  surfaceTertiary;

  /// The theme mode applied to the content displayed on this color, if any.
  OudsThemeTweakType? get _tweak => switch (this) {
    backgroundInverseLow || surfaceInverseLow => OudsThemeTweakType.forceDark,
    backgroundInverseHigh || surfaceInverseHigh => OudsThemeTweakType.invert,
    _ => null,
  };

  /// The card background matching this color, null when cards cannot be
  /// displayed on it.
  OudsCardOnBackgroundColor? get _cardBackground => switch (this) {
    backgroundInverseHigh => OudsCardOnBackgroundColor.backgroundInverseHigh,
    backgroundInverseLow => OudsCardOnBackgroundColor.backgroundInverseLow,
    backgroundPrimary => OudsCardOnBackgroundColor.backgroundPrimary,
    backgroundSecondary => OudsCardOnBackgroundColor.backgroundSecondary,
    backgroundTertiary => OudsCardOnBackgroundColor.backgroundTertiary,
    overlayModal => OudsCardOnBackgroundColor.overlayModalSheet,
    _ => null,
  };

  Color getValue(BuildContext context) {
    final theme = OudsTheme.of(context);

    switch (this) {
      case OudsColoredBoxColor.brandPrimary:
        return theme.colorScheme(context).surfaceBrandPrimary;
      case OudsColoredBoxColor.statusAccentEmphasized:
        return theme.colorScheme(context).surfaceStatusAccentEmphasized;
      case OudsColoredBoxColor.statusAccentMuted:
        return theme.colorScheme(context).surfaceStatusAccentMuted;
      case OudsColoredBoxColor.statusInfoEmphasized:
        return theme.colorScheme(context).surfaceStatusInfoEmphasized;
      case OudsColoredBoxColor.statusInfoMuted:
        return theme.colorScheme(context).surfaceStatusInfoMuted;
      case OudsColoredBoxColor.statusNegativeEmphasized:
        return theme.colorScheme(context).surfaceStatusNegativeEmphasized;
      case OudsColoredBoxColor.statusNegativeMuted:
        return theme.colorScheme(context).surfaceStatusNegativeMuted;
      case OudsColoredBoxColor.statusNeutralEmphasized:
        return theme.colorScheme(context).repositoryNeutralEmphasizedHigh;
      case OudsColoredBoxColor.statusNeutralMuted:
        return theme.colorScheme(context).surfaceSecondary;
      case OudsColoredBoxColor.statusPositiveEmphasized:
        return theme.colorScheme(context).surfaceStatusPositiveEmphasized;
      case OudsColoredBoxColor.statusPositiveMuted:
        return theme.colorScheme(context).surfaceStatusPositiveMuted;
      case OudsColoredBoxColor.statusWarningEmphasized:
        return theme.colorScheme(context).surfaceStatusWarningEmphasized;
      case OudsColoredBoxColor.statusWarningMuted:
        return theme.colorScheme(context).surfaceStatusWarningMuted;
      case OudsColoredBoxColor.backgroundInverseHigh:
        return theme.colorScheme(context).bgInverseHigh;
      case OudsColoredBoxColor.backgroundInverseLow:
        return theme.colorScheme(context).bgInverseLow;
      case OudsColoredBoxColor.backgroundPrimary:
        return theme.colorScheme(context).bgPrimary;
      case OudsColoredBoxColor.backgroundSecondary:
        return theme.colorScheme(context).bgSecondary;
      case OudsColoredBoxColor.backgroundTertiary:
        return theme.colorScheme(context).bgTertiary;
      case OudsColoredBoxColor.brandSecondary:
        return theme.colorScheme(context).surfaceBrandSecondary;
      case OudsColoredBoxColor.brandTertiary:
        return theme.colorScheme(context).surfaceBrandTertiary;
      case OudsColoredBoxColor.overlayDropdown:
        return theme.colorScheme(context).overlayDropdown;
      case OudsColoredBoxColor.overlayModal:
        return theme.colorScheme(context).overlayModal;
      case OudsColoredBoxColor.overlayTooltip:
        return theme.colorScheme(context).overlayTooltip;
      case OudsColoredBoxColor.surfaceInverseHigh:
        return theme.colorScheme(context).surfaceInverseHigh;
      case OudsColoredBoxColor.surfaceInverseLow:
        return theme.colorScheme(context).surfaceInverseLow;
      case OudsColoredBoxColor.surfacePrimary:
        return theme.colorScheme(context).surfacePrimary;
      case OudsColoredBoxColor.surfaceSecondary:
        return theme.colorScheme(context).surfaceSecondary;
      case OudsColoredBoxColor.surfaceTertiary:
        return theme.colorScheme(context).surfaceTertiary;
    }
  }
}
