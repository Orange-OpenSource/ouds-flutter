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
import 'package:ouds_core/components/tabs/internal/ouds_tab_scope.dart';
import 'package:ouds_core/components/tabs/internal/ouds_tab_style_modifier.dart';
import 'package:ouds_core/components/tabs/ouds_tab.dart';
import 'package:ouds_core/components/tabs/ouds_tab_enum.dart';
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
class OudsLineTabs extends StatefulWidget {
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

  final String? semanticsLabel;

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
    this.semanticsLabel = "",
  });
  @override
  State<OudsLineTabs> createState() => _OudsLineTabsState();
}

class _OudsLineTabsState extends State<OudsLineTabs>
    with TickerProviderStateMixin {
  late TabController _controller;
  bool? _reduceMotion;
  int? _hovered;
  int? _pressed;
  int? _focused;

  List<OudsTab> get tabs => widget.tabs;

  TabController _createController([int? index]) => TabController(
    length: tabs.length,
    initialIndex: index ?? widget.selectedIndex,
    animationDuration: _reduceMotion != null && _reduceMotion! ? Duration.zero : kTabScrollDuration,
    vsync: this,
  );


  @override
  void initState() {
    super.initState();
    _controller = _createController();
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    final reduceMotion = MediaQuery.disableAnimationsOf(context) ||
        View.of(context).platformDispatcher.accessibilityFeatures.reduceMotion;
    if (reduceMotion == _reduceMotion) return;

    final old = _reduceMotion == null ? null : _controller;
    _reduceMotion = reduceMotion;
    _controller = _createController(old?.index);
    old?.dispose();
  }

  @override
  void didUpdateWidget(OudsLineTabs oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.tabs.length != tabs.length) {
      _controller.dispose();
      _controller = _createController();
      _hovered = _pressed = _focused = null;
    } else if (oldWidget.selectedIndex != widget.selectedIndex) {
      _controller.animateTo(widget.selectedIndex);
    }
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  void _handleTap(int index) {
    final item = tabs[index];
    if (!item.enabled) {
      // TabBar a déjà changé d'onglet : on revient en arrière
      _controller.index = _controller.previousIndex;
      return;
    }
    item.onTap?.call();
    widget.onTabSelected?.call(index);
  }

  @override
  Widget build(BuildContext context) {
    final theme = OudsTheme.of(context);
    final lineTabs = theme.componentsTokens(context).lineTabs;
    final gridPadding =
    widget.gridMargin ? theme.gridSemanticTokens.compactMargin : 0.0;
    final dividerInset = widget.dividerFullWidth ? 0.0 : gridPadding;

    return OudsSkeletonLayout(
      visible: widget.skeleton,
      hasSecurityMargin: false,
      content: (context) => Semantics(
        label: "${widget.semanticsLabel}, LineTabs",
        child: LayoutBuilder(
          builder: (context, constraints) {
            final justifiedGap = lineTabs.spaceColumnGapTabsContainerJustified;
            final canJustify = constraints.maxWidth.isFinite &&
                _requiredJustifiedWidth(context, justifiedGap) <=
                    constraints.maxWidth - 2 * gridPadding;
            final gap = canJustify
                ? justifiedGap
                : lineTabs.spaceColumnGapTabsContainerLeftAlignedMobile;
            final side = gridPadding > gap / 2 ? gridPadding - gap / 2 : 0.0;

            return Stack(
              children: [
                if (widget.divider)
                  Positioned(
                    left: dividerInset,
                    right: dividerInset,
                    bottom: 0,
                    child: OudsDivider.horizontal(),
                  ),
                ListenableBuilder(
                  listenable: _controller,
                  builder: (context, _) =>
                      _buildLineTabsBar(context, canJustify, gap, side),
                ),
              ],
            );
          },
        ),
      ),
    );
  }

  Widget _buildLineTabsBar(
      BuildContext context,
      bool canJustify,
      double gap,
      double side,
      ) {
    final lineTabs = OudsTheme.of(context).componentsTokens(context).lineTabs;
    final selected = _controller.index;

    return TabBar(
      controller: _controller,
      isScrollable: !canJustify,
      tabAlignment: canJustify ? TabAlignment.fill : TabAlignment.start,
      padding: EdgeInsets.only(right: side,left: side,),
      labelPadding: EdgeInsets.zero,
      indicatorPadding: EdgeInsets.zero,
      indicatorSize: TabBarIndicatorSize.tab,
      indicatorWeight: 0,
      indicator: UnderlineTabIndicator(
        borderSide: BorderSide(
          width: lineTabs.sizeHeightCurrentIndicator,
          color: OudsTabStyleModifier.getUnderlineColor(
            context: context,
            selected: true,
            enabled: tabs[selected].enabled,
            isHovered: _hovered == selected,
            isPressed: _pressed == selected,
            isFocused: _focused == selected,
          ),
        ),
        borderRadius: OudsTabStyleModifier.getLineTabIndicatorBorderRadius(context)
            .resolve(Directionality.of(context)),
      ),
      dividerColor: Colors.transparent,
      overlayColor: const WidgetStatePropertyAll(Colors.transparent),
      splashFactory: NoSplash.splashFactory,
      onTap: _handleTap,
      onHover: (value, index) =>
          setState(() => _hovered = value ? index : null),
      onFocusChange: (value, index) =>
          setState(() => _focused = value ? index : null),
      tabs: [
        for (var i = 0; i < tabs.length; i++) _buildTab(i, canJustify),
      ],
    );
  }

  Widget _buildTab(int index, bool canJustify) {
    final item = tabs[index];
    final tab = OudsTab(
      key: item.key,
      label: item.label,
      labelStrong: item.labelStrong,
      description: item.description,
      icon: item.icon,
      layout: item.layout,
      semanticsLabel: item.semanticsLabel,
      enabled: item.enabled,
      selected: index == _controller.index,
    );

    final scopedTab = OudsTabScope(
      focusedIndex: _focused,
      tabIndex: index,
      child: tab,
    );

    return Listener(
      onPointerDown: (_) => setState(() => _pressed = index),
      onPointerUp: (_) => setState(() => _pressed = null),
      onPointerCancel: (_) => setState(() => _pressed = null),
      child: canJustify ? SizedBox(width: double.infinity, child: scopedTab) : scopedTab,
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
}
