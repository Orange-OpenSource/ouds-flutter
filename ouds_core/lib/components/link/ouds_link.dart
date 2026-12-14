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

/// {@category Link}
library;

import 'package:flutter/foundation.dart';
import 'package:material_ui/material_ui.dart';
import 'package:flutter_svg/svg.dart';
import 'package:ouds_core/components/common/ouds_border.dart';
import 'package:ouds_core/components/common/ouds_icon.dart';
import 'package:ouds_core/components/control/internal/interaction/ouds_inherited_interaction_model.dart';
import 'package:ouds_core/components/link/internal/ouds_link_control_state.dart';
import 'package:ouds_core/components/link/internal/ouds_link_size_modifier.dart';
import 'package:ouds_core/components/link/internal/ouds_link_status_modifier.dart';
import 'package:ouds_core/components/link/internal/ouds_link_text_style_modifier.dart';
import 'package:ouds_core/components/skeleton/internal/ouds_skeleton_layout.dart';
import 'package:ouds_core/components/utilities/app_assets.dart';
import 'package:ouds_core/l10n/gen/ouds_localizations.dart';
import 'package:ouds_theme_contract/ouds_theme.dart';

///The [OudsLinkLayout] defines the layout of the link's content.
///
/// This enum controls whether the link displays text, text and icon, previous or next.
@Deprecated(
  'OudsLinkLayout is deprecated and will be removed in a future version. '
  'Use the dedicated OudsLink.icon, OudsLink.previous, OudsLink.next constructors instead. '
  ' a new indicator added OudsLink.external.',
)
enum OudsLinkLayout { textOnly, textAndIcon, back, next }

/// @nodoc
/// this is an internal enum should not be exposed to the user
/// Represents the type of chevron displayed in an [OudsLink].
enum OudsLinkIndicator {
  /// Used for "backward" navigation. Positioned before the label, it features a "chevron left" icon, which is not customizable.
  previous,

  /// Used in a standard navigation context. Positioned after the label, it features a "chevron right" icon, which is not customizable.
  next,

  /// Used to navigate outside the current product, service or application. The external navigation indicator informs users that the destination belongs to another context.
  external,
}

/// The [OudsLinkSize] defines the link's visual size.
enum OudsLinkSize { defaultSize, small }

/// The [OudsLinkDensity] defines the link's density
enum OudsLinkDensity {
  /// This is the default density of the component, recommended for most interfaces and primary navigation contexts.
  ///
  /// This density which is used for the vast majority of applications, provides a comfortable touch target that meets accessibility recommendations.
  defaultDensity,

  /// Reduces the vertical footprint while preserving the same interaction and visual behavior.
  ///
  /// Use in dense layouts where space is limited and a smaller touch target is acceptable (desktop or pointer-based contexts).
  compact,
}

/// [OUDS Link design guidelines](https://r.orange.fr/r/S-ouds-doc-link)
///
/// **Reference design version : 2.4.0**
///
/// Link is a UI element that allows to navigate from one location to another, either within the same page
/// or across different pages in the same resource, or to an external resource. Link's primary function is navigation
/// and it communicates its interactive nature visually and semantically.
///
///
/// parameters :
/// - [size] : The size of the link, [OudsLinkSize] such as small or default, to fit various visual needs.
/// - [density] : The density of the link, [OudsLinkDensity] such as compact or default.
/// - [label] : A text to display in link component.
/// - [icon] : An optional [OudsIcon] to display within the link (used with [OudsLink.icon]).
/// - [onPressed]: Callback invoked when the link is clicked.
/// - [skeleton]: Whether to display a skeleton in place of the link.
///
/// [OudsLink] provides a dedicated named constructor for every supported variant:
/// - The default (unnamed) constructor renders a text-only link.
/// - [OudsLink.icon] renders a label with a custom icon.
/// - [OudsLink.previous] renders a "backward" navigation link with a leading chevron.
/// - [OudsLink.next] renders a "forward" navigation link with a trailing chevron.
/// - [OudsLink.external] renders a link navigating outside the current context, with a trailing indicator.
///
/// ### You can use [OudsLink] component in your project, customizing parameters as needed :
///
/// ### Small Text only :
///
/// This is the default layout of the component.
///
/// ```dart
/// OudsLink(
///       label: 'Label',
///       size: OudsLinkSize.small,
///       onPressed: () {}
///     );
/// ```
///
/// ### Link with Icon :
///
/// Creates an [OudsLink] displaying its [label] alongside a custom [icon].
///
/// ```dart
/// OudsLink.icon(
///       label: 'Label',
///       icon: OudsIcon('assets/ic_heart.svg'),
///       onPressed: () {}
///     );
/// ```
///
/// ### Next :
///
/// Creates an [OudsLink] used for standard navigation, displaying a
/// trailing chevron after the [label].
///
/// ```dart
/// OudsLink.next(
///       label: 'Label',
///       onPressed: () {}
///     );
/// ```
///
/// ### Previous :
///
/// Creates an [OudsLink] used for "backward" navigation, displaying a
/// leading chevron before the [label].
/// ```dart
/// OudsLink.previous(
///       label: 'Label',
///       onPressed: () {}
///     );
/// ```
///
/// ### External :
///
/// Creates an [OudsLink] used to navigate outside the current product, service or application.
/// The external navigation indicator informs users that the destination belongs to another context.
///
/// ```dart
/// OudsLink.external(
///       label: 'Label',
///       onPressed: () {}
///     );
/// ```
///
/// ### Compact density link :
///
/// Reduces the link's minimum height and block padding, useful in dense layouts.
///
/// ```dart
/// OudsLink(
///       label: 'Label',
///       density: OudsLinkDensity.compact,
///       onPressed: () {}
///     );
/// ```
///
/// ### Link with Skeleton :
///
/// Displays a skeleton in place of the link while its content is loading.
///
/// ```dart
/// OudsLink(
///       label: 'Label',
///       onPressed: () {},
///       skeleton: true,
///     );
/// ```
///
///
class OudsLink extends StatefulWidget {
  final String label;
  @Deprecated(
    'This parameter is deprecated and will be removed in a future version. Use the dedicated OudsLink.icon constructor instead with new object OudsIcon.',
  )
  final OudsIcon? icon;
  @Deprecated(
    'OudsLinkLayout is deprecated and will be removed in a future version. '
    'Use the dedicated OudsLink.icon, OudsLink.previous, OudsLink.next or '
    'OudsLink.external constructors instead.',
  )
  final OudsLinkLayout layout;
  final OudsLinkSize size;
  final OudsLinkDensity density;
  final VoidCallback? onPressed;

  /// Whether to display the link's skeleton.
  final bool skeleton;

  final OudsLinkIndicator? _indicator;

  /// Creates a text-only [OudsLink].
  ///
  /// - [label] : The text displayed by the link. Required, non-empty; wraps
  ///   onto multiple lines automatically if it doesn't fit the available width.
  /// - [layout] : Deprecated `OudsLinkLayout` (`textOnly`, `textAndIcon`,
  ///   `back`, `next`). Use [OudsLink.icon], [OudsLink.previous], [OudsLink.next]
  ///   or [OudsLink.external] instead. Defaults to [OudsLinkLayout.textOnly].
  /// - [size] : The size of the link, [OudsLinkSize.defaultSize] or
  ///   [OudsLinkSize.small], controlling text style and touch target dimensions.
  ///   Defaults to [OudsLinkSize.defaultSize].
  /// - [density] : The density of the link, [OudsLinkDensity.defaultDensity]
  ///   or [OudsLinkDensity.compact], controlling the minimum height and block
  ///   padding. Defaults to [OudsLinkDensity.defaultDensity].
  /// - [onPressed] : Callback invoked when the link is tapped or activated
  ///   (keyboard/screen reader). When `null`, the link is rendered and
  ///   announced as disabled and cannot receive focus.
  /// - [icon] : Deprecated [OudsIcon] used to display a custom icon
  ///   alongside the [label] when combined with `layout: OudsLinkLayout.textAndIcon`.
  ///   Use [OudsLink.icon] instead.
  const OudsLink({
    super.key,
    required this.label,
    @Deprecated(
      'This parameter is deprecated and will be removed in a future version. Use the dedicated OudsLink.icon constructor instead with new object OudsIcon.',
    )
    this.icon,
    @Deprecated(
      'OudsLinkLayout is deprecated and will be removed in a future version. '
      'Use the dedicated OudsLink.icon, OudsLink.previous, OudsLink.next or '
      'OudsLink.external constructors instead.',
    )
    this.layout = OudsLinkLayout.textOnly,
    this.size = OudsLinkSize.defaultSize,
    this.density = OudsLinkDensity.defaultDensity,
    this.onPressed,
    this.skeleton = false,
  }) : _indicator = null;

  /// Creates an [OudsLink] displaying its [label] alongside a custom [icon].
  ///
  /// - [key] : Controls how one widget replaces another widget in the tree.
  /// - [label] : The text displayed by the link. Required, non-empty; wraps
  ///   onto multiple lines automatically if it doesn't fit the available width.
  /// - [icon] : Icon displayed in the link that can be used to indicate the destination or type of content being referenced.
  ///   displayed alongside the [label]. Its size automatically adapts to [size]. Its [OudsIcon.tinted]
  ///   property controls whether the icon is tinted with the theme color (defaults to `true`);
  ///   set it to `false` to keep the icon's original colors (e.g. for multi-color or brand icons), in
  ///   that case ensure sufficient contrast with the background for accessibility reasons.
  /// - [size] : The size of the link, [OudsLinkSize.defaultSize] or
  ///   [OudsLinkSize.small], controlling text style, icon size and touch
  ///   target dimensions. Defaults to [OudsLinkSize.defaultSize].
  /// - [density] : The density of the link, [OudsLinkDensity.defaultDensity]
  ///   or [OudsLinkDensity.compact], controlling the minimum height and block
  ///   padding. Defaults to [OudsLinkDensity.defaultDensity].
  /// - [onPressed] : Callback invoked when the link is tapped or activated
  ///   (keyboard/screen reader). When `null`, the link is rendered and
  ///   announced as disabled and cannot receive focus.
  const OudsLink.icon({
    super.key,
    required this.label,
    required this.icon,
    this.size = OudsLinkSize.defaultSize,
    this.density = OudsLinkDensity.defaultDensity,
    this.onPressed,
    this.skeleton = false,
  }) : _indicator = null,
       layout = OudsLinkLayout.textAndIcon;

  /// Creates an [OudsLink] used for "backward" navigation, displaying a
  /// leading chevron before the [label].
  ///
  /// - [key] : Controls how one widget replaces another widget in the tree.
  /// - [label] : The text displayed by the link. Required, non-empty; wraps
  ///   onto multiple lines automatically if it doesn't fit the available width.
  /// - [size] : The size of the link, [OudsLinkSize.defaultSize] or
  ///   [OudsLinkSize.small], controlling text style, chevron size and touch
  ///   target dimensions. Defaults to [OudsLinkSize.defaultSize].
  /// - [density] : The density of the link, [OudsLinkDensity.defaultDensity]
  ///   or [OudsLinkDensity.compact], controlling the minimum height and block
  ///   padding. Defaults to [OudsLinkDensity.defaultDensity].
  /// - [onPressed] : Callback invoked when the link is tapped or activated
  ///   (keyboard/screen reader), typically to navigate back. When `null`,
  ///   the link is rendered and announced as disabled and cannot receive focus.
  ///
  /// The leading chevron icon is fixed and cannot be customized (unlike
  /// [OudsLink.icon]).
  const OudsLink.previous({
    super.key,
    required this.label,
    this.size = OudsLinkSize.defaultSize,
    this.density = OudsLinkDensity.defaultDensity,
    this.onPressed,
    this.skeleton = false,
  }) : icon = null,
       _indicator = OudsLinkIndicator.previous,
       layout = OudsLinkLayout.back;

  /// Creates an [OudsLink] used for standard navigation, displaying a
  /// trailing chevron after the [label].
  ///
  /// - [key] : Controls how one widget replaces another widget in the tree.
  /// - [label] : The text displayed by the link. Required, non-empty; wraps
  ///   onto multiple lines automatically if it doesn't fit the available width.
  /// - [size] : The size of the link, [OudsLinkSize.defaultSize] or
  ///   [OudsLinkSize.small], controlling text style, chevron size and touch
  ///   target dimensions. Defaults to [OudsLinkSize.defaultSize].
  /// - [density] : The density of the link, [OudsLinkDensity.defaultDensity]
  ///   or [OudsLinkDensity.compact], controlling the minimum height and block
  ///   padding. Defaults to [OudsLinkDensity.defaultDensity].
  /// - [onPressed] : Callback invoked when the link is tapped or activated
  ///   (keyboard/screen reader), typically to navigate forward. When `null`,
  ///   the link is rendered and announced as disabled and cannot receive focus.
  ///
  /// The trailing chevron icon is fixed and cannot be customized (unlike
  /// [OudsLink.icon]).
  const OudsLink.next({
    super.key,
    required this.label,
    this.size = OudsLinkSize.defaultSize,
    this.density = OudsLinkDensity.defaultDensity,
    this.onPressed,
    this.skeleton = false,
  }) : icon = null,
       _indicator = OudsLinkIndicator.next,
       layout = OudsLinkLayout.next;

  /// Creates an [OudsLink] navigating outside the current product, service or
  /// application, displaying a trailing external indicator after the [label].
  ///
  /// - [key] : Controls how one widget replaces another widget in the tree.
  /// - [label] : The text displayed by the link. Required, non-empty; wraps
  ///   onto multiple lines automatically if it doesn't fit the available width.
  /// - [size] : The size of the link, [OudsLinkSize.defaultSize] or
  ///   [OudsLinkSize.small], controlling text style, indicator size and touch
  ///   target dimensions. Defaults to [OudsLinkSize.defaultSize].
  /// - [density] : The density of the link, [OudsLinkDensity.defaultDensity]
  ///   or [OudsLinkDensity.compact], controlling the minimum height and block
  ///   padding. Defaults to [OudsLinkDensity.defaultDensity].
  /// - [onPressed] : Callback invoked when the link is tapped or activated
  ///   (keyboard/screen reader), typically to open the external destination.
  ///   When `null`, the link is rendered and announced as disabled and
  ///   cannot receive focus.
  ///
  /// The trailing external icon informs users that the destination belongs
  /// to another context; it is fixed and cannot be customized (unlike
  /// [OudsLink.icon]).
  const OudsLink.external({
    super.key,
    required this.label,
    this.size = OudsLinkSize.defaultSize,
    this.density = OudsLinkDensity.defaultDensity,
    this.onPressed,
    this.skeleton = false,
  }) : icon = null,
       _indicator = OudsLinkIndicator.external,
       layout = OudsLinkLayout.next;

  @override
  State<OudsLink> createState() => _OudsLinkState();
}

class _OudsLinkState extends State<OudsLink> {
  late FocusNode _focusNode;
  bool _isHovered = false;
  bool _isFocused = false;
  bool _isPressed = false;

  /// Initializes the focus node, listening for focus changes.
  @override
  void initState() {
    super.initState();
    _focusNode = FocusNode()
      ..addListener(() => _handleFocusChange(_focusNode.hasFocus));
  }

  @override
  void dispose() {
    _focusNode.dispose();
    super.dispose();
  }

  /// Updates [_isFocused] based on the focus node state, and forces it back
  /// to `false` when the link is disabled (no [OudsLink.onPressed] callback).
  void _handleFocusChange(bool focus) {
    if (widget.onPressed == null) _isFocused = false;
    setState(() => _isFocused = focus);
  }

  /// Builds the link's inner content (label plus, depending on the variant,
  /// a leading or trailing icon/chevron), dispatching to the right layout
  /// helper based on the resolved indicator/layout for this [widget].
  Widget _buildLinkContent(BuildContext context) {
    final isDisabled = widget.onPressed == null;
    final interactionModelHover = OudsInheritedInteractionModel.of(
      context,
      InteractionAspect.hover,
    );
    final interactionModelPressed = OudsInheritedInteractionModel.of(
      context,
      InteractionAspect.pressed,
    );
    final isHovered = interactionModelHover?.state.isHovered ?? false;
    final isPressed = interactionModelPressed?.state.isPressed ?? false;

    final linkStateDeterminer = OudsLinkControlStateDeterminer(
      enabled: !isDisabled,
      isPressed: _isPressed || isPressed,
      isHovered: isHovered || _isHovered,
      isFocused: _isFocused,
    );

    final linkControlState = linkStateDeterminer.determineControlState();
    final linkStatusModifier = OudsLinkStatusModifier(context);
    final linkSizeModifier = OudsLinkSizeModifier(context);
    final linkTextStyleModifier = OudsLinkTextStyleModifier(context);

    //case link with text only
    if (widget._indicator == null &&
        widget.icon == null &&
        widget.layout == OudsLinkLayout.textOnly) {
      return _buildLabelText(
        linkControlState,
        linkStatusModifier,
        linkTextStyleModifier,
      );
      //case link with text and icon
    } else if ((widget._indicator == null && widget.icon != null) ||
        (widget._indicator != null &&
            widget._indicator == OudsLinkIndicator.previous)) {
      return _buildTextIconOrPreviousContent(
        linkControlState,
        linkStatusModifier,
        linkTextStyleModifier,
        linkSizeModifier,
      );
    } else if (widget._indicator != null &&
        widget._indicator != OudsLinkIndicator.previous) {
      return _getNextOrExternalContent(
        linkControlState,
        linkStatusModifier,
        linkTextStyleModifier,
        linkSizeModifier,
      );
      //deprecated enum , will be removed
    } else {
      switch (widget.layout) {
        case OudsLinkLayout.textOnly:
          return _buildLabelText(
            linkControlState,
            linkStatusModifier,
            linkTextStyleModifier,
          );
        case OudsLinkLayout.next:
          return _getNextOrExternalContent(
            linkControlState,
            linkStatusModifier,
            linkTextStyleModifier,
            linkSizeModifier,
          );
        case OudsLinkLayout.back:
        case OudsLinkLayout.textAndIcon:
          return _buildTextIconOrPreviousContent(
            linkControlState,
            linkStatusModifier,
            linkTextStyleModifier,
            linkSizeModifier,
          );
      }
    }
  }

  /// Builds the [OudsLink] widget tree: wraps [_buildLinkContent] with
  /// accessibility [Semantics] (link role/state) and the interactive
  /// container (focus, hover, press handling and constraints).
  @override
  Widget build(BuildContext context) {
    final isDisabled = widget.onPressed == null;
    final linkSizeModifier = OudsLinkSizeModifier(context);

    return OudsSkeletonLayout(
      visible: widget.skeleton,
      hasSecurityMargin: false,

      /// Builds the main link container with proper constraints
      content: (context) => Semantics(
        enabled: !isDisabled,
        link: true,
        // the link role is not read by talkback so we define it in value
        value: defaultTargetPlatform == TargetPlatform.android
            ? OudsLocalizations.of(context)?.core_link_trait_a11y
            : null,
        child: _buildLinkContainer(
          context,
          child: _buildLinkContent(context),
          linkSizeModifier: linkSizeModifier,
          isDisabled: isDisabled,
        ),
      ),
    );
  }

  /// Returns the [Text] widget shared by every layout, applying the
  /// appropriate text style, color and decoration based on the link state.
  Widget _buildLabelText(
    OudsLinkControlState linkControlState,
    OudsLinkStatusModifier linkStatusModifier,
    OudsLinkTextStyleModifier linkTextStyleModifier,
  ) {
    final textAndIconColor = linkStatusModifier.getTextAndIconColor(
      linkControlState,
    );
    return Text(
      widget.label,
      textAlign: TextAlign.start,
      style: linkTextStyleModifier
          .buildLinkTextStyle(size: widget.size)
          .copyWith(
            color: textAndIconColor,
            decoration: linkTextStyleModifier.getTextDecorationStatus(
              linkControlState,
              (widget._indicator == null && widget.icon == null) ||
                  widget.layout == OudsLinkLayout.textOnly,
            ),
            decorationColor: textAndIconColor,
          ),
    );
  }

  /// Returns a [Text.rich] for a link with `next`/`external` layout, with the
  /// chevron or external indicator inlined right after the last character of
  /// the [label] (as a [WidgetSpan]), so it naturally follows the text flow
  /// even when the label wraps onto several lines, instead of being pinned
  /// to a fixed trailing column.
  Widget _getNextOrExternalContent(
    OudsLinkControlState linkControlState,
    OudsLinkStatusModifier linkStatusModifier,
    OudsLinkTextStyleModifier linkTextStyleModifier,
    OudsLinkSizeModifier linkSizeModifier,
  ) {
    final textAndIconColor = linkStatusModifier.getTextAndIconColor(
      linkControlState,
    );
    final textStyle = linkTextStyleModifier
        .buildLinkTextStyle(size: widget.size)
        .copyWith(
          color: textAndIconColor,
          decoration: linkTextStyleModifier.getTextDecorationStatus(
            linkControlState,
            false,
          ),
          decorationColor: textAndIconColor,
        );
    final columnGap = linkSizeModifier.getSizeColumnGap(
      widget.size,
      widget.layout,
      widget._indicator,
      widget.icon?.assetsName,
    )!;

    // A WidgetSpan is laid out as an independent replacement object, so a
    // word joiner between the label and the icon does not prevent a line
    // break. The last word is therefore bundled with the icon inside a single
    // WidgetSpan, so they always wrap together as one atomic unit. Its width
    // is capped to the available width so a very long word wraps instead of
    // overflowing.
    final label = widget.label;
    final lastSpaceIndex = label.lastIndexOf(' ');
    final leadingText = lastSpaceIndex == -1
        ? ''
        : label.substring(0, lastSpaceIndex + 1);
    final lastWord = lastSpaceIndex == -1
        ? label
        : label.substring(lastSpaceIndex + 1);

    // The label direction wins over the ambient one so that an Arabic label
    // displayed in a left-to-right app keeps its words in reading order.
    final textDirection = _labelTextDirection(label);

    return LayoutBuilder(
      builder: (context, constraints) {
        final content = Text.rich(
          textAlign: TextAlign.start,
          TextSpan(
            style: textStyle,
            children: [
              if (leadingText.isNotEmpty) TextSpan(text: leadingText),
              WidgetSpan(
                alignment: PlaceholderAlignment.baseline,
                baseline: TextBaseline.alphabetic,
                child: ConstrainedBox(
                  constraints: BoxConstraints(maxWidth: constraints.maxWidth),
                  child: Text.rich(
                    TextSpan(
                      text: lastWord,
                      children: [
                        WidgetSpan(
                          alignment: PlaceholderAlignment.middle,
                          child: Padding(
                            padding: EdgeInsetsDirectional.only(
                              start: columnGap,
                            ),
                            child: _buildIcon(
                              context,
                              widget.icon?.assetsName,
                              linkControlState,
                              widget.layout,
                              widget.size,
                              widget._indicator,
                            ),
                          ),
                        ),
                      ],
                    ),
                    style: textStyle,
                  ),
                ),
              ),
            ],
          ),
        );
        return textDirection == null
            ? content
            : Directionality(textDirection: textDirection, child: content);
      },
    );
  }

  /// Returns the direction implied by the first strong character of [label],
  /// or `null` when it matches the ambient direction or cannot be determined.
  TextDirection? _labelTextDirection(String label) {
    final ambient = Directionality.of(context);
    for (final rune in label.runes) {
      final isRtl =
          (rune >= 0x0590 && rune <= 0x08FF) ||
          (rune >= 0xFB1D && rune <= 0xFDFF) ||
          (rune >= 0xFE70 && rune <= 0xFEFF);
      final isLtr =
          (rune >= 0x41 && rune <= 0x5A) ||
          (rune >= 0x61 && rune <= 0x7A) ||
          (rune >= 0xC0 && rune <= 0x24F);
      if (isRtl || isLtr) {
        final direction = isRtl ? TextDirection.rtl : TextDirection.ltr;
        return direction == ambient ? null : direction;
      }
    }
    return null;
  }

  /// Returns a Row widget for a link with `textAndIcon` or `back` layout,
  /// including the icon and label, properly aligned and spaced.
  Widget _buildTextIconOrPreviousContent(
    OudsLinkControlState linkControlState,
    OudsLinkStatusModifier linkStatusModifier,
    OudsLinkTextStyleModifier linkTextStyleModifier,
    OudsLinkSizeModifier linkSizeModifier,
  ) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.center,
      spacing: linkSizeModifier.getSizeColumnGap(
        widget.size,
        widget.layout,
        widget._indicator,
        widget.icon?.assetsName,
      )!,
      children: [
        if (widget.layout == OudsLinkLayout.back ||
            widget.layout == OudsLinkLayout.textAndIcon ||
            widget._indicator == OudsLinkIndicator.previous ||
            widget.icon != null)
          _buildIcon(
            context,
            widget.icon?.assetsName,
            linkControlState,
            widget.layout,
            widget.size,
            widget._indicator,
          ),
        Flexible(
          child: _buildLabelText(
            linkControlState,
            linkStatusModifier,
            linkTextStyleModifier,
          ),
        ),
      ],
    );
  }

  /// Wraps [child] in a sized/padded [Container] with an [InkWell] handling
  /// tap, hover and press interactions, and draws the focus border(s) when
  /// the link is focused.
  Widget _buildLinkContainer(
    BuildContext context, {
    required Widget child,
    required OudsLinkSizeModifier linkSizeModifier,
    required bool isDisabled,
  }) {
    final minHeightAndWidth = linkSizeModifier.getMinWidthAndHeight(
      widget.size,
      widget.density,
    );

    final theme = OudsTheme.of(context);
    final colorScheme = theme.colorScheme(context);
    final borderTokens = theme.borderTokens;

    return _isFocused
        ? Stack(
            clipBehavior: Clip
                .none, // Allows the border to overflow slightly if necessary.
            alignment: Alignment.center,
            children: [
              Container(
                constraints: BoxConstraints(
                  minHeight: minHeightAndWidth[OudsLinkDimensions.height.name]!,
                  minWidth: minHeightAndWidth[OudsLinkDimensions.width.name]!,
                ),
                padding: linkSizeModifier.getPadding(
                  widget.size,
                  widget.density,
                ),
                decoration: BoxDecoration(
                  border: OudsBorder().borderAll(
                    width: borderTokens.widthFocusInset,
                    color: colorScheme.borderFocusInset,
                  ),
                ),
                child: InkWell(
                  onTap: widget.onPressed,
                  focusNode: _focusNode,
                  canRequestFocus: !isDisabled,
                  splashColor: Colors.transparent,
                  highlightColor: Colors.transparent,
                  focusColor: Colors.transparent,
                  hoverColor: Colors.transparent,
                  onHover: (hovering) {
                    if (!isDisabled) setState(() => _isHovered = hovering);
                  },
                  onHighlightChanged: (highlighted) {
                    if (!isDisabled) setState(() => _isPressed = highlighted);
                  },
                  child: Stack(clipBehavior: Clip.none, children: [child]),
                ),
              ),
              // The focus border, drawn on top.
              // IgnorePointer prevents this border from intercepting clicks.
              Positioned.fill(
                //the focus border should be outside
                left: -borderTokens.widthFocus / 2,
                right: -borderTokens.widthFocus / 2,
                bottom: -borderTokens.widthFocus / 2,
                top: -borderTokens.widthFocus / 2,
                child: IgnorePointer(
                  child: Container(
                    decoration: BoxDecoration(
                      border: OudsBorder().borderAll(
                        color: colorScheme.borderFocus,
                        width: borderTokens.widthFocus / 2,
                      ),
                    ),
                    child: Container(
                      decoration: BoxDecoration(
                        border: OudsBorder().borderAll(
                          color: colorScheme.borderFocusInset,
                          width: borderTokens.widthFocusInset,
                        ),
                      ),
                    ),
                  ),
                ),
              ),
            ],
          )
        : Container(
            constraints: BoxConstraints(
              minHeight: minHeightAndWidth[OudsLinkDimensions.height.name]!,
              minWidth: minHeightAndWidth[OudsLinkDimensions.width.name]!,
            ),
            padding: linkSizeModifier.getPadding(widget.size, widget.density),
            child: InkWell(
              onTap: widget.onPressed,
              focusNode: _focusNode,
              canRequestFocus: !isDisabled,
              splashColor: Colors.transparent,
              highlightColor: Colors.transparent,
              focusColor: Colors.transparent,
              hoverColor: Colors.transparent,
              onHover: (hovering) {
                if (!isDisabled) setState(() => _isHovered = hovering);
              },
              onHighlightChanged: (highlighted) {
                if (!isDisabled) setState(() => _isPressed = highlighted);
              },
              child: Stack(clipBehavior: Clip.none, children: [child]),
            ),
          );
  }

  /// Renders the icon/chevron as an [SvgPicture], resolving its asset via
  /// [_getIcon] when no custom [assetName] is provided, and applying a
  /// tint color unless the custom icon's [OudsIcon.tinted] is `false`.
  ///
  /// The next/previous/external chevron is scaled with the system text
  /// scale factor, clamped between `1.0×` and `2.0×`, so it stays legible
  /// when the user increases the system font size.
  Widget _buildIcon(
    BuildContext context,
    String? assetName,
    OudsLinkControlState controlItemState,
    OudsLinkLayout layout,
    OudsLinkSize size,
    OudsLinkIndicator? indicator,
  ) {
    final statusModifier = OudsLinkStatusModifier(context);
    final sizeModifier = OudsLinkSizeModifier(context);
    final iconSize = sizeModifier.getIconSize(size);
    final isIcon = assetName != null || layout == OudsLinkLayout.textAndIcon;

    final baseWidth = iconSize[OudsLinkDimensions.width.name];
    final baseHeight = iconSize[OudsLinkDimensions.height.name];
    // Only the chevron (next/previous/external) grows with the text scale,
    // the custom "textAndIcon" icon keeps its fixed token size.
    final textScaleFactor = MediaQuery.textScalerOf(context)
        .scale(1.0)
        .clamp(1.0, 2.0);
    final scaledWidth = !isIcon && baseWidth != null
        ? baseWidth * textScaleFactor
        : baseWidth;
    final scaledHeight = !isIcon && baseHeight != null
        ? baseHeight * textScaleFactor
        : baseHeight;

    final svgIcon = SvgPicture.asset(
      excludeFromSemantics: true,
      assetName ?? _getIcon(layout, indicator)!,
      package: assetName == null ? OudsTheme.of(context).packageName : null,
      width: scaledWidth,
      height: scaledHeight,
      fit: BoxFit.contain,
      colorFilter:
          assetName != null && widget.icon != null && !widget.icon!.tinted
          ? null
          : ColorFilter.mode(
              !isIcon
                  ? statusModifier.getArrowColor(controlItemState)
                  : statusModifier.getTextAndIconColor(controlItemState),
              BlendMode.srcIn,
            ),
      matchTextDirection: true,
    );

    return Container(
      color: widget.icon != null && widget.icon!.tinted
          ? null
          : widget.icon?.backgroundColor,

      child: svgIcon,
    );
  }

  /// Return the icon based on link layout
  String? _getIcon(OudsLinkLayout layout, OudsLinkIndicator? indicator) {
    //new API
    if (indicator != null) {
      switch (indicator) {
        case OudsLinkIndicator.next:
          return AppAssets.icons.componentLinkNext;
        case OudsLinkIndicator.previous:
          return AppAssets.icons.componentLinkPrevious;
        case OudsLinkIndicator.external:
          return AppAssets.icons.componentLinkExternal;
      }
    }
    //old API
    switch (layout) {
      case OudsLinkLayout.textOnly:
        throw UnimplementedError("Error status for textOnly is not relevant");
      case OudsLinkLayout.textAndIcon:
        throw UnimplementedError(
          "Error status for textAndIcon is not relevant",
        ); // it will be implemented from user
      case OudsLinkLayout.next:
        return AppAssets.icons.componentLinkNext;
      case OudsLinkLayout.back:
        return AppAssets.icons.componentLinkPrevious;
    }
  }
}
