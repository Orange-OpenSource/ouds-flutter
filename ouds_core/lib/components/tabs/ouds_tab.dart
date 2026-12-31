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
import 'package:ouds_core/components/tabs/internal/ouds_tab_scope.dart';
import 'package:ouds_core/components/tabs/internal/ouds_tab_style_modifier.dart';
import 'package:ouds_core/components/tabs/ouds_tab_asset.dart';
import 'package:ouds_core/components/tabs/ouds_tab_enum.dart';
import 'package:ouds_core/components/typography/ouds_annotated_text.dart';
import 'package:ouds_core/components/typography/ouds_body_text.dart';
import 'package:ouds_core/components/utilities/asset_image_utils.dart';
import 'package:ouds_theme_contract/ouds_theme.dart';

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

  @override
  State<OudsTab> createState() => _OudsTabState();
}

class _OudsTabState extends State<OudsTab> {
  bool _isHovered = false;
  bool _isPressed = false;
  bool _internalIsFocused = false;
  late FocusNode _focusNode;

  void _handleHoverChange(bool hovered) {
    if (widget.enabled && _isHovered != hovered) {
      setState(() => _isHovered = hovered);
    }
  }

  void _handlePressChange(bool pressed) {
    if (widget.enabled && _isPressed != pressed) {
      setState(() => _isPressed = pressed);
    }
  }

  void _handleFocusChange(bool focus) {
    final isFocused = widget.enabled && focus;
    if (_internalIsFocused != isFocused) {
      setState(() => _internalIsFocused = isFocused);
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

  bool get _isFocused {
    final scope = OudsTabScope.of(context);
    if (scope != null) {
      return widget.enabled && scope.focusedIndex == scope.tabIndex;
    }
    return widget.enabled && _internalIsFocused;
  }

  @override
  Widget build(BuildContext context) {
    final theme = OudsTheme.of(context);
    final lineTabs = theme.componentsTokens(context).lineTabs;
    final layout = widget.resolvedLayout;

    final contentColor = OudsTabStyleModifier.getContentColor(
      context: context,
      selected: widget.selected,
      enabled: widget.enabled,
      isHovered: _isHovered,
      isPressed: _isPressed,
      isFocused: _isFocused,
    );

    final descriptionColor = OudsTabStyleModifier.getDescriptionColor(
      context: context,
      selected: widget.selected,
      enabled: widget.enabled,
      isPressed: _isPressed,
    );

    final underlineColor = OudsTabStyleModifier.getUnderlineColor(
      context: context,
      selected: widget.selected,
      enabled: widget.enabled,
      isHovered: _isHovered,
      isPressed: _isPressed,
      isFocused: _isFocused,
    );

    final accessibleName = layout == OudsTabLayout.assetOnly
        ? null
        : widget.semanticsLabel;

    return Semantics(
      enabled: widget.enabled,
      label: accessibleName,
      child: Focus(
        focusNode: _focusNode,
        canRequestFocus: widget.enabled,
        onFocusChange: _handleFocusChange,
        child: MouseRegion(
          onEnter: (_) => _handleHoverChange(true),
          onExit: (_) => _handleHoverChange(false),
          child: Listener(
            onPointerDown: (_) => _handlePressChange(true),
            onPointerUp: (_) => _handlePressChange(false),
            onPointerCancel: (_) => _handlePressChange(false),
            child: ExcludeSemantics(
              excluding: accessibleName != null,
              child: Container(
                padding: EdgeInsetsGeometry.only(
                  bottom:
                      lineTabs.sizeHeightCurrentIndicator +
                      lineTabs.spaceRowGapCurrentIndicator,
                ),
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
                  /* border: Border.all(
                    width: theme.borderTokens.widthDefault,
                    color: Colors.transparent,
                  ),

                  */
                  borderRadius: OudsTabStyleModifier.getLineTabBorderRadius(
                    context,
                  ),
                ),
                child: _buildTabSurface(
                  context,
                  _buildLayoutContent(
                    context,
                    layout,
                    contentColor,
                    descriptionColor,
                  ),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildTabSurface(BuildContext context, Widget content) {
    return Stack(
      clipBehavior: Clip.none,
      children: [
        content,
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
          key: const Key('focusBorder'),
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
    Color descriptionColor,
  ) {
    switch (layout) {
      case OudsTabLayout.assetOnly:
        return _buildAssetOnlyLayout();

      case OudsTabLayout.textWithTopAsset:
        return _buildTopAssetLayout(context);

      case OudsTabLayout.textWithLeadingAsset:
        return _buildLeadingAssetLayout(context);

      case OudsTabLayout.textOnly:
        return _buildTextOnlyLayout(context);
    }
  }

  Widget _buildAssetOnlyLayout() {
    final theme = OudsTheme.of(context);
    final lineTabsTokens = theme.componentsTokens(context).lineTabs;
    final iconSize = theme.sizeScheme(context).iconWithBodyMediumSizeLarge;

    //zoom
    final scaledSize = MediaQuery.textScalerOf(context).scale(iconSize);

    return Padding(
      padding: EdgeInsets.symmetric(
        vertical: lineTabsTokens.spacePaddingBlockTab,
        horizontal: lineTabsTokens.spacePaddingInlineTabVerticalMobile,
      ),
      child: Center(
        child: SizedBox.square(
          dimension: scaledSize,
          child: FittedBox(child: _buildIcon(context)),
        ),
      ),
    );
  }

  Widget _buildTopAssetLayout(BuildContext context) {
    final tabsTokens = OudsTheme.of(context).componentsTokens(context).tabs;
    final lineTabsTokens = OudsTheme.of(context)
        .componentsTokens(context)
        .lineTabs;
    return Container(
      padding: EdgeInsetsGeometry.only(
        top: lineTabsTokens.spacePaddingBlockTab,
        bottom: lineTabsTokens.spacePaddingBlockTab,
        left: lineTabsTokens.spacePaddingInlineTabVerticalMobile, // todo tablet
        right:
            lineTabsTokens.spacePaddingInlineTabVerticalMobile, // todo tablet
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        mainAxisAlignment: MainAxisAlignment.center,
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Center(child: _buildIcon(context)),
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

  Widget _buildLeadingAssetLayout(BuildContext context) {
    final tabsTokens = OudsTheme.of(context).componentsTokens(context).tabs;
    final lineTabsTokens = OudsTheme.of(context)
        .componentsTokens(context)
        .lineTabs;
    final iconWidget = _buildIcon(context);
    final label = _buildLabelAndDescription(
      context,
      textAlign: TextAlign.start,
      padding: false,
    );
    return Center(
      child: Container(
        padding: EdgeInsetsGeometry.only(
          top: lineTabsTokens.spacePaddingBlockTab,
          bottom: lineTabsTokens.spacePaddingBlockTab,
          left: lineTabsTokens
              .spacePaddingInlineTabHorizontalIconStartMobile, // todo tablet
          right: lineTabsTokens
              .spacePaddingInlineTabHorizontalMobile, // todo tablet
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          spacing: tabsTokens.spaceColumnGapIcon,
          children: [
            if (widget.icon != null) iconWidget,
            Flexible(child: label),
          ],
        ),
      ),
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
    return Center(child: _buildLabelAndDescription(context));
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

    final descriptionColor = OudsTabStyleModifier.getDescriptionColor(
      context: context,
      selected: widget.selected,
      enabled: widget.enabled,
      isPressed: _isPressed,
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
              padding: EdgeInsetsGeometry.symmetric(
                vertical: lineTabsTokens.spacePaddingBlockTab,
                horizontal:
                    lineTabsTokens.spacePaddingInlineTabHorizontalMobile, //todo
              ),
              child: labelWidget,
            )
          : labelWidget;
    }

    //no need to padding when top assets is provided
    return Padding(
      padding: padding
          ? EdgeInsetsGeometry.symmetric(
              vertical: lineTabsTokens.spacePaddingBlockTab,
              horizontal:
                  lineTabsTokens.spacePaddingInlineTabHorizontalMobile, // todo
            )
          : EdgeInsetsGeometry.all(0.0),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        mainAxisAlignment: MainAxisAlignment.start,
        crossAxisAlignment: textAlign == TextAlign.start
            ? CrossAxisAlignment.start
            : CrossAxisAlignment.center,
        spacing: OudsTheme.of(context)
            .componentsTokens(context)
            .tabs
            .spaceRowGapLabelDescription,
        children: [
          labelWidget,
          OudsBodyText(
            text: widget.description!,
            size: OudsBodyTextSize.medium,
            weight: OudsTextWeight.defaultWeight,
            textAlign: textAlign,
            colorBuilder: (_) => descriptionColor,
          ),
        ],
      ),
    );
  }
}
