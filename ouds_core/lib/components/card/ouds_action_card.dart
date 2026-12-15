// Software Name: OUDS Flutter
// SPDX-FileCopyrightText: Copyright (c) Orange SA
// SPDX-License-Identifier: MIT
//
// This software is distributed under the MIT license,
// the text of which is available at https://opensource.org/license/MIT/
// or see the "LICENSE" file for more details.

/// {@category Card}
library;

import 'package:material_ui/material_ui.dart';
import 'package:ouds_core/components/card/internal/ouds_card_on_background_color.dart';
import 'package:ouds_core/components/card/internal/ouds_card_style.dart';
import 'package:ouds_core/components/card/internal/ouds_card_surface.dart';
import 'package:ouds_core/components/skeleton/ouds_skeleton.dart';

export 'package:ouds_core/components/card/internal/ouds_card_style.dart';

/// Replaces an action card's content with an indeterminate circular progress
/// indicator.
///
/// ```dart
/// OudsActionCard.elevated(
///   semanticsLabel: 'Activate your eSIM',
///   onPressed: () {},
///   loader: OudsCardLoader(),
///   child: Text('Activate eSIM'),
/// )
/// ```
class OudsCardLoader {
  /// Creates an indeterminate card loading indicator.
  const OudsCardLoader();
}

///
/// [OUDS Action Card design guidelines](https://r.orange.fr/r/S-ouds-doc-action-card)
///
/// **Reference design version: 1.0.0.**
///
/// An action card groups related information in an interactive surface and
/// performs one primary action or navigates to a destination. Interactive
/// controls in [child], such as buttons and links, remain independently usable.
///
/// The card must have a meaningful accessible name that clearly communicates
/// its purpose without unnecessarily repeating all the content displayed
/// within the slot.
///
/// A null [onPressed] or false [enabled] disables the card. A [loader] replaces
/// content without changing layout and temporarily prevents activation.
/// Corner rounding is shared with content cards through
/// `OudsThemeConfigModel(card: OudsCardConfig(rounded: true), child: ...)`.
///
/// Use [OudsActionCard.elevated], [OudsActionCard.filled] or
/// [OudsActionCard.outlined] to choose the surface treatment.
///
/// ```dart
/// OudsActionCard.elevated(
///   semanticsLabel: 'View your mobile plan',
///   onPressed: () {},
///   child: Text('200 GB plan'),
/// )
///
/// OudsActionCard.filled(
///   semanticsLabel: 'View your mobile plan',
///   onPressed: () {},
///   child: Text('200 GB plan'),
/// )
///
/// OudsActionCard.outlined(
///   semanticsLabel: 'View your mobile plan',
///   onPressed: () {},
///   child: Text('200 GB plan'),
/// )
/// ```
class OudsActionCard extends StatelessWidget {
  /// Creates an elevated single-action card.
  const OudsActionCard.elevated({
    super.key,
    required this.semanticsLabel,
    required this.onPressed,
    required this.child,
    this.enabled = true,
    this.onBackgroundColor,
    this.alternativeBackground = false,
    this.divider = false,
    this.loader,
    this.skeleton,
  }) : _style = OudsCardStyle.elevated,
       backgroundColor = true,
       assert(semanticsLabel != '');

  /// Creates a filled single-action card.
  const OudsActionCard.filled({
    super.key,
    required this.semanticsLabel,
    required this.onPressed,
    required this.child,
    this.enabled = true,
    this.backgroundColor = true,
    this.divider = false,
    this.loader,
    this.skeleton,
  }) : _style = OudsCardStyle.filled,
       onBackgroundColor = null,
       alternativeBackground = false,
       assert(semanticsLabel != '');

  /// Creates an outlined single-action card.
  const OudsActionCard.outlined({
    super.key,
    required this.semanticsLabel,
    required this.onPressed,
    required this.child,
    this.enabled = true,
    this.backgroundColor = true,
    this.divider = false,
    this.loader,
    this.skeleton,
  }) : _style = OudsCardStyle.outlined,
       onBackgroundColor = null,
       alternativeBackground = false,
       assert(semanticsLabel != '');

  /// A concise, localized accessible name describing the card's action.
  final String semanticsLabel;

  /// The primary action; null disables the card.
  final VoidCallback? onPressed;

  /// Presentation-only content with caller-defined layout and padding.
  final Widget child;

  final OudsCardStyle _style;

  /// Whether the primary action is available.
  final bool enabled;

  /// Whether to show the background of filled cards.
  ///
  /// Ignored by outlined cards, whose background is always transparent, and by
  /// elevated cards, which always have one.
  final bool backgroundColor;

  /// Whether filled cards have a bottom divider. Ignored for other styles.
  final bool divider;

  /// Replaces the content while an operation is in progress.
  final OudsCardLoader? loader;

  /// A placeholder displayed instead of the card while content is loading.
  final OudsSkeleton? skeleton;

  /// The background color on which the elevated card is displayed among [OudsCardOnBackgroundColor].
  final OudsCardOnBackgroundColor? onBackgroundColor;

  /// Controls the display of the alternative color background which provide a different visual appearance. Defaults to `false`.
  final bool alternativeBackground;

  @override
  Widget build(BuildContext context) => OudsCardSurface(
    semanticsLabel: semanticsLabel,
    actionable: true,
    onPressed: onPressed,
    style: _style,
    onBackgroundColor: onBackgroundColor,
    enabled: enabled,
    backgroundColor: backgroundColor,
    divider: divider,
    loader: loader,
    skeleton: skeleton,
    alternativeBackground: alternativeBackground,
    child: child,
  );
}
