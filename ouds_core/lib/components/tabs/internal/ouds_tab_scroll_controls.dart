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
import 'package:ouds_theme_contract/ouds_theme.dart';

/// Previous or Next scroll control button for [OudsTabs].
class OudsTabScrollControl extends StatelessWidget {
  /// Whether this button scrolls to previous (left) or next (right).
  final bool isPrevious;

  /// Whether the scroll action is currently available.
  final bool enabled;

  /// Callback when the scroll control button is clicked.
  final VoidCallback onClick;

  const OudsTabScrollControl({
    super.key,
    required this.isPrevious,
    required this.enabled,
    required this.onClick,
  });

  @override
  Widget build(BuildContext context) {
    final theme = OudsTheme.of(context);
    final colors = theme.colorScheme(context);

    final IconData iconData = isPrevious
        ? Icons.chevron_left
        : Icons.chevron_right;
    final String tooltip = isPrevious ? 'Previous tabs' : 'Next tabs';

    final Color iconColor = enabled
        ? colors.contentDefault
        : colors.contentDisabled;

    return Semantics(
      button: true,
      enabled: enabled,
      label: tooltip,
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          onTap: enabled ? onClick : null,
          borderRadius: BorderRadius.circular(16),
          child: Container(
            padding: const EdgeInsets.all(4),
            decoration: BoxDecoration(
              color: colors.surfacePrimary,
              shape: BoxShape.circle,
            ),
            child: Icon(iconData, color: iconColor, size: 20),
          ),
        ),
      ),
    );
  }
}
