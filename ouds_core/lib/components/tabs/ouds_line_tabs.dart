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

/// [OUDS Line Tabs Design Guidelines](https://r.orange.fr/r/S-ouds-doc-line-tabs)
///
/// **Reference design version : 0.1.0**
///
/// Line tabs is a UI element with an underline style that lets users switch
/// between related views or sections within a page, product, or app
///
/// When the available width is too small to display every label on a single
/// line (long labels, text zoom), the justified distribution automatically
/// switches to start aligned with horizontal scrolling.
///
/// Example usage:
/// ```dart
/// OudsLineTabs(
///   selectedIndex: _currentIndex,
///   onTap: (index) => setState(() => _currentIndex = index),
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
  final ValueChanged<int>? onTap;

  /// Whether the tabs component spans the page frame and aligns with grid margins.
  final bool gridMargin;

  /// Whether to display a horizontal divider beneath the tabs. Defaults to `true`.
  final bool divider;

  /// Whether the divider spans screen edge-to-edge when [gridMargin] is `true`. Defaults to `true`.
  final bool dividerFullWidth;

  /// Whether the line tabs display a skeleton while their content is loading.
  final bool skeleton;

  /// Distribution of the tabs ([Distribution.justified] or [Distribution.startAligned]).
  /// Defaults to [Distribution.justified].
  final Distribution distribution;

  final String? semanticsLabel;

  /// Creates an OUDS Line Tabs component (v0.1).
  const OudsLineTabs({
    super.key,
    required this.tabs,
    this.selectedIndex = 0,
    this.onTap,
    this.gridMargin = true,
    this.divider = true,
    this.dividerFullWidth = true,
    this.skeleton = false,
    this.distribution = Distribution.justified,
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
    animationDuration: _reduceMotion != null && _reduceMotion!
        ? Duration.zero
        : kTabScrollDuration,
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
    final reduceMotion =
        MediaQuery.disableAnimationsOf(context) ||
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
    widget.onTap?.call(index);
  }

  @override
  Widget build(BuildContext context) {
    final theme = OudsTheme.of(context);
    final lineTabs = theme.componentsTokens(context).lineTabs;
    final gridPadding = widget.gridMargin
        ? theme.gridScheme(context).margin
        : 0.0;
    final dividerInset = widget.dividerFullWidth ? 0.0 : gridPadding;

    return OudsSkeletonLayout(
      visible: widget.skeleton,
      hasSecurityMargin: false,
      content: (context) => Semantics(
        label: "${widget.semanticsLabel}, LineTabs",
        child: LayoutBuilder(
          builder: (context, constraints) {
            final side = widget.gridMargin ? gridPadding : 0.0;

            // Repli automatique en Start aligned si un libellé ne tient pas.
            final isJustified =
                widget.distribution == Distribution.justified &&
                _requiredJustifiedWidth(
                      context,
                      lineTabs.spaceColumnGapTabsContainerJustified,
                    ) <=
                    constraints.maxWidth - 2 * side;

            // Toute la largeur, même quand le TabBar défilable est plus étroit.
            return SizedBox(
              width: constraints.hasBoundedWidth ? constraints.maxWidth : null,
              child: Stack(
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
                        _buildLineTabsBar(context, isJustified, side),
                  ),
                ],
              ),
            );
          },
        ),
      ),
    );
  }

  Widget _buildLineTabsBar(
    BuildContext context,
    bool isJustified,
    double side,
  ) {
    final lineTabs = OudsTheme.of(context).componentsTokens(context).lineTabs;
    final selected = _controller.index;
    final gapPadding = EdgeInsetsDirectional.only(
      end: isJustified
          ? lineTabs.spaceColumnGapTabsContainerJustified
          : lineTabs.spaceColumnGapTabsContainerLeftAlignedMobile,
    );

    return TabBar(
      key: ValueKey(isJustified), // reconstruit la barre au changement de mode
      controller: _controller,
      isScrollable: !isJustified,
      tabAlignment: isJustified ? TabAlignment.fill : TabAlignment.start,
      padding: EdgeInsets.only(right: side, left: side),
      labelPadding: gapPadding,
      indicatorPadding: gapPadding,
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
        borderRadius: OudsTabStyleModifier.getLineTabIndicatorBorderRadius(
          context,
        ).resolve(Directionality.of(context)),
      ),
      dividerColor: Colors.transparent,
      overlayColor: const WidgetStatePropertyAll(Colors.transparent),
      splashFactory: NoSplash.splashFactory,
      onTap: _handleTap,
      onHover: (value, index) =>
          setState(() => _hovered = value ? index : null),
      onFocusChange: (value, index) =>
          setState(() => _focused = value ? index : null),
      tabs: [for (var i = 0; i < tabs.length; i++) _buildTab(i, isJustified)],
    );
  }

  Widget _buildTab(int index, bool isJustified) {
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
      child: isJustified
          ? SizedBox(width: double.infinity, child: scopedTab)
          : scopedTab,
    );
  }

  /// Width needed to display all justified tabs with single-line texts.
  double _requiredJustifiedWidth(BuildContext context, double gap) {
    if (tabs.isEmpty) return 0;

    final theme = OudsTheme.of(context);
    final typography = theme.typographyTokens;
    final lineTabs = theme.componentsTokens(context).lineTabs;
    final iconGap = theme.componentsTokens(context).tabs.spaceColumnGapIcon;
    final iconSize = theme.sizeScheme(context).iconWithBodyMediumSizeLarge;
    final minWidth = theme.sizeSemanticTokens.minInteractiveAreaDefault;
    final textScaler = MediaQuery.textScalerOf(context);
    final boldText = MediaQuery.boldTextOf(context);
    final direction = Directionality.of(context);
    final locale = Localizations.maybeLocaleOf(context);

    double measure(String? text, TextStyle style) {
      if (text == null || text.isEmpty) return 0;
      return _measureText(
        text,
        boldText ? style.copyWith(fontWeight: FontWeight.bold) : style,
        textScaler,
        direction,
        locale,
      );
    }

    var widest = 0.0;
    for (final tab in tabs) {
      final labelWidth = measure(
        tab.label,
        tab.labelStrong
            ? typography.typeBodyStrongLarge(context)
            : typography.typeBodyDefaultLarge(context),
      );
      final descriptionWidth = measure(
        tab.description,
        typography.typeBodyDefaultMedium(context),
      );
      final textWidth = labelWidth > descriptionWidth
          ? labelWidth
          : descriptionWidth;

      var width = switch (tab.resolvedLayout) {
        OudsTabLayout.textOnly =>
          textWidth + 2 * lineTabs.spacePaddingInlineTabHorizontalMobile,
        OudsTabLayout.textWithLeadingAsset =>
          textWidth +
              (tab.icon != null ? iconSize + iconGap : 0) +
              lineTabs.spacePaddingInlineTabHorizontalIconStartMobile +
              lineTabs.spacePaddingInlineTabHorizontalMobile,
        OudsTabLayout.textWithTopAsset =>
          (textWidth > iconSize ? textWidth : iconSize) +
              2 * lineTabs.spacePaddingInlineTabVerticalMobile,
        OudsTabLayout.assetOnly =>
          textScaler.scale(iconSize) +
              2 * lineTabs.spacePaddingInlineTabVerticalMobile,
      };
      if (width < minWidth) width = minWidth;
      if (width > widest) widest = width;
    }

    // En mode fill, chaque onglet (dernier compris) porte un gap en fin.
    return (widest + gap) * tabs.length;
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
    final width = painter.width;
    painter.dispose();
    return width;
  }
}
