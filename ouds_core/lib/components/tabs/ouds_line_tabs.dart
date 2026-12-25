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

/// {@category Tabs}
library;

import 'package:material_ui/material_ui.dart';
import 'package:ouds_core/components/divider/ouds_divider.dart';
import 'package:ouds_core/components/skeleton/internal/ouds_skeleton_layout.dart';
import 'package:ouds_core/components/tabs/ouds_tab.dart';
import 'package:ouds_theme_contract/ouds_theme.dart';

/// OUDS Line Tabs component following OUDS design specifications (v0.1 - Justified).
///
/// Features equal width distribution (`justified`) across all visible tabs,
/// support for page grid margins, a configurable bottom divider, and a
/// skeleton state for loading content.
///
/// Example usage:
/// ```dart
/// OudsLineTabs(
///   selectedIndex: _currentIndex,
///   onTabSelected: (index) => setState(() => _currentIndex = index),
///   skeleton: isLoading,
///   tabs: const [
///     OudsTab(label: 'Tab 1'),
///     OudsTab(label: 'Tab 2'),
///     OudsTab(label: 'Tab 3'),
///   ],
/// );
/// ```
class OudsLineTabs extends StatelessWidget {
  /// List of [OudsTab] widgets contained in this bar.
  final List<OudsTab> tabs;

  /// Currently selected tabs index. Defaults to `0`.
  final int selectedIndex;

  /// Callback fired when a tabs is selected.
  final ValueChanged<int>? onTabSelected;

  /// Whether the tabs component spans the page frame and aligns with grid margins.
  final bool gridMargin;

  /// Whether to display a horizontal divider beneath the tabs. Defaults to `true`.
  final bool divider;

  /// Whether the divider spans screen edge-to-edge when [gridMargin] is `true`. Defaults to `true`.
  final bool dividerFullWidth;

  /// Whether the line tabs display a skeleton while their content is loading.
  final bool skeleton;

  /// Creates an OUDS Line Tabs component (v0.1 Justified).
  const OudsLineTabs({
    super.key,
    required this.tabs,
    this.selectedIndex = 0,
    this.onTabSelected,
    this.gridMargin = true,
    this.divider = true,
    this.dividerFullWidth = true,
    this.skeleton = false,
  });

  @override
  Widget build(BuildContext context) {
    final theme = OudsTheme.of(context);
    final margin =
        theme.gridSemanticTokens.compactMargin; //TODO to confirm the token
    final lineTabsTokens = theme.componentsTokens(context).lineTabs;
    final double gridPadding = gridMargin ? margin : 0.0;

    return OudsSkeletonLayout(
      visible: skeleton,
      hasSecurityMargin: false,
      content: (context) => LayoutBuilder(
        builder: (context, constraints) {
          final availableWidth = constraints.maxWidth - 2 * gridPadding;
          final tabGap = lineTabsTokens.spaceColumnGapTabsContainerJustified;
          final requiredWidth = _requiredJustifiedWidth(context, tabGap);
          final canJustify =
              constraints.maxWidth.isFinite && requiredWidth <= availableWidth;

          final tabsRow = Padding(
            padding: EdgeInsets.symmetric(horizontal: gridPadding),
            child: canJustify
                ? Row(
                    crossAxisAlignment: CrossAxisAlignment.end,
                    spacing: tabGap,
                    children: [
                      for (var index = 0; index < tabs.length; index++)
                        Expanded(child: _buildTab(index)),
                    ],
                  )
                : SingleChildScrollView(
                    scrollDirection: Axis.horizontal,
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      crossAxisAlignment: CrossAxisAlignment.end,
                      spacing: lineTabsTokens
                          .spaceColumnGapTabsContainerLeftAlignedMobile,
                      children: [
                        for (var index = 0; index < tabs.length; index++)
                          _buildTab(index),
                      ],
                    ),
                  ),
          );

          return Stack(
            clipBehavior: Clip.none,
            children: [
              if (divider)
                Positioned(
                  left: gridMargin && !dividerFullWidth ? gridPadding : 0.0,
                  right: gridMargin && !dividerFullWidth ? gridPadding : 0.0,
                  bottom: 0,
                  child: OudsDivider.horizontal(),
                ),
              tabsRow,
            ],
          );
        },
      ),
    );
  }

  double _requiredJustifiedWidth(BuildContext context, double gap) {
    if (tabs.isEmpty) return 0;
    final typography = OudsTheme.of(context).typographyTokens;
    final textScaler = MediaQuery.textScalerOf(context);
    final textDirection = Directionality.of(context);
    final locale = Localizations.maybeLocaleOf(context);
    final minTabWidth = OudsTheme.of(context)
        .sizeSemanticTokens
        .minInteractiveAreaDefault;

    var widestTab = 0.0;
    for (final tab in tabs) {
      final style = tab.labelStrong
          ? typography.typeBodyStrongLarge(context)
          : typography.typeBodyDefaultLarge(context);
      final labelWidth = _measureText(
        tab.label ?? '',
        style,
        textScaler,
        textDirection,
        locale,
      );
      final descriptionWidth = tab.description == null
          ? 0.0
          : _measureText(
              tab.description!,
              typography.typeBodyDefaultMedium(context),
              textScaler,
              textDirection,
              locale,
            );

      var tabWidth = labelWidth > descriptionWidth
          ? labelWidth
          : descriptionWidth;
      if (tabWidth < minTabWidth) tabWidth = minTabWidth;
      final layout = tab.resolvedLayout;
      if (layout == OudsTabLayout.textWithLeadingAsset && tab.icon != null) {
        final iconSize = OudsTheme.of(context)
            .sizeScheme(context)
            .iconWithBodyMediumSizeLarge;
        tabWidth +=
            iconSize +
            OudsTheme.of(context)
                .componentsTokens(context)
                .tabs
                .spaceColumnGapIcon;
      } else if (layout == OudsTabLayout.textWithTopAsset ||
          layout == OudsTabLayout.assetOnly) {
        tabWidth +=
            2 *
            OudsTheme.of(context)
                .componentsTokens(context)
                .lineTabs
                .spacePaddingBlockTab;
      }
      widestTab = tabWidth > widestTab ? tabWidth : widestTab;
    }

    return widestTab * tabs.length + gap * (tabs.length - 1);
  }

  double _measureText(
    String text,
    TextStyle style,
    TextScaler textScaler,
    TextDirection textDirection,
    Locale? locale,
  ) {
    final painter = TextPainter(
      text: TextSpan(text: text, style: style),
      maxLines: 1,
      textScaler: textScaler,
      textDirection: textDirection,
      locale: locale,
    )..layout();
    return painter.width;
  }

  Widget _buildTab(int index) {
    final item = tabs[index];
    return OudsTab(
      key: item.key,
      label: item.label,
      labelStrong: item.labelStrong,
      description: item.description,
      icon: item.icon,
      selected: index == selectedIndex,
      enabled: item.enabled,
      layout: item.layout,
      semanticsLabel: item.semanticsLabel,
      onTap: () {
        item.onTap?.call();
        onTabSelected?.call(index);
      },
    );
  }
}
