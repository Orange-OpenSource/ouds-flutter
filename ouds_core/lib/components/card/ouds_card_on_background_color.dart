// Software Name: OUDS Flutter
// SPDX-FileCopyrightText: Copyright (c) Orange SA
// SPDX-License-Identifier: MIT
//
// This software is distributed under the MIT license,
// the text of which is available at https://opensource.org/license/MIT/
// or see the "LICENSE" file for more details.

/// {@category Card}
library;

import 'package:flutter/widgets.dart';
import 'package:ouds_theme_contract/ouds_theme.dart';

/// Represents the possible background colors on which an elevated [OudsCard]
/// can be displayed.
///
/// ```dart
/// final color = OudsCardOnBackgroundColor.backgroundSecondary.getValue(context);
/// ```
enum OudsCardOnBackgroundColor {
  /// Uses the nearest `OudsColoredBox`, `OudsModalBottomSheet`, or
  /// `OudsBottomSheetScaffold` background, or the primary background when
  /// displayed elsewhere.
  defaultColor,

  /// The theme's primary background.
  backgroundPrimary,

  /// The theme's secondary background.
  backgroundSecondary,

  /// The theme's tertiary background.
  backgroundTertiary,

  /// The theme's low inverse background.
  backgroundInverseLow,

  /// The theme's high inverse background.
  backgroundInverseHigh,

  /// The theme's modal sheet overlay.
  overlayModalSheet;

  /// Resolves this background against the current theme and widget context.
  ///
  /// When the nearest scope was provided for this same background, its color is
  /// returned as is: it was painted before any theme mode switch, whereas
  /// resolving the token here could use the switched mode and differ.
  Color getValue(BuildContext context) {
    final colors = OudsTheme.of(context).colorScheme(context);
    final scope = OudsCardOnBackgroundColorScope._of(context);
    final scopeColor = scope?.color;
    if (this == OudsCardOnBackgroundColor.defaultColor) {
      return scopeColor ?? colors.bgPrimary;
    }
    if (scopeColor != null && scope?.background == this) return scopeColor;
    return switch (this) {
      OudsCardOnBackgroundColor.defaultColor => colors.bgPrimary,
      OudsCardOnBackgroundColor.backgroundPrimary => colors.bgPrimary,
      OudsCardOnBackgroundColor.backgroundSecondary => colors.bgSecondary,
      OudsCardOnBackgroundColor.backgroundTertiary => colors.bgTertiary,
      OudsCardOnBackgroundColor.backgroundInverseLow => colors.bgInverseLow,
      OudsCardOnBackgroundColor.backgroundInverseHigh => colors.bgInverseHigh,
      OudsCardOnBackgroundColor.overlayModalSheet => colors.overlayModal,
    };
  }
}

/// Supplies a background color (resolved before any theme tweak) to descendants using [OudsCardOnBackgroundColor.defaultColor].
///
/// `OudsColoredBox`, `OudsModalBottomSheet`, and `OudsBottomSheetScaffold`
/// provide this scope automatically. Other containers can provide it explicitly.
///
/// ```dart
/// OudsCardOnBackgroundColorScope(
///   color: OudsTheme.of(context).colorScheme(context).bgSecondary,
///   child: child,
/// )
/// ```
class OudsCardOnBackgroundColorScope extends InheritedWidget {
  /// Creates a scope for the background behind descendant cards.
  const OudsCardOnBackgroundColorScope({
    super.key,
    required this.color,
    this.background,
    required super.child,
  });

  /// The background kind [color] corresponds to, if any.
  final OudsCardOnBackgroundColor? background;

  /// The actual background color, or null when the surface is not a background
  /// cards can sit on (the card then falls back to the primary background).
  final Color? color;

  /// Returns the nearest supplied background, if any.
  static Color? maybeOf(BuildContext context) => _of(context)?.color;

  static OudsCardOnBackgroundColorScope? _of(BuildContext context) => context
      .dependOnInheritedWidgetOfExactType<OudsCardOnBackgroundColorScope>();

  @override
  bool updateShouldNotify(OudsCardOnBackgroundColorScope oldWidget) =>
      color != oldWidget.color || background != oldWidget.background;
}
