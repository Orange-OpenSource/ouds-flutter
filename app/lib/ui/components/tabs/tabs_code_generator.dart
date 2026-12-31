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

import 'package:material_ui/material_ui.dart';
import 'package:ouds_core/components/tabs/ouds_tab_enum.dart';
import 'package:ouds_flutter_demo/ui/components/tabs/tabs_customization.dart';
import 'package:ouds_flutter_demo/ui/utilities/customizable/tinted_enum.dart';

class TabsCodeGenerator {
  /// Generates Dart code matching the active tabs customization state.
  static String updateCode(BuildContext context) {
    final state = TabsCustomization.of(context);
    if (state == null) {
      return '// TabsCustomizationState not found';
    }

    final layout = state.selectedLayout;
    final labelText = _escape(
      state.labelText.isNotEmpty ? state.labelText : 'Tab',
    );
    final descriptionText = _escape(state.descriptionText);
    final hasText = layout != OudsTabLayout.assetOnly;

    final tabsCode = List.generate(state.tabCount, (index) {
      final props = <String>[
        if (hasText) "label: '$labelText'",
        if (hasText && !state.labelStrong) 'labelStrong: false',
        if (hasText && descriptionText.isNotEmpty)
          "description: '$descriptionText'",
        if (layout != OudsTabLayout.textOnly) ...[
          'icon: ${_iconCode(state.selectedIconType, tinted: state.selectedTintedIcon == TintedEnum.tinted, rounded: state.roundedImage)}',
          'layout: OudsTabLayout.${layout.name}',
        ],
        if (!hasText) "semanticsLabel: '$labelText ${index + 1}'",
        if (!state.hasEnabled) 'enabled: false',
      ];

      return '    OudsTab(${props.join(', ')}),';
    }).join('\n');

    final properties = <String>[
      'selectedIndex: _selectedIndex,',
      'onTap: (index) => setState(() => _selectedIndex = index),',
      if (!state.hasGridMargin) 'gridMargin: false,',
      if (!state.hasDivider) 'divider: false,',
      if (state.hasDivider && state.hasGridMargin && !state.hasDividerFullWidth)
        'dividerFullWidth: false,',
      if (state.skeletonEnabled) 'skeleton: true,',
      if (state.distribution != Distribution.justified)
        'distribution: Distribution.${state.distribution.name},',
      'tabs: [\n$tabsCode\n  ],',
    ];

    return 'OudsLineTabs(\n${properties.map((p) => '  $p').join('\n')}\n);';
  }

  static String _iconCode(
    TabsDemoIconType type, {
    required bool tinted,
    required bool rounded,
  }) {
    return switch (type) {
      TabsDemoIconType.icon =>
        "OudsTabIcon(OudsIcon('assets/icon.svg', tinted: $tinted))",
      TabsDemoIconType.image =>
        "OudsTabImage(asset: 'assets/image.png'${rounded ? ', rounded: true' : ''})",
      TabsDemoIconType.content => "OudsTabWidget((context) => Image.asset('assets/image.png', width: 50, height: 50))",
    };
  }

  /// Keeps the generated string literals valid.
  static String _escape(String value) => value
      .replaceAll(r'\', r'\\')
      .replaceAll("'", r"\'")
      .replaceAll(r'$', r'\$')
      .replaceAll('\n', r'\n');
}
