// Software Name: OUDS Flutter
// SPDX-FileCopyrightText: Copyright (c) Orange SA
// SPDX-License-Identifier: MIT
//
// This software is distributed under the MIT license,
// the text of which is available at https://opensource.org/license/MIT/
// or see the "LICENSE" file for more details.

/// @nodoc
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
  Color getValue(BuildContext context) {
    final colors = OudsTheme.of(context).colorScheme(context);
    return switch (this) {
      OudsCardOnBackgroundColor.defaultColor =>
        OudsCardOnBackgroundColorScope.maybeOf(context) ?? colors.bgPrimary,
      OudsCardOnBackgroundColor.backgroundPrimary => colors.bgPrimary,
      OudsCardOnBackgroundColor.backgroundSecondary => colors.bgSecondary,
      OudsCardOnBackgroundColor.backgroundTertiary => colors.bgTertiary,
      OudsCardOnBackgroundColor.backgroundInverseLow => colors.bgInverseLow,
      OudsCardOnBackgroundColor.backgroundInverseHigh => colors.bgInverseHigh,
      OudsCardOnBackgroundColor.overlayModalSheet => colors.overlayModal,
    };
  }
}

/// Supplies a background color to descendants using [OudsCardOnBackgroundColor.defaultColor].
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
    required super.child,
  });

  /// The actual background color.
  final Color color;

  /// Returns the nearest supplied background, if any.
  static Color? maybeOf(BuildContext context) => context
      .dependOnInheritedWidgetOfExactType<OudsCardOnBackgroundColorScope>()
      ?.color;

  @override
  bool updateShouldNotify(OudsCardOnBackgroundColorScope oldWidget) =>
      color != oldWidget.color;
}
