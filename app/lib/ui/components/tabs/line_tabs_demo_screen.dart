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
import 'package:ouds_core/components/tabs/ouds_line_tabs.dart';
import 'package:ouds_core/components/tabs/ouds_tab.dart';
import 'package:ouds_flutter_demo/l10n/app_localizations.dart';
import 'package:ouds_flutter_demo/main_app_bar.dart';
import 'package:ouds_flutter_demo/ui/components/tabs/tabs_code_generator.dart';
import 'package:ouds_flutter_demo/ui/components/tabs/tabs_customization.dart';
import 'package:ouds_flutter_demo/ui/components/tabs/tabs_cutomization_utils.dart';
import 'package:ouds_flutter_demo/ui/theme/theme_controller.dart';
import 'package:ouds_flutter_demo/ui/utilities/code.dart';
import 'package:ouds_flutter_demo/ui/utilities/customizable/customizable_chips.dart';
import 'package:ouds_flutter_demo/ui/utilities/customizable/customizable_section.dart';
import 'package:ouds_flutter_demo/ui/utilities/customizable/customizable_switch.dart';
import 'package:ouds_flutter_demo/ui/utilities/customizable/customizable_textfield.dart';
import 'package:ouds_flutter_demo/ui/utilities/customizable/tinted_enum.dart';
import 'package:ouds_flutter_demo/ui/utilities/detail_screen_header.dart';
import 'package:ouds_flutter_demo/ui/utilities/light_dark_box.dart';
import 'package:ouds_flutter_demo/ui/utilities/reference_design_version_component.dart';
import 'package:ouds_flutter_demo/ui/utilities/sheets_bottom/customize_bottom_sheet.dart';
import 'package:ouds_theme_contract/ouds_component_version.dart';
import 'package:ouds_theme_contract/ouds_theme.dart';
import 'package:provider/provider.dart';
import 'package:ouds_core/components/tabs/ouds_tab_enum.dart';

/// Screen displaying a demo for [OudsLineTabs] with interactive customization.
class TabsDemoScreen extends StatefulWidget {
  final String? previousPageTitle;

  const TabsDemoScreen({super.key, this.previousPageTitle});

  @override
  State<TabsDemoScreen> createState() => _TabsDemoScreenState();
}

class _TabsDemoScreenState extends State<TabsDemoScreen> {
  @override
  Widget build(BuildContext context) {
    return TabsCustomization(
      child: CustomizeBottomSheet(
        topBar: MainAppBar(
          showBackButton: true,
          title: context.l10n.app_components_tabs_lineTabs_tech,
          previousPageTitle: widget.previousPageTitle,
        ),
        title: context.l10n.app_common_customize_label,
        customizationContent: const _CustomizationContent(),
        body: SafeArea(child: _Body()),
      ),
    );
  }
}

class _Body extends StatefulWidget {
  @override
  State<_Body> createState() => _BodyState();
}

class _BodyState extends State<_Body> {
  @override
  Widget build(BuildContext context) {
    final themeController = Provider.of<ThemeController>(
      context,
      listen: false,
    );

    return DetailScreenDescription(
      description: context.l10n.app_components_tabs_lineTabs_description_text,
      widget: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          const _TabsDemo(),
          SizedBox(
            height: themeController.currentTheme
                .spaceScheme(context)
                .fixedMedium,
          ),
          Code(code: TabsCodeGenerator.updateCode(context)),
          ReferenceDesignVersionComponent(
            version: OudsComponentVersion.lineTabs,
          ),
        ],
      ),
    );
  }
}

class _TabsDemo extends StatefulWidget {
  const _TabsDemo();

  @override
  State<_TabsDemo> createState() => _TabsDemoState();
}

class _TabsDemoState extends State<_TabsDemo> {
  int _selectedIndex = 0;

  @override
  Widget build(BuildContext context) {
    final themeController = Provider.of<ThemeController>(context, listen: true);

    final customizationState = TabsCustomization.of(context)!;
    final layout = customizationState.selectedLayout;
    final tabCount = customizationState.tabCount;
    final labelText = customizationState.labelText.isNotEmpty
        ? customizationState.labelText
        : 'Tab';
    final descriptionText = customizationState.descriptionText;
    final enabled = customizationState.hasEnabled;

    final generatedTabs = List.generate(tabCount, (index) {
      final tabNumber = index + 1;
      return OudsTab(
        label: layout == OudsTabLayout.assetOnly ? null : labelText,
        labelStrong: customizationState.labelStrong,
        description: descriptionText.isNotEmpty ? descriptionText : null,
        layout: layout,
        enabled: enabled,
        icon: TabsCustomizationUtils.getIcon(
          context,
          customizationState,
          themeController,
          "semanticsLabel",
        ),
        semanticsLabel: layout == OudsTabLayout.assetOnly
            ? '$labelText $tabNumber'
            : null,
      );
    });

    return LightDarkBox(
      child: OudsLineTabs(
        selectedIndex: _selectedIndex,
        onTabSelected: (index) {
          setState(() => _selectedIndex = index);
        },
        gridMargin: customizationState.hasGridMargin,
        divider: customizationState.hasDivider,
        dividerFullWidth: customizationState.hasDividerFullWidth,
        skeleton: customizationState.skeletonEnabled,
        tabs: generatedTabs,
      ),
    );
  }
}

class _CustomizationContent extends StatelessWidget {
  const _CustomizationContent();

  @override
  Widget build(BuildContext context) {
    final customizationState = TabsCustomization.of(context)!;

    return CustomizableSection(
      children: [
        CustomizableSwitch(
          title: context.l10n.app_common_enabled_label,
          value: customizationState.hasEnabled,
          onChanged: (value) {
            customizationState.hasEnabled = value;
          },
        ),
        CustomizableChips<OudsTabLayout>(
          title: context.l10n.app_components_common_layout_label,
          options: const [
            OudsTabLayout.textOnly,
            OudsTabLayout.textWithLeadingAsset,
            OudsTabLayout.textWithTopAsset,
            OudsTabLayout.assetOnly,
          ],
          selectedOption: customizationState.selectedLayout,
          getText: (opt) {
            switch (opt) {
              case OudsTabLayout.textOnly:
                return context.l10n.app_components_common_textOnlyLayout_label;
              case OudsTabLayout.textWithLeadingAsset:
                return 'Text + Leading asset';
              case OudsTabLayout.textWithTopAsset:
                return 'Text + Top asset';
              case OudsTabLayout.assetOnly:
                return context.l10n.app_components_common_iconOnlyLayout_label;
            }
          },
          onSelected: (val) {
            customizationState.selectedLayout = val;
          },
        ),
        if (customizationState.selectedLayout != OudsTabLayout.textOnly) ...[
          CustomizableChips<TabsDemoIconType>(
            title: context.l10n.app_components_controlItem_icon_label,
            options: TabsDemoIconType.values,
            selectedOption: customizationState.selectedIconType,
            getText: (type) => switch (type) {
              TabsDemoIconType.icon => 'Icon',
              TabsDemoIconType.image => 'Image',
              TabsDemoIconType.content => 'Widget',
            },
            onSelected: (type) {
              customizationState.selectedIconType = type;
            },
          ),
          if (customizationState.selectedIconType == TabsDemoIconType.icon)
            CustomizableChips<TintedEnum>(
              title: context.l10n.app_components_common_icon_tech,
              options: TintedEnum.values,
              selectedOption: customizationState.selectedTintedIcon,
              getText: (option) => option.stringValue(context),
              onSelected: (selectedOption) {
                customizationState.selectedTintedIcon = selectedOption;
              },
            ),
          if (customizationState.selectedIconType == TabsDemoIconType.image)
            CustomizableSwitch(
              title: context.l10n.app_components_common_roundedCorner_label,
              value: customizationState.roundedImage,
              onChanged: (value) {
                customizationState.roundedImage = value;
              },
            ),
        ],
        CustomizableChips<int>(
          title: context.l10n.app_components_tabs_itemCount_tech,
          options: const [2, 3, 4, 5],
          selectedOption: customizationState.tabCount,
          getText: (val) => val.toString(),
          onSelected: (val) {
            customizationState.tabCount = val;
          },
        ),
        CustomizableSwitch(
          title: context.l10n.app_components_tabs_gridMargin_label,
          value: customizationState.hasGridMargin,
          onChanged: (val) {
            customizationState.hasGridMargin = val;
          },
        ),
        CustomizableSwitch(
          title: context.l10n.app_components_divider_label,
          value: customizationState.hasDivider,
          onChanged: (val) {
            customizationState.hasDivider = val;
          },
        ),
        if (customizationState.hasDivider && customizationState.hasGridMargin)
          CustomizableSwitch(
            title: context.l10n.app_components_tabs_dividerFullWidth_label,
            value: customizationState.hasDividerFullWidth,
            onChanged: (val) {
              customizationState.hasDividerFullWidth = val;
            },
          ),
        CustomizableTextField(
          title: context.l10n.app_components_common_label_label,
          text: customizationState.labelText,
          focusNode: customizationState.labelFocusNode,
          fieldType: FieldType.label,
        ),
        CustomizableSwitch(
          title: context.l10n.app_components_tabs_labelStrong_tech,
          value: customizationState.labelStrong,
          onChanged: (value) {
            customizationState.labelStrong = value;
          },
        ),
        CustomizableTextField(
          title: context.l10n.app_components_common_description_tech,
          text: customizationState.descriptionText,
          focusNode: customizationState.descriptionFocusNode,
          fieldType: FieldType.description,
        ),
        CustomizableSwitch(
          title: context.l10n.app_components_common_skeleton_tech,
          value: customizationState.skeletonEnabled,
          onChanged: (value) {
            customizationState.skeletonEnabled = value;
          },
        ),
      ],
    );
  }

  /// Builds demo content for widget slots.
  ///
  /// Displays a colored box with "Content" text, adapting to the control state.
  static Widget _buildDemoContent(BuildContext context, bool enabled) {
    final oudsTheme = OudsTheme.of(context);
    final theme = oudsTheme.colorScheme(context);
    final space = oudsTheme.spaceScheme(context);
    final color = enabled ? theme.surfaceStatusInfoMuted : theme.actionDisabled;
    final textColor = enabled
        ? theme.contentOnStatusInfoMuted
        : theme.contentOnActionDisabled;

    return Container(
      padding: EdgeInsets.all(space.fixedExtraSmall),
      decoration: BoxDecoration(color: color),
      alignment: Alignment.center,
      child: Text(
        context.l10n.app_components_common_content_tech,
        style: oudsTheme.typographyTokens
            .typeLabelDefaultSmall(context)
            .copyWith(color: textColor, fontWeight: FontWeight.bold),
      ),
    );
  }
}
