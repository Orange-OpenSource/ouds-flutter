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
    final tabCount = state.tabCount;
    final labelText = state.labelText.isNotEmpty ? state.labelText : 'Tab';
    final descriptionText = state.descriptionText;
    final enabled = state.hasEnabled;

    final tabsCode = List.generate(tabCount, (index) {
      final tabNumber = index + 1;
      final props = <String>[];

      if (layout != OudsTabLayout.assetOnly) {
        props.add("label: '$labelText'");
      }
      if (!state.labelStrong) {
        props.add('labelStrong: false');
      }
      if (descriptionText.isNotEmpty) {
        props.add("description: '$descriptionText'");
      }
      if (layout != OudsTabLayout.textOnly) {
        final isTinted = state.selectedTintedIcon == TintedEnum.tinted;
        final iconCode = switch (state.selectedIconType) {
          TabsDemoIconType.icon =>
            "OudsTabIcon(OudsIcon('assets/icon.svg', tinted: $isTinted))",
          TabsDemoIconType.image =>
            "OudsTabImage(asset: 'assets/image.png'${state.roundedImage ? ', rounded: true' : ''})",
          TabsDemoIconType.content => "OudsTabWidget((context) => SizedBox(width: 50, height: 50, child: Image.asset('assets/image.png')))",
        };
        props.add('icon: $iconCode');
        props.add('layout: OudsTabLayout.${layout.name}');
      }
      if (layout == OudsTabLayout.assetOnly) {
        props.add("semanticsLabel: '$labelText $tabNumber'");
      }
      if (!enabled) {
        props.add('enabled: false');
      }

      return '    OudsTab(${props.join(', ')})';
    }).join(',\n');

    final properties = <String>[
      'onTabSelected: (index) {',
      '  // Handle selection',
      '},',
      if (!state.hasGridMargin) 'gridMargin: false,',
      if (!state.hasDivider) 'divider: false,',
      if (state.hasDivider && state.hasGridMargin && !state.hasDividerFullWidth)
        'dividerFullWidth: false,',
      if (state.skeletonEnabled) 'skeleton: true,',
      'tabs: [\n$tabsCode,\n  ],',
    ];

    return 'OudsLineTabs(\n${properties.map((p) => '  $p').join('\n')}\n);';
  }
}
