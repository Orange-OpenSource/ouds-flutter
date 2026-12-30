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

import 'package:material_ui/material_ui.dart';

/// An inherited widget that provides the focus state and tab index
/// from [OudsLineTabs] to individual [OudsTab] items.
class OudsTabScope extends InheritedWidget {
  /// Currently focused tab index in the line tabs container.
  final int? focusedIndex;

  /// Index of the current tab.
  final int tabIndex;

  const OudsTabScope({
    super.key,
    required this.focusedIndex,
    required this.tabIndex,
    required super.child,
  });

  /// Finds the [OudsTabScope] from the given [BuildContext].
  static OudsTabScope? of(BuildContext context) {
    return context.dependOnInheritedWidgetOfExactType<OudsTabScope>();
  }

  @override
  bool updateShouldNotify(OudsTabScope oldWidget) {
    return focusedIndex != oldWidget.focusedIndex ||
        tabIndex != oldWidget.tabIndex;
  }
}
