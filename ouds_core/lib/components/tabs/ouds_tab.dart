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
import 'package:ouds_core/components/common/ouds_border.dart';
import 'package:ouds_core/components/tabs/internal/ouds_tab_style_modifier.dart';
import 'package:ouds_core/components/tabs/ouds_tab_asset.dart';
import 'package:ouds_core/components/typography/ouds_annotated_text.dart';
import 'package:ouds_core/components/typography/ouds_body_text.dart';
import 'package:ouds_core/components/utilities/asset_image_utils.dart';
import 'package:ouds_theme_contract/ouds_theme.dart';

/// Layout options for an individual [OudsTab].
enum OudsTabLayout {
  /// Displays text label only without asset.
  textOnly,

  /// Displays an asset before the label.
  textWithLeadingAsset,

  /// Displays an asset above the label.
  textWithTopAsset,

  /// Displays an asset only without a text label.
  assetOnly,
}

/// An individual OUDS Tab item used within [OudsLineTabs].
///
/// Follows OUDS design specifications for Line Tabs v0.1.
/// Supports text, leading assets, top assets, and descriptions with multiline responsiveness.
class OudsTab extends StatefulWidget {
  /// The text label for the tabs. Optional if [layout] is [OudsTabLayout.assetOnly].
  final String? label;

  /// Whether the label uses strong typography weight. Defaults to `true`.
  final bool labelStrong;

  /// Optional description text displayed below the label.
  final String? description;

  /// Optional icon displayed before or above the label depending on layout.
  final OudsTabAsset? icon;

  /// Whether the tabs is currently selected. Defaults to `false`.
  final bool selected;

  /// Whether the tabs is interactive. Defaults to `true`.
  final bool enabled;

  /// Layout structure of the tabs. If `null`, auto-determined from properties.
  final OudsTabLayout? layout;

  /// Text alternative for screen readers, required for [OudsTabLayout.assetOnly]
  /// when the [icon] does not provide its own [OudsTabAsset.semanticsLabel].
  final String? semanticsLabel;

  /// Callback triggered when the tabs is tapped.
  final VoidCallback? onTap;

  /// Creates an OUDS Tab item.
  const OudsTab({
    super.key,
    this.label,
    this.labelStrong = true,
    this.description,
    this.icon,
    this.selected = false,
    this.enabled = true,
    this.layout,
    this.semanticsLabel,
    this.onTap,
  });

  /// Resolves the layout structure of the tabs.
  OudsTabLayout get resolvedLayout {
    if (layout != null) return layout!;
    if (label == null || label!.isEmpty) return OudsTabLayout.assetOnly;
    if (icon != null) return OudsTabLayout.textWithLeadingAsset;
    return OudsTabLayout.textOnly;
  }

  /// Resolves the tab's accessible label from its explicit label, icon, and
  /// text content.
  /*String get resolvedSemanticsLabel =>
      semanticsLabel ??
      (label != null && label!.isNotEmpty
          ? description != null && description!.isNotEmpty
                ? '${label!}, ${description!}'
                : label!
          : icon?.resolvedSemanticsLabel ?? '');

   */

  @override
  State<OudsTab> createState() => _OudsTabState();
}

class _OudsTabState extends State<OudsTab> {
  bool _isHovered = false;
  bool _isPressed = false;
  bool _isFocused = false;
  late FocusNode _focusNode;

  void _handleFocusChange(bool focus) {
    final isFocused = widget.enabled && focus;
    if (_isFocused != isFocused) {
      setState(() => _isFocused = isFocused);
    }
  }

  @override
  void initState() {
    super.initState();
    _focusNode = FocusNode();
  }

  @override
  void dispose() {
    _focusNode.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final theme = OudsTheme.of(context);
    final lineTabs = theme.componentsTokens(context).lineTabs;
    final layout = widget.resolvedLayout;
    /* assert(
      layout != OudsTabLayout.assetOnly ||
          widget.resolvedSemanticsLabel.isNotEmpty,
      'An asset-only tab requires a semantics label.',
    );

    */

    final contentColor = OudsTabStyleModifier.getContentColor(
      context: context,
      selected: widget.selected,
      enabled: widget.enabled,
      isHovered: _isHovered,
      isPressed: _isPressed,
      isFocused: _isFocused,
    );

    final underlineColor = OudsTabStyleModifier.getUnderlineColor(
      context: context,
      selected: widget.selected,
      enabled: widget.enabled,
      isHovered: _isHovered,
      isPressed: _isPressed,
      isFocused: _isFocused,
    );

    return Semantics(
      button: true,
      enabled: widget.enabled,
      selected: widget.selected,
      // label: widget.resolvedSemanticsLabel,
      child: InkWell(
        onTap: widget.enabled ? widget.onTap : null,
        focusNode: _focusNode,
        canRequestFocus: widget.enabled,
        onHighlightChanged: _handleHighlightChange,
        onHover: _handleHoverChange,
        onFocusChange: _handleFocusChange,
        child: Container(
          constraints: BoxConstraints(
            minWidth: theme.sizeSemanticTokens.minInteractiveAreaDefault,
          ),
          child: Container(
            constraints: BoxConstraints(
              minWidth: theme.sizeSemanticTokens.minInteractiveAreaDefault,
              minHeight: theme.sizeSemanticTokens.minInteractiveAreaDefault,
            ),
            decoration: BoxDecoration(
              color: OudsTabStyleModifier.getBackgroundColor(
                context,
                widget.selected,
                widget.enabled,
                _isHovered,
                _isPressed,
                _isFocused,
              ),
              borderRadius: OudsTabStyleModifier.getLineTabBorderRadius(
                context,
              ),
            ),
            child: _buildTabSurface(
              context,
              lineTabs.sizeHeightCurrentIndicator,
              _buildLayoutContent(context, layout, contentColor),
              underlineColor,
            ),
          ),
        ),
      ),
    );
  }

  void _handleHighlightChange(bool highlighted) {
    if (widget.enabled) {
      setState(() => _isPressed = highlighted);
    }
  }

  void _handleHoverChange(bool hovered) {
    if (widget.enabled) {
      setState(() => _isHovered = hovered);
    }
  }

  Widget _buildTabSurface(
    BuildContext context,
    double indicatorHeight,
    Widget content,
    Color underlineColor,
  ) {
    return Stack(
      clipBehavior: Clip.none,
      children: [
        Column(
          children: [
            content,
            Container(
              decoration: BoxDecoration(
                borderRadius: OudsTabStyleModifier.getBorderRadius(context),
                border: Border(
                  bottom: BorderSide(
                    color: underlineColor,
                    width: indicatorHeight,
                  ),
                ),
              ),
            ),
          ],
        ),
        if (_isFocused) _buildFocusBorder(context),
        if (_isFocused) _buildFocusInsetBorder(context),
      ],
    );
  }

  Widget _buildFocusBorder(BuildContext context) {
    final theme = OudsTheme.of(context);
    final width = theme.borderTokens.widthFocus;
    return Positioned.fill(
      top: -width,
      bottom: -width,
      left: -width,
      right: -width,
      child: IgnorePointer(
        child: DecoratedBox(
          decoration: BoxDecoration(
            borderRadius: OudsTabStyleModifier.getLineTabBorderRadius(context),

            border: OudsBorder().borderAll(
              color: theme.colorScheme(context).borderFocus,
              width: width,
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildFocusInsetBorder(BuildContext context) {
    final theme = OudsTheme.of(context);
    return Positioned.fill(
      child: IgnorePointer(
        child: DecoratedBox(
          decoration: BoxDecoration(
            borderRadius: OudsTabStyleModifier.getLineTabBorderRadius(context),
            border: OudsBorder().borderAll(
              color: Colors.white,
              width: theme.borderTokens.widthFocusInset,
              strokeAlign: BorderSide.strokeAlignOutside,
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildLayoutContent(
    BuildContext context,
    OudsTabLayout layout,
    Color contentColor,
  ) {
    switch (layout) {
      case OudsTabLayout.assetOnly:
        return _buildAssetOnlyLayout();

      case OudsTabLayout.textWithTopAsset:
        return _buildTopAssetLayout(context);

      case OudsTabLayout.textWithLeadingAsset:
        return _buildLeadingAssetLayout(context, contentColor);

      case OudsTabLayout.textOnly:
        return _buildTextOnlyLayout(context);
    }
  }

  Widget _buildAssetOnlyLayout() {
    final lineTabsTokens = OudsTheme.of(context)
        .componentsTokens(context)
        .lineTabs;

    return Padding(
      padding: EdgeInsetsGeometry.symmetric(
        horizontal: lineTabsTokens.spacePaddingBlockTab,
        vertical: lineTabsTokens.spacePaddingInlineTabVerticalMobile,
      ),
      child: _buildIcon(context),
    );
  }

  Widget _buildTopAssetLayout(BuildContext context) {
    final tabsTokens = OudsTheme.of(context).componentsTokens(context).tabs;
    final lineTabsTokens = OudsTheme.of(context)
        .componentsTokens(context)
        .lineTabs;
    return Container(
      padding: EdgeInsetsGeometry.symmetric(
        horizontal: lineTabsTokens.spacePaddingBlockTab,
        vertical: lineTabsTokens.spacePaddingInlineTabVerticalMobile,
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        mainAxisAlignment: MainAxisAlignment.center,
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          _buildIcon(context),
          SizedBox(height: tabsTokens.spaceRowGapIcon),
          _buildLabelAndDescription(
            context,
            textAlign: TextAlign.center,
            padding: false,
          ),
        ],
      ),
    );
  }

  Widget _buildLeadingAssetLayout(BuildContext context, Color contentColor) {
    final tabsTokens = OudsTheme.of(context).componentsTokens(context).tabs;
    final iconWidget = _buildIcon(context);

    return LayoutBuilder(
      builder: (context, constraints) {
        final label = _buildLabelAndDescription(
          context,
          textAlign: TextAlign.start,
        );
        return Row(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.center,
          mainAxisAlignment: MainAxisAlignment.start,
          spacing: tabsTokens.spaceColumnGapIcon,
          children: [
            if (widget.icon != null) iconWidget,
            if (constraints.maxWidth.isFinite)
              Flexible(child: label)
            else
              label,
          ],
        );
      },
    );
  }

  Widget _buildIcon(BuildContext context) {
    final tabIcon = widget.icon;
    if (tabIcon == null) {
      return const SizedBox.shrink();
    }

    final contentColor = OudsTabStyleModifier.getContentColor(
      context: context,
      selected: widget.selected,
      enabled: widget.enabled,
      isHovered: _isHovered,
      isPressed: _isPressed,
      isFocused: _isFocused,
    );

    final Widget visual;
    final bool isTinted;

    switch (tabIcon) {
      case OudsTabIcon(:final icon):
        isTinted = icon.tinted;
        visual = OudsTabStyleModifier.getIcon(
          context,
          icon,
          tinted: isTinted,
          contentColor: contentColor,
        );
      case OudsTabImage(
        :final asset,
        :final provider,
        :final placeholder,
        :final semanticsLabel,
        :final rounded,
      ):
        isTinted = false;
        visual = _buildTabImage(
          context,
          asset: asset,
          provider: provider,
          placeholder: placeholder,
          semanticsLabel: semanticsLabel,
          rounded: rounded,
        );
      case OudsTabWidget(:final builder):
        final minIconSize = OudsTheme.of(context)
            .sizeScheme(context)
            .iconWithBodyMediumSizeLarge;
        visual = Container(
          //color: OudsTheme.of(context).colorScheme(context).surfaceSecondary,
          constraints: BoxConstraints(
            minWidth: minIconSize,
            minHeight: minIconSize,
          ),
          child: builder(context),
        );
    }

    return ExcludeSemantics(child: visual);
  }

  Widget _buildTabImage(
    BuildContext context, {
    String? asset,
    ImageProvider? provider,
    Widget? placeholder,
    String? semanticsLabel,
    required bool rounded,
  }) {
    final theme = OudsTheme.of(context);
    final imageSize = theme.sizeScheme(context).iconWithBodyMediumSizeLarge;
    final tabsTokens = theme.componentsTokens(context).tabs;

    final radius = rounded
        ? tabsTokens.borderRadiusMediaRounded
        : tabsTokens.borderRadiusMedia;
    final borderRadius = radius > 0 ? BorderRadius.circular(radius) : null;

    final Widget imageWidget;
    if (provider != null) {
      final Widget placeholderWidget =
          placeholder ?? SizedBox(width: imageSize, height: imageSize);

      final asyncImage = Image(
        image: provider,
        width: imageSize,
        height: imageSize,
        fit: BoxFit.cover,
        excludeFromSemantics: true,
        frameBuilder: (context, child, frame, wasSynchronouslyLoaded) =>
            (wasSynchronouslyLoaded || frame != null)
            ? child
            : placeholderWidget,
        errorBuilder: (context, error, stackTrace) => placeholderWidget,
      );

      imageWidget = OudsAssetImageUtils.buildWidgetWithBackground(
        image: asyncImage,
        width: imageSize,
        height: imageSize,
        borderRadius: borderRadius,
      );
    } else if (asset != null) {
      imageWidget = OudsAssetImageUtils.buildImageWithBackground(
        asset: asset,
        width: imageSize,
        height: imageSize,
        borderRadius: borderRadius,
      );
    } else {
      imageWidget = SizedBox(width: imageSize, height: imageSize);
    }

    if (semanticsLabel != null && semanticsLabel.isNotEmpty) {
      return Semantics(label: semanticsLabel, child: imageWidget);
    }

    return imageWidget;
  }

  Widget _buildTextOnlyLayout(BuildContext context) {
    return _buildLabelAndDescription(context, textAlign: TextAlign.center);
  }

  Widget _buildLabelAndDescription(
    BuildContext context, {
    TextAlign textAlign = TextAlign.center,
    bool padding = true,
  }) {
    final contentColor = OudsTabStyleModifier.getContentColor(
      context: context,
      selected: widget.selected,
      enabled: widget.enabled,
      isHovered: _isHovered,
      isPressed: _isPressed,
      isFocused: _isFocused,
    );
    final weight = widget.labelStrong
        ? OudsTextWeight.strong
        : OudsTextWeight.defaultWeight;

    final labelWidget = OudsBodyText(
      text: widget.label ?? '',
      size: OudsBodyTextSize.large,
      weight: weight,
      textAlign: textAlign,
      maxLines: 1,
      overflow: TextOverflow.ellipsis,
      softWrap: false,
      colorBuilder: (_) => contentColor,
    );
    final lineTabsTokens = OudsTheme.of(context)
        .componentsTokens(context)
        .lineTabs;

    if (widget.description == null || widget.description!.isEmpty) {
      //no need to padding when top assets is provided
      return padding
          ? Padding(
              padding: EdgeInsetsGeometry.only(
                top: lineTabsTokens.spacePaddingBlockTab,
                bottom: lineTabsTokens.spacePaddingBlockTab,
              ),
              child: labelWidget,
            )
          : labelWidget;
    }

    final descColor = OudsTabStyleModifier.getContentColor(
      context: context,
      selected: widget.selected,
      enabled: widget.enabled,
      isHovered: _isHovered,
      isPressed: _isPressed,
      isFocused: _isFocused,
    );

    //no need to padding when top assets is provided
    return Padding(
      padding: padding
          ? EdgeInsetsGeometry.only(
              top: lineTabsTokens.spacePaddingBlockTab,
              bottom: lineTabsTokens.spacePaddingBlockTab,
            )
          : EdgeInsetsGeometry.all(0.0),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        mainAxisAlignment: MainAxisAlignment.start,
        crossAxisAlignment: textAlign == TextAlign.start
            ? CrossAxisAlignment.start
            : CrossAxisAlignment.center,
        children: [
          labelWidget,
          OudsBodyText(
            text: widget.description!,
            size: OudsBodyTextSize.medium,
            weight: OudsTextWeight.defaultWeight,
            textAlign: textAlign,
            colorBuilder: (_) => descColor,
          ),
        ],
      ),
    );
  }
}
