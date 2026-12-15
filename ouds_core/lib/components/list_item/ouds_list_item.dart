/*
 * // Software Name: OUDS Flutter
 * // SPDX-FileCopyrightText: Copyright (c) Orange SA
 * // SPDX-License-Identifier: MIT
 *
 * // This software is distributed under the MIT license,
 * // the text of which is available at https://opensource.org/license/MIT/
 * // or see the "LICENSE" file for more details.
 *
 * // Software description: Flutter library of reusable graphical components
 *
 */

/// {@category List item}
library;

import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';
import 'package:material_ui/material_ui.dart';
import 'package:ouds_core/components/card/internal/ouds_card_scope.dart';
import 'package:ouds_core/components/common/ouds_icon_status.dart';
import 'package:ouds_core/components/list_item/internal/ouds_list_item_asset_builder.dart';
import 'package:ouds_core/components/list_item/internal/ouds_list_item_background_modifier.dart';
import 'package:ouds_core/components/list_item/internal/ouds_list_item_foreground_modifier.dart';
import 'package:ouds_core/components/list_item/internal/ouds_list_item_state.dart';
import 'package:ouds_core/components/list_item/internal/ouds_list_item_types.dart';
import 'package:ouds_core/components/list_item/leading/ouds_list_item_leading.dart';
import 'package:ouds_core/components/list_item/trailing/ouds_list_item_trailing.dart';
import 'package:ouds_core/components/skeleton/internal/ouds_skeleton_layout.dart';
import 'package:ouds_core/components/typography/ouds_annotated_text.dart';
import 'package:ouds_core/components/typography/ouds_label_text.dart';
import 'package:ouds_core/components/utilities/app_assets.dart';
import 'package:ouds_core/components/utilities/markdown_span_builder.dart';
import 'package:ouds_core/l10n/gen/ouds_localizations.dart';
import 'package:ouds_theme_contract/config/ouds_theme_config_model.dart';
import 'package:ouds_theme_contract/ouds_theme.dart';
import 'package:ouds_theme_contract/theme/scheme/color/ouds_color_scheme.dart';
import 'package:ouds_theme_contract/theme/tokens/components/ouds_listItem_tokens.dart';

// ---------------------------------------------------------------------------
// Size & alignment
// ---------------------------------------------------------------------------

// TODO[v1.0]: Uncomment when flag support is implemented.
// Flag width is fixed until a dedicated size token is available.
// const _kFlagWidth = 26.8;

/// Represents the size of an [OudsListItem].
enum OudsListItemSize {
  /// Standard size with default minimum height and padding.
  ///
  /// (`default` is a reserved keyword in Dart, so we use `defaultSize`.)
  defaultSize,

  /// Compact size with reduced minimum height and padding.
  smallSize,
}

/// Vertical alignment of content inside an [OudsListItem].
enum OudsListItemContentAlignment {
  /// Content is vertically centered within the row.
  center,

  /// Content is aligned to the top of the row.
  top,
}

// ---------------------------------------------------------------------------
// Defaults
// ---------------------------------------------------------------------------

/// Default values for [OudsListItem] constructor parameters.
class OudsListItemDefaults {
  OudsListItemDefaults._();

  /// Default content alignment.
  static const contentAlignment = OudsListItemContentAlignment.center;

  /// Default navigation indicator (chevron pointing right).
  static const OudsListItemIndicator indicator = OudsListItemIndicatorNext();
}

// ---------------------------------------------------------------------------
// Widget
// ---------------------------------------------------------------------------

/// [OUDS Static List Item Design Guidelines](https://r.orange.fr/r/S-ouds-doc-static-list-item)
///
/// [OUDS Navigation List Item Design Guidelines](https://r.orange.fr/r/S-ouds-doc-navigation-list-item)
///
///
/// **Reference design version : 0.4.0**
///
/// List item is a UI element that displays a row of information within a list.
/// It mirrors Flutter's [ListTile] spirit — leading / label / trailing — but uses
/// OUDS design tokens, interaction states and an optional navigation indicator.
///
/// A list item can be static (read-only) or interactive (navigation). The item
/// adapts its visual appearance according to hover, pressed and disabled states.
///
/// ---
/// ## Variants
///
/// - **Static** — no [onTap], displays read-only information. No interaction states.
/// - **Navigation** — provide [onTap] to make the item interactive. The entire item
///   acts as a single link target and supports the following interaction states:
///   - **Enabled** — default state; the item is available for navigation.
///   - **Hover** — visual feedback when a pointer is over the item. Does not
///     move content, change dimensions, or reveal hidden information.
///   - **Focus** — keyboard focus indicator drawn around the complete navigation
///     target (background + border ring via [actionSupportFocus] / [actionFocus]).
///   - **Pressed** — temporary state while the item is being activated, applied
///     to the entire navigation target.
///
/// ---
/// ## Parameters
///
/// - [label]: The mandatory main text displayed in the center column.
/// - [size]: Size variant ([OudsListItemSize.defaultSize] or [OudsListItemSize.smallSize]).
/// - [contentAlignment]: Vertical alignment of all slots within the row ([OudsListItemContentAlignment]).
/// - [overline]: Optional text displayed above [label] in a smaller, muted style.
/// - [extraLabel]: Optional strong label displayed between [label] and [description].
/// - [description]: Optional secondary text displayed below [label] / [extraLabel].
/// - [labelContent]: Optional fully custom label widget replacing [label],
///   available through the [OudsListItem.labelContent] constructor. Use it for
///   custom primary content not supported by the standard text properties;
///   no default padding is applied.
/// - [belowTextContent]: Optional fully custom content displayed right after
///   [description] inside the center text column; no default padding is
///   applied.
/// - [bottomContent]: Optional fully custom content displayed below the main
///   row, full-width, inside the item's background/border area. Use it when
///   the information cannot be clearly represented by [description] or
///   [helperText].
/// - [leading]: Optional content at the start of the row (icon, image, avatar, flag …).
/// - [trailing]: Optional content at the end of the row (icon, image, text, badge, tag …).
/// - [divider]: Whether a horizontal divider is drawn below the item. Defaults to `true`.
/// - [background]: Whether the item has a persistent background color. Defaults to `false`.
///   Set to `true` when the item should keep a filled surface even when idle.
/// - [decoration]: Optional explicit decoration override. When provided, it takes
///   precedence over the legacy [background] / [divider] mapping.
/// - [helperText]: Optional helper text displayed below the row (and below the divider).
/// - [boldLabel]: Whether [label] is rendered in bold. Defaults to `false`.
/// - [enable]: Whether the item is interactive. When `false`, all content is rendered
///   in its disabled appearance and [onTap] is ignored. Defaults to `true`.
/// - [onTap]: Callback invoked when the item is tapped. When non-null the item becomes
///   a **navigation item** — it gains an [indicator] and forwards taps.
/// - [indicator]: Navigation indicator shown when [onTap] is provided.
///   Defaults to [OudsListItemDefaults.indicator] (chevron pointing right).
/// - [card]: Whether the item should use the card decoration and rounded shape.
///   Defaults to `false`.
/// - [edgeToEdge]: Whether the item spans the full width using the grid margin
///   instead of the component inline padding. Defaults to `true`.
/// - [skeleton]: Whether to display the list item's skeleton.
///
/// ### Usage Example
///
/// ```dart
/// // Static list item with a leading icon
/// OudsListItem(
///   label: OudsListItemText(text: 'Title'),
///   description: OudsListItemText(text: 'Secondary text'),
///   leading: OudsListItemLeadingIcon(Neutral(icon: 'assets/icons/star.svg')),
///   background: true,
/// );
///
/// // Navigation list item (chevron displayed automatically)
/// OudsListItem(
///   label: OudsListItemText(text: 'Navigate'),
///   onTap: () => Navigator.of(context).push(…),
/// );
///
/// // List item with overline, extra label and trailing text
/// OudsListItem(
///   label: OudsListItemText(text: 'Main label'),
///   overline: OudsListItemText(text: 'Category'),
///   extraLabel: OudsListItemText(text: 'Strong info'),
///   description: OudsListItemText(text: 'Additional detail'),
///   trailing: OudsListItemTrailingText(
///     OudsListItemTrailingLabel('99€'),
///   ),
/// );
///
/// // Disabled list item
/// OudsListItem(
///   label: OudsListItemText(text: 'Unavailable'),
///   enable: false,
/// );
///
/// // List item with an image loaded from the network and a custom
/// // placeholder shown while loading (and if loading fails)
/// OudsListItem(
///   label: OudsListItemText(text: 'Product'),
///   leading: OudsListItemLeadingImage.provider(
///     provider: NetworkImage('https://example.com/photo.jpg'),
///     semanticsLabel: 'Product photo',
///     placeholder: Image.asset('assets/placeholder.jpg'),
///   ),
/// );
/// ```
class OudsListItem extends StatefulWidget {
  /// The main label displayed in the center column.
  ///
  /// See [OudsListItemText] for supported emphasis and color overrides.
  ///
  /// Mutually exclusive with [labelContent] — use [OudsListItem.labelContent]
  /// to render fully custom content instead of the standard text label.
  final OudsListItemText? label;

  /// Fully custom content rendered in place of [label], available only via
  /// the [OudsListItem.labelContent] constructor.
  ///
  /// Use it for custom primary content such as: a product-specific text
  /// arrangement, or a combination of text elements not supported by the
  /// standard text properties.
  ///
  /// No default padding is applied; provide your own padding if needed.
  ///
  /// The builder receives the current [OudsListItemControlState].
  final Widget Function(BuildContext context, OudsListItemControlState state)?
  labelContent;

  /// Size variant. Defaults to [OudsListItemSize.defaultSize].
  final OudsListItemSize size;

  /// Vertical alignment of all slots. Defaults to [OudsListItemContentAlignment.center].
  final OudsListItemContentAlignment contentAlignment;

  /// Optional text displayed above [label] in a smaller, muted style.
  final OudsListItemText? overline;

  /// Optional strong accompanying label displayed between [label] and [description].
  final OudsListItemText? extraLabel;

  /// Optional secondary text displayed below [label] / [extraLabel].
  final OudsListItemText? description;

  /// Optional fully custom content displayed right after [description], inside
  /// the center text column, between [leading] and [trailing].
  ///
  /// No default padding is applied; provide your own padding if needed.
  ///
  /// The builder receives the current [OudsListItemControlState].
  final Widget Function(BuildContext context, OudsListItemControlState state)?
  belowTextContent;

  /// Optional content at the start of the row (icon, image, avatar, flag …).
  final OudsListItemLeading? leading;

  /// Optional content at the end of the row (icon, image, text, badge, tag …).
  final OudsListItemTrailing? trailing;

  /// Optional fully custom content displayed below the main row, full-width,
  /// but still inside the item's background/border area.
  ///
  /// Use it when the information cannot be clearly represented by the standard
  /// [description] or [helperText] parameters.
  ///
  /// The builder receives the current [OudsListItemControlState].
  final Widget Function(BuildContext context, OudsListItemControlState state)?
  bottomContent;

  /// Whether a horizontal divider is drawn below the item. Defaults to `true`.
  final bool divider;

  /// Whether the item has a persistent background color. Defaults to `false`.
  ///
  /// Set to `true` for static (non-clickable) items when a filled surface is desired.
  final bool background;

  /// Optional explicit decoration override.
  ///
  /// When provided, it takes precedence over the legacy [background] / [divider]
  /// mapping used by list items.
  final OudsListItemDecoration? decoration;

  /// Optional helper text displayed below the row (and below the divider).
  ///
  /// Supports strong emphasis, but always uses the default muted color.
  /// Whole-field and annotated segment color overrides are not applied here.
  final OudsListItemText? helperText;

  /// Whether [label] is rendered in bold. Defaults to `false`.
  final bool boldLabel;

  /// Whether the item is interactive. Defaults to `true`.
  ///
  /// When `false`, all content is rendered in its disabled appearance and
  /// [onTap] is ignored.
  final bool enable;

  /// Callback invoked when the item is tapped.
  ///
  /// When non-null the item becomes a **navigation item**, shows its
  /// [indicator], and forwards taps to this callback.
  final VoidCallback? onTap;

  /// Navigation indicator shown when [onTap] is provided.
  ///
  /// - [OudsListItemIndicatorPrevious] — chevron at the **start** of the row.
  /// - [OudsListItemIndicatorNext] / [OudsListItemIndicatorExternal] — icon at the **end**.
  ///
  /// Ignored when [onTap] is `null`. Defaults to [OudsListItemDefaults.indicator].
  final OudsListItemIndicator indicator;

  /// Whether the item should use the card decoration and rounded shape.
  final bool card;

  /// Controls the horizontal layout of the item.
  ///
  /// When `true` (default), the item spans the full width of the screen or container.
  /// When `false`, it is adapted for use within constrained layouts or containers
  /// with their own padding.
  final bool edgeToEdge;

  /// Whether to display the list item's skeleton
  final bool skeleton;

  /// Creates an OUDS list item with a text [label].
  const OudsListItem({
    super.key,
    required OudsListItemText label,
    this.size = OudsListItemSize.defaultSize,
    this.contentAlignment = OudsListItemDefaults.contentAlignment,
    this.overline,
    this.extraLabel,
    this.description,
    this.belowTextContent,
    this.leading,
    this.trailing,
    this.bottomContent,
    this.divider = true,
    this.background = false,
    this.decoration,
    this.helperText,
    this.boldLabel = false,
    this.enable = true,
    this.onTap,
    this.indicator = OudsListItemDefaults.indicator,
    this.card = false,
    this.edgeToEdge = true,
    this.skeleton = false,
    // Field is nullable for the .labelContent constructor; the parameter stays
    // non-nullable so that `label: null` is a compile-time error.
    // ignore: prefer_initializing_formals
  }) : label = label,
       labelContent = null;

  /// Creates an OUDS list item with fully custom [labelContent] instead of a
  /// standard text label.
  const OudsListItem.labelContent({
    super.key,
    required Widget Function(
      BuildContext context,
      OudsListItemControlState state,
    )
    labelContent,
    this.size = OudsListItemSize.defaultSize,
    this.contentAlignment = OudsListItemDefaults.contentAlignment,
    this.overline,
    this.extraLabel,
    this.description,
    this.belowTextContent,
    this.leading,
    this.trailing,
    this.bottomContent,
    this.divider = true,
    this.background = false,
    this.decoration,
    this.helperText,
    this.boldLabel = false,
    this.enable = true,
    this.onTap,
    this.indicator = OudsListItemDefaults.indicator,
    this.card = false,
    this.edgeToEdge = true,
    this.skeleton = false,
  }) : label = null,
       // Field is nullable for the default constructor; the parameter stays
       // non-nullable so that `labelContent: null` is a compile-time error.
       // ignore: prefer_initializing_formals
       labelContent = labelContent;

  @override
  State<OudsListItem> createState() => _OudsListItemState();
}

class _OudsListItemState extends State<OudsListItem> {
  /// Whether the item is enabled, also considering a disabled parent card.
  bool get _enable => widget.enable && OudsCardScope.enabledOf(context);

  // Local interaction states — updated by MouseRegion, GestureDetector and
  // FocusNode so that hover/pressed/focused appearance is applied without
  // relying on a parent OudsInheritedInteractionModel.
  bool _isHovered = false;
  bool _isPressed = false;
  bool _isFocused = false;

  late final FocusNode _focusNode;

  @override
  void initState() {
    super.initState();
    _focusNode = FocusNode();
    _focusNode.addListener(_onFocusChange);
  }

  @override
  void didUpdateWidget(OudsListItem oldWidget) {
    super.didUpdateWidget(oldWidget);
    // Drop stale hover/pressed state once the item stops being interactive.
    if (!_isInteractive && (_isHovered || _isPressed)) {
      _isHovered = false;
      _isPressed = false;
    }
  }

  @override
  void dispose() {
    _focusNode.removeListener(_onFocusChange);
    _focusNode.dispose();
    super.dispose();
  }

  void _onFocusChange() => setState(() => _isFocused = _focusNode.hasFocus);

  /// Whether this item is interactive (has a tap callback and is enabled).
  bool get _isInteractive => _enable && widget.onTap != null;

  void _onEnter(_) => setState(() => _isHovered = true);
  void _onExit(_) => setState(() => _isHovered = false);

  void _onTapDown(_) {
    if (_isInteractive) {
      setState(() => _isPressed = true);
      HapticFeedback.lightImpact();
    }
  }

  void _onTapUp(_) => setState(() => _isPressed = false);
  void _onTapCancel() => setState(() => _isPressed = false);

  @override
  Widget build(BuildContext context) {
    final oudsTheme = OudsTheme.of(context);
    final tokens = oudsTheme.componentsTokens(context).controlListItem;
    final colorScheme = oudsTheme.colorScheme(context);

    // Map background + onTap flags to the correct decoration type:
    // - background=true               → persistent background in all states
    // - background=false + onTap≠null → background visible only on interaction
    //                                   (hover / pressed / focused)
    // - background=false + onTap=null → no background ever (static/read-only item)
    final decoration =
        widget.decoration ??
        (widget.background
            ? OudsListItemDecorationBackground(divider: widget.divider)
            : widget.onTap != null
            ? OudsListItemDecorationBackgroundOnInteraction(
                divider: widget.divider,
              )
            : OudsListItemDecorationNone(divider: widget.divider));

    // Resolve the interaction state from local hover/pressed/focused tracking.
    // Disabled takes priority over everything else.
    final state = OudsListItemControlStateDeterminer(
      enabled: _enable,
      isPressed: _isPressed,
      isHovered: _isHovered,
      isFocused: _isFocused,
    ).determineControlState();

    // Resolve foreground colors once — reused in the content column and helper text.
    final foreground = OudsListItemForegroundModifier(context);
    final contentColor = foreground.contentColor(_enable);
    final mutedColor = foreground.mutedColor(_enable);

    // Indicator placement: Previous → start, Next/External → end.
    final showPreviousIndicator =
        widget.onTap != null &&
        widget.indicator is OudsListItemIndicatorPrevious;
    final showNextIndicator =
        widget.onTap != null &&
        widget.indicator is! OudsListItemIndicatorPrevious;

    final verticalPadding = _verticalPadding(tokens);

    return OudsSkeletonLayout(
      visible: widget.skeleton,
      hasSecurityMargin: true,
      shape: RoundedRectangleBorder(
        borderRadius:
            _resolveBorderRadius(tokens: tokens, decoration: decoration) ??
            BorderRadius.zero,
      ),
      content: (context) => ConstrainedBox(
        constraints: BoxConstraints(
          minWidth: tokens.sizeMinWidth,
          maxWidth: tokens.sizeMaxWidth,
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Group the full row and helper text into one accessibility node,
            // so screen readers announce the helper text when the item is focused.
            MergeSemantics(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Semantics(
                    // list item has a button role by default.
                    button:
                        widget.onTap != null &&
                        widget.indicator is! OudsListItemIndicatorExternal,
                    // Link role only when external indicator is activated.
                    link:
                        widget.onTap != null &&
                        widget.indicator is OudsListItemIndicatorExternal,
                    // TalkBack does not map the `link` flag to a spoken role
                    // for whole-node elements (unlike VoiceOver on iOS). The
                    // engine concatenates contentDescription as the announced
                    // text, so the link trait is conveyed through a localized
                    // hint instead.
                    hint:
                        widget.onTap != null &&
                            widget.indicator is OudsListItemIndicatorExternal &&
                            defaultTargetPlatform == TargetPlatform.android
                        ? OudsLocalizations.of(context)?.core_link_trait_a11y
                        : null,
                    // Group all content (leading, labels, trailing) into single label
                    enabled: _enable,
                    child: Focus(
                      focusNode: _focusNode,
                      // Skip focus entirely for non-interactive items.
                      canRequestFocus: _isInteractive,
                      onKeyEvent: (_, event) {
                        if (!_isInteractive) return KeyEventResult.ignored;
                        if (event is KeyDownEvent &&
                            (event.logicalKey == LogicalKeyboardKey.enter ||
                                event.logicalKey == LogicalKeyboardKey.space)) {
                          widget.onTap?.call();
                          HapticFeedback.lightImpact();
                          return KeyEventResult.handled;
                        }
                        return KeyEventResult.ignored;
                      },
                      child: MouseRegion(
                        // Track hover only for interactive items — no cursor change on static items.
                        cursor: _isInteractive
                            ? SystemMouseCursors.click
                            : MouseCursor.defer,
                        onEnter: _isInteractive ? _onEnter : null,
                        onExit: _isInteractive ? _onExit : null,
                        child: GestureDetector(
                          onTap: _enable ? widget.onTap : null,
                          onTapDown: _isInteractive ? _onTapDown : null,
                          onTapUp: _isInteractive ? _onTapUp : null,
                          onTapCancel: _isInteractive ? _onTapCancel : null,
                          child: Container(
                            // Use BoxDecoration to support both the background color
                            // and the focus ring (border) simultaneously.
                            // The focus ring is drawn around the complete navigation
                            // target as required by the OUDS spec.
                            decoration: BoxDecoration(
                              color: OudsListItemBackgroundModifier(context)
                                  .getBackgroundColor(state, decoration),
                              border: _resolveBorder(
                                colorScheme: colorScheme,
                                tokens: tokens,
                                decoration: decoration,
                                state: state,
                              ),
                              borderRadius: _resolveBorderRadius(
                                tokens: tokens,
                                decoration: decoration,
                              ),
                            ),
                            foregroundDecoration: decoration.divider
                                ? BoxDecoration(
                                    borderRadius: _resolveBorderRadius(
                                      tokens: tokens,
                                      decoration: decoration,
                                    ),
                                    border: Border(
                                      bottom: BorderSide(
                                        color: colorScheme.borderMuted,
                                        width: oudsTheme
                                            .componentsTokens(context)
                                            .divider
                                            .borderWidth,
                                      ),
                                    ),
                                  )
                                : null,
                            constraints: BoxConstraints(
                              minHeight: _minHeight(tokens),
                              minWidth: tokens.sizeMinWidth,
                            ),
                            // With bottomContent, the bottom padding moves below the
                            // bottom slot, so the row keeps its own
                            // bottom padding as the gap above the slot.
                            padding: EdgeInsets.only(
                              top: verticalPadding.top,
                              bottom: widget.bottomContent == null
                                  ? verticalPadding.bottom
                                  : 0,
                              left: _horizontalPadding(tokens),
                              right: _horizontalPadding(tokens),
                            ),
                            // Without bottomContent, the Align is a direct child of
                            // the padded container so it fills the minHeight constraint
                            // and can vertically center the row (contentAlignment.center).
                            // With bottomContent, a Column stacks the row and the
                            // full-width bottom content inside the background/border area.
                            child: widget.bottomContent == null
                                ? Align(
                                    alignment: _rowAlignment(),
                                    child: _buildRow(
                                      context,
                                      state,
                                      showPreviousIndicator,
                                      showNextIndicator,
                                    ),
                                  )
                                : Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.stretch,
                                    children: [
                                      Align(
                                        alignment: _rowAlignment(),
                                        child: _buildRow(
                                          context,
                                          state,
                                          showPreviousIndicator,
                                          showNextIndicator,
                                        ),
                                      ),
                                      // Bottom content — full-width, below the row, still
                                      // inside the background/border area. The
                                      // horizontal padding comes from the container
                                      // (same as the row); the gap above is the row's
                                      // bottom padding and the slot padding sits below.
                                      Padding(
                                        padding: EdgeInsets.only(
                                          top: verticalPadding.bottom,
                                          bottom: tokens
                                              .spacePaddingBlockBottomSlotListItemContainer,
                                        ),
                                        child: widget.bottomContent!(
                                          context,
                                          state,
                                        ),
                                      ),
                                    ],
                                  ), // Column
                          ), // Container
                        ), // GestureDetector
                      ), // MouseRegion
                    ), // Focus
                  ), // Semantics
                  // Helper text below the divider — included in MergeSemantics
                  // for screen reader accessibility.
                  if (widget.helperText != null &&
                      widget.helperText!._isNotEmpty)
                    Padding(
                      padding: EdgeInsets.only(
                        top: tokens.spacePaddingBlockTopHelperText,
                        left: _horizontalPadding(tokens),
                        right: _horizontalPadding(tokens),
                      ),
                      child: _buildHelperText(widget.helperText!),
                    ),
                ],
              ),
            ), // MergeSemantics
          ],
        ),
      ),
    );
  }

  // Helper methods for layout (used by build)

  double _minHeight(OudsListItemTokens tokens) => switch (widget.size) {
    OudsListItemSize.defaultSize => tokens.sizeMinHeightDefault,
    OudsListItemSize.smallSize => tokens.sizeMinHeightSmall,
  };

  CrossAxisAlignment _rowCrossAxisAlignment() =>
      switch (widget.contentAlignment) {
        OudsListItemContentAlignment.center => CrossAxisAlignment.center,
        OudsListItemContentAlignment.top => CrossAxisAlignment.start,
      };

  /// Main horizontal row: indicator, leading slot, content column,
  /// trailing slot and next indicator.
  Widget _buildRow(
    BuildContext context,
    OudsListItemControlState state,
    bool showPreviousIndicator,
    bool showNextIndicator,
  ) {
    final tokens = OudsTheme.of(context)
        .componentsTokens(context)
        .controlListItem;
    return Row(
      crossAxisAlignment: _rowCrossAxisAlignment(),
      children: [
        // Previous indicator — chevron at the start of the row.
        if (showPreviousIndicator) ...[
          _buildIndicator(
            context,
            state,
            OudsTheme.of(context).packageName,
            contentAlignment: widget.contentAlignment,
            size: widget.size,
          ),
          SizedBox(width: tokens.spaceColumnGap),
        ],

        // Leading slot — only the Content variant is capped by
        // sizeMaxSizeLeadingTrailingSlot (see _buildContentSlot); typed slots
        // stay unconstrained so widescreen extra-large images fit
        // (e.g., 56px height × 16/9 ratio = 100px width, which exceeds
        // the 96px sizeMaxSizeLeadingTrailingSlot token).
        if (widget.leading != null && !showPreviousIndicator) ...[
          _buildLeading(
            context,
            widget.leading!,
            enable: _enable,
            state: state,
            contentAlignment: widget.contentAlignment,
            size: widget.size,
          ),
          SizedBox(width: tokens.spaceColumnGap),
        ],

        // Content column — expands to fill remaining space.
        Expanded(child: _buildContent(context, state)),

        // Trailing slot — only the Content variant is capped by
        // sizeMaxSizeLeadingTrailingSlot (see _buildContentSlot); typed slots
        // stay unconstrained so widescreen extra-large images fit
        // (e.g., 56px height × 16/9 ratio = 100px width, which exceeds
        // the 96px sizeMaxSizeLeadingTrailingSlot token).
        if (widget.trailing != null) ...[
          SizedBox(width: tokens.spaceColumnGap),
          _buildTrailing(
            context,
            widget.trailing!,
            enable: _enable,
            state: state,
            contentAlignment: widget.contentAlignment,
            size: widget.size,
          ),
        ],

        // Next / External indicator — icon at the end of the row.
        if (showNextIndicator) ...[
          SizedBox(width: tokens.spaceColumnGap),
          _buildIndicator(
            context,
            state,
            OudsTheme.of(context).packageName,
            contentAlignment: widget.contentAlignment,
            size: widget.size,
          ),
        ],
      ],
    );
  }

  Alignment _rowAlignment() => switch (widget.contentAlignment) {
    OudsListItemContentAlignment.center => Alignment.centerLeft,
    OudsListItemContentAlignment.top => Alignment.topLeft,
  };

  MainAxisAlignment _contentMainAxisAlignment() =>
      switch (widget.contentAlignment) {
        OudsListItemContentAlignment.center => MainAxisAlignment.center,
        OudsListItemContentAlignment.top => MainAxisAlignment.start,
      };

  /// Computes vertical padding for the row.
  ///
  /// When [contentAlignment] is [top], a counterweight token is used so the
  /// leading/trailing assets align visually with the first line of text.
  ({double top, double bottom}) _verticalPadding(OudsListItemTokens tokens) {
    return switch (widget.size) {
      OudsListItemSize.defaultSize => switch (widget.contentAlignment) {
        OudsListItemContentAlignment.center => (
          top: tokens.spacePaddingBlockDefault,
          bottom: tokens.spacePaddingBlockDefault,
        ),
        OudsListItemContentAlignment.top => (
          top: tokens.spacePaddingBlockTopAlignmentTopCounterweightDefault,
          bottom: tokens.spacePaddingBlockDefault,
        ),
      },
      OudsListItemSize.smallSize => switch (widget.contentAlignment) {
        OudsListItemContentAlignment.center => (
          top: tokens.spacePaddingBlockSmall,
          bottom: tokens.spacePaddingBlockSmall,
        ),
        OudsListItemContentAlignment.top => (
          top: tokens.spacePaddingBlockTopAlignmentTopCounterweightSmall,
          bottom: tokens.spacePaddingBlockSmall,
        ),
      },
    };
  }

  /// Returns the horizontal padding based on edgeToEdge setting.
  /// When [edgeToEdge] is true, uses grid margin (full width).
  /// When false, uses the component's spacePaddingInline token.
  double _horizontalPadding(OudsListItemTokens tokens) {
    return widget.edgeToEdge
        ? OudsTheme.of(context).gridScheme(context).margin
        : tokens.spacePaddingInline;
  }

  Border? _resolveBorder({
    required OudsColorScheme colorScheme,
    required OudsListItemTokens tokens,
    required OudsListItemDecoration decoration,
    required OudsListItemControlState state,
  }) {
    if (_isFocused && _isInteractive) {
      return Border.all(
        color: colorScheme.actionFocus,
        width: tokens.borderWidthDefault,
      );
    }

    return switch (decoration) {
      OudsListItemDecorationOutlined() => Border.all(
        color: _enable ? colorScheme.borderDefault : colorScheme.actionDisabled,
        width: tokens.borderWidthDefault,
      ),
      OudsListItemDecorationOutlinedOnInteraction() => switch (state) {
        OudsListItemControlState.hovered ||
        OudsListItemControlState.pressed => Border.all(
          color: colorScheme.borderDefault,
          width: tokens.borderWidthDefault,
        ),
        OudsListItemControlState.enabled ||
        OudsListItemControlState.disabled ||
        OudsListItemControlState.focused => null,
      },
      OudsListItemDecorationNone() ||
      OudsListItemDecorationBackground() ||
      OudsListItemDecorationBackgroundOnInteraction() => null,
    };
  }

  BorderRadius? _resolveBorderRadius({
    required OudsListItemTokens tokens,
    required OudsListItemDecoration decoration,
  }) {
    final hasContainedDecoration = switch (decoration) {
      OudsListItemDecorationBackground() ||
      OudsListItemDecorationBackgroundOnInteraction() ||
      OudsListItemDecorationOutlined() ||
      OudsListItemDecorationOutlinedOnInteraction() => true,
      OudsListItemDecorationNone() => false,
    };

    if (!widget.card && !_isFocused && !hasContainedDecoration) {
      return null;
    }

    final radius = widget.card
        ? switch (OudsThemeConfigModel.of(context)?.cardItem?.rounded ?? true) {
            true => tokens.borderRadiusRounded,
            false => tokens.borderRadiusDefault,
          }
        : tokens.borderRadiusDefault;

    return BorderRadius.circular(radius);
  }

  /// Caps a custom Content slot to [OudsListItemTokens.sizeMaxSizeLeadingTrailingSlot]
  /// on both dimensions.
  ///
  /// Shared by the leading and trailing Content variants; typed slots
  /// (icon, image, flag, avatar…) keep their own token-based sizing.
  static Widget _buildContentSlot(BuildContext context, Widget content) {
    final maxSize = OudsTheme.of(context)
        .componentsTokens(context)
        .controlListItem
        .sizeMaxSizeLeadingTrailingSlot;
    return ConstrainedBox(
      constraints: BoxConstraints(maxWidth: maxSize, maxHeight: maxSize),
      child: content,
    );
  }

  // -------------------------------------------------------------------------
  // Leading builder
  // -------------------------------------------------------------------------

  /// Converts an [OudsListItemLeading] data object into its rendered widget.
  ///
  /// Handles icons (with dynamic size), images (with format support), flags,
  /// avatars and custom builders.
  /// Respects the [enable] state for color opacity adjustments.
  static Widget _buildLeading(
    BuildContext context,
    OudsListItemLeading leading, {
    required bool enable,
    required OudsListItemControlState state,
    required OudsListItemContentAlignment contentAlignment,
    required OudsListItemSize size,
  }) {
    return switch (leading) {
      OudsListItemLeadingContent(:final builder) => _buildContentSlot(
        context,
        builder(context, state),
      ),
      OudsListItemLeadingIcon(:final iconStatus, :final size) =>
        // Icon container: dynamic size based on icon size.
        // Wrap in Semantics to vocalize functional status (Warning, Negative, Info).
        _buildIconContainer(
          context,
          _wrapWithStatusSemantics(
            context,
            OudsListItemAssetBuilder.buildIcon(
              context,
              iconStatus,
              enable: enable,
              size: size.assetSize,
            ),
            iconStatus,
          ),
          size.assetSize,
        ),
      OudsListItemLeadingImage(
        :final asset,
        :final provider,
        :final placeholder,
        :final semanticsLabel,
        :final size,
        :final format,
        :final rounded,
      ) =>
        // Image container: dynamic dimensions based on size and format
        _buildImageContainer(
          context,
          OudsListItemAssetBuilder.buildImageSlot(
            context,
            asset: asset,
            provider: provider,
            placeholder: placeholder,
            semanticsLabel: semanticsLabel,
            size: size.assetSize,
            format: format,
            rounded: rounded,
          ),
          size,
          format,
        ),
      // TODO[v1.0]: Uncomment when flag support is implemented.
      // Flag container: width is hardcoded (no sizeFlagWidth token available),
      // OudsListItemLeadingFlag(:final flag) => _buildFlagContainer(
      //   context,
      //   flag,
      // ),
      // TODO[v1.0]: Uncomment when avatar support is implemented.
      // OudsListItemLeadingAvatar(:final avatar) => avatar,
      // Custom: flexible container
      OudsListItemLeadingCustom(:final builder) => builder(
        context,
        enable: enable,
      ),
    };
  }

  /// Builds an image container sized to [size] and [format].
  ///
  /// The height always comes from the [size] token
  /// ([OudsListItemAssetSize.medium] / `.large` / `.extraLarge`); the width is
  /// derived from that height using [format]'s ratio (1:1 for square, 16:9 for widescreen).
  static Widget _buildImageContainer(
    BuildContext context,
    Widget image,
    OudsListItemImageSize size,
    OudsListItemImageFormat format,
  ) {
    final height = size.assetSize.value(context);
    // For widescreen format, use ceilToDouble to get an exact float width
    // (e.g., 56 × 16/9 = 99.55px → 100px instead of 99.55px).
    final width = (format == OudsListItemImageFormat.square)
        ? height * format.ratio
        : (height * format.ratio).ceilToDouble();

    return SizedBox(width: width, height: height, child: image);
  }

  /// Builds an icon container with dimensions based on icon size.
  static Widget _buildIconContainer(
    BuildContext context,
    Widget icon,
    OudsListItemAssetSize size,
  ) {
    // Icon container uses token-defined dimensions
    final dimension = size.value(context);
    return SizedBox(width: dimension, height: dimension, child: icon);
  }

  // TODO[v1.0]: Uncomment when flag support is implemented.
  // /// Builds a flag container.
  // ///
  // /// Width is hardcoded ([_kFlagWidth], no dedicated size token available),
  // /// height comes from the [OudsListItemTokens.sizeFlagHeight] token.
  // /// Shared by both leading and trailing flag slots.
  // static Widget _buildFlagContainer(BuildContext context, Widget flag) {
  //   return SizedBox(
  //     width: _kFlagWidth,
  //     height: OudsTheme.of(
  //       context,
  //     ).componentsTokens(context).controlListItem.sizeFlagHeight,
  //     child: flag,
  //   );
  // }

  // -------------------------------------------------------------------------
  // Trailing builder
  // -------------------------------------------------------------------------

  /// Converts an [OudsListItemTrailing] data object into its rendered widget.
  ///
  /// Handles text variants (label, muted, strong), badges, tags, icons,
  /// images, flags, avatars and custom builders.
  /// Respects the [enable] state for color opacity adjustments.
  static Widget _buildTrailing(
    BuildContext context,
    OudsListItemTrailing trailing, {
    required bool enable,
    required OudsListItemControlState state,
    required OudsListItemContentAlignment contentAlignment,
    required OudsListItemSize size,
  }) {
    return switch (trailing) {
      OudsListItemTrailingContent(:final builder) => _buildContentSlot(
        context,
        builder(context, state),
      ),
      OudsListItemTrailingText(:final textType) => _buildTrailingText(
        context,
        textType,
        enable,
        contentAlignment: contentAlignment,
        size: size,
      ),
      OudsListItemTrailingBadge(:final badge) => badge(enable),
      OudsListItemTrailingTag(:final tag) => tag(enable),
      OudsListItemTrailingIcon(:final iconStatus, :final size) =>
        // Icon container: dynamic size based on icon size.
        // Wrap in Semantics to vocalize functional status (Warning, Negative, Info).
        _buildIconContainer(
          context,
          _wrapWithStatusSemantics(
            context,
            OudsListItemAssetBuilder.buildIcon(
              context,
              iconStatus,
              enable: enable,
              size: size.assetSize,
            ),
            iconStatus,
          ),
          size.assetSize,
        ),
      OudsListItemTrailingImage(
        :final asset,
        :final provider,
        :final placeholder,
        :final semanticsLabel,
        :final size,
        :final format,
        :final rounded,
      ) =>
        // Image container: dynamic dimensions based on size and format
        _buildImageContainer(
          context,
          OudsListItemAssetBuilder.buildImageSlot(
            context,
            asset: asset,
            provider: provider,
            placeholder: placeholder,
            semanticsLabel: semanticsLabel,
            size: size.assetSize,
            format: format,
            rounded: rounded,
          ),
          size,
          format,
        ),
      // TODO[v1.0]: Uncomment when flag support is implemented.
      // OudsListItemTrailingFlag(:final flag) => _buildFlagContainer(
      //   context,
      //   flag,
      // ),
      // TODO[v1.0]: Uncomment when avatar support is implemented.
      // OudsListItemTrailingAvatar(:final avatar) => avatar,
      OudsListItemTrailingCustom(:final builder) => builder(
        context,
        enable: enable,
      ),
    };
  }

  /// Renders the text-trailing variant — handles all [OudsListItemTrailingTextType] combinations.
  ///
  /// Maps text style (label, muted, strong) to appropriate colors and typography.
  /// Handles single and double-line text layouts (label + extraLabel).
  ///
  /// When [contentAlignment] is [OudsListItemContentAlignment.top], applies the
  /// same top-alignment counterweight token as the leading/content text slots,
  /// selected from the item's own [size].
  static Widget _buildTrailingText(
    BuildContext context,
    OudsListItemTrailingTextType textType,
    bool enable, {
    required OudsListItemContentAlignment contentAlignment,
    required OudsListItemSize size,
  }) {
    final tokens = OudsTheme.of(context)
        .componentsTokens(context)
        .controlListItem;
    final typography = OudsTheme.of(context).typographyTokens;
    final foreground = OudsListItemForegroundModifier(context);
    final contentColor = foreground.contentColor(enable);
    final mutedColor = foreground.mutedColor(enable);

    final topPadding = contentAlignment == OudsListItemContentAlignment.top
        ? switch (size) {
            OudsListItemSize.defaultSize =>
              tokens.spacePaddingBlockTopAlignmentTopTextContainerDefault,
            OudsListItemSize.smallSize =>
              tokens.spacePaddingBlockTopAlignmentTopTextContainerSmall,
          }
        : 0.0;

    final content = switch (textType) {
      OudsListItemTrailingLabel(:final text) => Text(
        text,
        style: typography
            .typeLabelDefaultLarge(context)
            .copyWith(color: contentColor),
      ),
      OudsListItemTrailingLabelMuted(:final text) => Text(
        text,
        style: typography
            .typeLabelDefaultLarge(context)
            .copyWith(color: mutedColor),
      ),
      OudsListItemTrailingLabelStrong(:final text) => Text(
        text,
        style: typography
            .typeLabelStrongLarge(context)
            .copyWith(color: contentColor),
      ),
      OudsListItemTrailingLabelAndExtraLabel(:final text, :final extraLabel) =>
        Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.end,
          children: [
            Text(
              text,
              style: typography
                  .typeLabelDefaultLarge(context)
                  .copyWith(color: contentColor),
            ),
            Text(
              extraLabel,
              style: typography
                  .typeLabelStrongMedium(context)
                  .copyWith(color: contentColor),
            ),
          ],
        ),
    };

    return Padding(
      padding: EdgeInsets.only(top: topPadding),
      child: content,
    );
  }

  // -------------------------------------------------------------------------
  // Navigation indicator
  // -------------------------------------------------------------------------

  /// Builds the navigation indicator (chevron or external-link icon).
  ///
  /// When [enable] is `false`, the indicator uses [contentDisabled] so it
  /// remains visible (just dimmed) — instead of the potentially transparent
  /// [actionDisabled] color. Resolves the correct asset based on the indicator type.
  ///
  /// When [contentAlignment] is [OudsListItemContentAlignment.top], applies
  /// the same top padding as the content column to align the indicator with
  /// the first line of text.
  Widget _buildIndicator(
    BuildContext context,
    OudsListItemControlState state,
    String packageName, {
    required OudsListItemContentAlignment contentAlignment,
    required OudsListItemSize size,
  }) {
    const indicatorSize = OudsListItemAssetSize.small;

    // Apply the same top padding as the content column when alignment is top.
    // This aligns the indicator (12px) with the first line of text.
    final listItemTokens = OudsTheme.of(context)
        .componentsTokens(context)
        .controlListItem;
    final topPadding = contentAlignment == OudsListItemContentAlignment.top
        ? (size == OudsListItemSize.defaultSize
              ? listItemTokens
                    .spacePaddingBlockTopAlignmentTopTextContainerDefault
              : listItemTokens
                    .spacePaddingBlockTopAlignmentTopTextContainerSmall)
        : 0.0;

    return Padding(
      padding: EdgeInsets.only(top: topPadding),
      child: switch (widget.indicator) {
        OudsListItemIndicatorNext() =>
          OudsListItemAssetBuilder.buildIndicatorIcon(
            context,
            AppAssets.icons.componentListItemNext,
            indicatorSize,
            state,
            packageName,
            enable: _enable,
          ),
        OudsListItemIndicatorPrevious() =>
          OudsListItemAssetBuilder.buildIndicatorIcon(
            context,
            AppAssets.icons.componentListItemPrevious,
            indicatorSize,
            state,
            packageName,
            enable: _enable,
          ),
        OudsListItemIndicatorExternal() =>
          OudsListItemAssetBuilder.buildIndicatorIcon(
            context,
            AppAssets.icons.componentListItemExternalLink,
            indicatorSize,
            state,
            packageName,
            enable: _enable,
          ),
      },
    );
  }

  /// Wraps [child] in a [Semantics] widget when [iconStatus] carries an
  /// accessibility label.
  ///
  /// When the icon status is Warning, Negative, or Info, adds a semantic label
  /// so screen readers announce the status.
  static Widget _wrapWithStatusSemantics(
    BuildContext context,
    Widget child,
    OudsIconStatus iconStatus,
  ) {
    final l10n = OudsLocalizations.of(context);
    final String? label = switch (iconStatus) {
      Neutral() => iconStatus.semanticsLabel,
      Accent() => iconStatus.semanticsLabel,
      Warning() => l10n?.core_common_warning_a11y,
      Negative() => l10n?.core_common_error_a11y,
      Info() => l10n?.core_common_info_a11y,
      _ => null,
    };

    if (label == null) return child;

    return Semantics(label: label, child: child);
  }

  // -------------------------------------------------------------------------
  // Content column
  // -------------------------------------------------------------------------

  /// Renders the center content column with overline, label, extra-label and description.
  ///
  /// Applies typography and colors from tokens. Respects [boldLabel] to use
  /// strong typography. Labels use the default content color; overline and
  /// description use the muted color (see [_buildOverline], [_buildLabel],
  /// [_buildExtraLabel] and [_buildDescription]).
  ///
  /// When [contentAlignment] is [OudsListItemContentAlignment.top], an extra
  /// top padding ([OudsListItemTokens.spacePaddingBlockTopAlignmentTopTextContainerDefault]
  /// / `...Small`) is applied on top of the row-level counterweight padding,
  /// so the first line of text aligns visually with the leading/trailing assets.
  Widget _buildContent(BuildContext context, OudsListItemControlState state) {
    final tokens = OudsTheme.of(context)
        .componentsTokens(context)
        .controlListItem;
    final topPadding =
        widget.contentAlignment == OudsListItemContentAlignment.top
        ? switch (widget.size) {
            OudsListItemSize.defaultSize =>
              tokens.spacePaddingBlockTopAlignmentTopTextContainerDefault,
            OudsListItemSize.smallSize =>
              tokens.spacePaddingBlockTopAlignmentTopTextContainerSmall,
          }
        : 0.0;

    return Padding(
      padding: EdgeInsets.only(top: topPadding),
      child: Column(
        mainAxisAlignment: _contentMainAxisAlignment(),
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          if (widget.overline != null) _buildOverline(widget.overline!),
          if (widget.labelContent != null)
            widget.labelContent!(context, state)
          else
            _buildLabel(widget.label!),
          if (widget.extraLabel != null && widget.extraLabel!._isNotEmpty)
            _buildExtraLabel(widget.extraLabel!),
          if (widget.description != null && widget.description!._isNotEmpty)
            _buildDescription(widget.description!),
          if (widget.belowTextContent != null)
            widget.belowTextContent!(context, state),
        ],
      ),
    );
  }

  // -------------------------------------------------------------------------
  // Text fields
  // -------------------------------------------------------------------------
  // One builder per field. Each field has a default color (_contentColor or
  // _mutedColor) resolved from the rendered text's own context, so it follows
  // theme tweaks (such as invert) around the item.
  //
  // Color precedence, while the item is enabled:
  //   1. segment color (OudsAnnotatedText.withColor)
  //   2. field color (OudsListItemText.color)
  //   3. field default color
  // When the item is disabled, the default color becomes contentDisabled and
  // forces every segment (rules 1 and 2 no longer apply).

  /// Overline: small muted text.
  Widget _buildOverline(OudsListItemText text) => ListItemMarkdownScope(
    allowStrong: false,
    colorBuilder: widget.enable ? null : _mutedColor,
    child: OudsLabelText.rich(
      text: text.text,
      size: OudsLabelTextSize.small,
      weight: OudsTextWeight.moderate,
      colorBuilder: (context) {
        if (widget.enable && text.color != null) return text.color!;
        return _mutedColor(context);
      },
    ),
  );

  /// Label: large text, optionally bold ([boldLabel]).
  Widget _buildLabel(OudsListItemText text) => ListItemMarkdownScope(
    allowStrong: false,
    colorBuilder: widget.enable ? null : _contentColor,
    child: OudsLabelText.rich(
      text: text.text,
      size: OudsLabelTextSize.large,
      weight: widget.boldLabel
          ? OudsTextWeight.strong
          : OudsTextWeight.defaultWeight,
      colorBuilder: (context) {
        if (widget.enable && text.color != null) return text.color!;
        return _contentColor(context);
      },
    ),
  );

  /// Extra label: medium strong text.
  Widget _buildExtraLabel(OudsListItemText text) => ListItemMarkdownScope(
    allowStrong: false,
    colorBuilder: widget.enable ? null : _contentColor,
    child: OudsLabelText.rich(
      text: text.text,
      size: OudsLabelTextSize.medium,
      weight: OudsTextWeight.strong,
      colorBuilder: (context) {
        if (widget.enable && text.color != null) return text.color!;
        return _contentColor(context);
      },
    ),
  );

  /// Description: medium muted text, interprets `**strong**` Markdown.
  Widget _buildDescription(OudsListItemText text) => ListItemMarkdownScope(
    allowStrong: true,
    colorBuilder: widget.enable ? null : _mutedColor,
    child: OudsLabelText.rich(
      text: text.text,
      size: OudsLabelTextSize.medium,
      weight: OudsTextWeight.defaultWeight,
      colorBuilder: (context) {
        if (widget.enable && text.color != null) return text.color!;
        return _mutedColor(context);
      },
    ),
  );

  /// Helper text: medium muted text, interprets `**strong**` Markdown.
  /// Unlike the other fields it always uses the muted color, even when
  /// [OudsListItemText.color] is set.
  Widget _buildHelperText(OudsListItemText text) => ListItemMarkdownScope(
    allowStrong: true,
    colorBuilder: _mutedColor,
    child: OudsLabelText.rich(
      text: text.text,
      size: OudsLabelTextSize.medium,
      weight: OudsTextWeight.defaultWeight,
      colorBuilder: _mutedColor,
    ),
  );

  /// Default color of primary fields (label, extra label): `contentDefault`,
  /// or `contentDisabled` when the item is disabled.
  Color _contentColor(BuildContext context) =>
      OudsListItemForegroundModifier(context).contentColor(widget.enable);

  /// Default color of secondary fields (overline, description, helper text):
  /// `contentMuted`, or `contentDisabled` when the item is disabled.
  Color _mutedColor(BuildContext context) =>
      OudsListItemForegroundModifier(context).mutedColor(widget.enable);
}

/// Text and its optional color for a list or card item text field.
///
/// Use the default constructor for a string, or [OudsListItemText.rich] for
/// independently colored [OudsAnnotatedText] segments. Both constructors
/// support the same Markdown and render through [OudsLabelText.rich].
///
/// ## Typography
///
/// The item controls the base size and weight. When [color] is omitted, the
/// field keeps its default content or muted color.
///
/// ## Markdown
///
/// - Descriptions and helper text interpret `**strong**` (Label/Medium/Strong),
///   including nested occurrences.
/// - Label, extra label and overline display Markdown literally and keep their
///   component-defined base styles.
/// - Other Markdown markers stay visible, with no decoration or link action.
/// - Use emphasis sparingly; the message must be understandable without
///   emphasis or color.
///
/// ## Colors
///
/// - Use color sparingly and consistently for semantic meaning, not decoration.
/// - [color] and annotated segment colors must be OUDS **content** color tokens
///   (`content*` from `OudsTheme.of(context).colorScheme(context)`), never
///   background, surface or action tokens, nor hardcoded colors.
///
/// ## Example
///
/// ```dart
/// OudsListItemText(
///   text: 'Payment problems',
///   color: OudsTheme.of(context).colorScheme(context).contentStatusNegative,
/// )
/// ```

@immutable
class OudsListItemText {
  /// Creates text supporting `**strong**` in descriptions and helper text only.
  ///
  /// ```dart
  /// OudsListItemText(text: 'Activated on **24 July**')
  /// ```
  const OudsListItemText({required String text, this.color})
    : _plainText = text,
      _annotatedText = null;

  /// Creates annotated text rendered by [OudsLabelText.rich].
  ///
  /// In enabled, color fields, segment colors take precedence over [color]
  /// and are resolved from the
  /// consuming Typography widget's context on each build. Keep each pair of
  /// `**strong**` markers within one appended segment.
  ///
  /// ```dart
  /// OudsListItemText.rich(
  ///   text: buildOudsAnnotatedText((builder) {
  ///     builder.append('Activated on ');
  ///     builder.withColor(
  ///       (context) => OudsTheme.of(context)
  ///           .colorScheme(context).contentStatusPositive,
  ///       () => builder.append('**24 July**'),
  ///     );
  ///   }),
  /// )
  /// ```
  const OudsListItemText.rich({required OudsAnnotatedText text, this.color})
    : _plainText = '',
      _annotatedText = text;

  final String _plainText;
  final OudsAnnotatedText? _annotatedText;

  bool get _isNotEmpty =>
      _annotatedText?.plainText.isNotEmpty ?? _plainText.isNotEmpty;

  /// Typography annotations, including optional strong Markdown and colors.
  ///
  /// Returns the supplied annotations for [OudsListItemText.rich], or wraps the
  /// string in an uncolored segment for the default constructor. Markdown
  /// markers are retained here and interpreted only when rendered.
  OudsAnnotatedText get text =>
      _annotatedText ??
      buildOudsAnnotatedText((builder) => builder.append(_plainText));

  /// Optional whole-text color; segment annotations may override it.
  /// Neither field nor segment colors apply when used as helper text.
  /// Disabled items use the disabled content color instead of any override.
  ///
  /// Use an appropriate OUDS content color token, not an arbitrary color.
  /// Ensure sufficient contrast against the actual background in all supported
  /// themes and states. Color must not be the only way to convey meaning.
  final Color? color;
}
