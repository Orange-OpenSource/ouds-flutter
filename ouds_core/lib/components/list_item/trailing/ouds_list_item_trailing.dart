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

import 'package:material_ui/material_ui.dart';
import 'package:ouds_core/components/avatar/ouds_avatar.dart';
// TODO[v1.0]: Uncomment when avatar support is implemented.
// import 'package:ouds_core/components/avatar/ouds_avatar.dart';
import 'package:ouds_core/components/common/ouds_icon_status.dart';
// TODO[v1.0]: Uncomment when flag support is implemented.
// import 'package:ouds_core/components/flag/ouds_flag.dart';
import 'package:ouds_core/components/list_item/internal/ouds_list_item_state.dart';
import 'package:ouds_core/components/list_item/internal/ouds_list_item_types.dart';

/// Base sealed class for the trailing slot of an [OudsListItem].
///
/// Each subclass is a **data class** — it holds configuration only.
/// Rendering is handled by `_buildTrailing` inside [OudsListItem].
sealed class OudsListItemTrailing {
  /// Creates a trailing-slot configuration.
  const OudsListItemTrailing();
}

// ---------------------------------------------------------------------------
// Text
// ---------------------------------------------------------------------------

/// Discriminates between the text style variants for [OudsListItemTrailingText].
sealed class OudsListItemTrailingTextType {
  /// Creates a trailing text-style configuration.
  const OudsListItemTrailingTextType();
}

/// Default label style on the trailing side.
///
/// Use for standard secondary information that should remain clearly readable
/// without drawing more attention than the primary label.
class OudsListItemTrailingLabel extends OudsListItemTrailingTextType {
  /// The trailing text to render.
  final String text;

  /// Creates a default trailing-label configuration.
  const OudsListItemTrailingLabel(this.text);
}

/// Muted (secondary) label style on the trailing side.
///
/// Use for low-priority metadata that supports the item but is not essential
/// to its immediate understanding.
class OudsListItemTrailingLabelMuted extends OudsListItemTrailingTextType {
  /// The trailing text to render.
  final String text;

  /// Creates a muted trailing-label configuration.
  const OudsListItemTrailingLabelMuted(this.text);
}

/// Bold (strong) label style on the trailing side.
///
/// Use when the trailing value requires additional visual emphasis, for
/// example when users need to compare important values across a navigation
/// list.
class OudsListItemTrailingLabelStrong extends OudsListItemTrailingTextType {
  /// The trailing text to render.
  final String text;

  /// Creates a strong trailing-label configuration.
  const OudsListItemTrailingLabelStrong(this.text);
}

/// Stacked label + extra-label on the trailing side.
class OudsListItemTrailingLabelAndExtraLabel
    extends OudsListItemTrailingTextType {
  /// The primary trailing text to render.
  final String text;

  /// The secondary strong text displayed with [text].
  final String extraLabel;

  /// Creates a stacked trailing-text configuration.
  const OudsListItemTrailingLabelAndExtraLabel(this.text, this.extraLabel);
}

/// Trailing text slot — renders a single or stacked text using [textType].
///
/// Example:
/// ```dart
/// OudsListItemTrailingText(OudsListItemTrailingLabel('99€'))
/// OudsListItemTrailingText(OudsListItemTrailingLabelAndExtraLabel('99€', 'TTC'))
/// ```
class OudsListItemTrailingText extends OudsListItemTrailing {
  /// The trailing text variant to render.
  final OudsListItemTrailingTextType textType;

  /// Creates a trailing text configuration.
  const OudsListItemTrailingText(this.textType);
}

// ---------------------------------------------------------------------------
// Badge & tag
// ---------------------------------------------------------------------------

/// Trailing badge slot.
///
/// Accepts a `Widget Function(bool enable)` builder so the list item can
/// forward its own `enable` state into the badge's `enabled` parameter.
///
/// Example:
/// ```dart
/// OudsListItemTrailingBadge(
///   (enable) => OudsBadge.standard(status: Info(), semanticsLabel: 'badge', enabled: enable),
/// )
/// ```
class OudsListItemTrailingBadge extends OudsListItemTrailing {
  /// Builder used to render the badge with the current enabled state.
  final Widget Function(bool enable) badge;

  /// Creates a trailing badge configuration.
  const OudsListItemTrailingBadge(this.badge);
}

/// Trailing tag slot.
///
/// Accepts a `Widget Function(bool enable)` builder so the list item can
/// forward its own `enable` state into the tag's `enabled` parameter.
///
/// Example:
/// ```dart
/// OudsListItemTrailingTag(
///   (enable) => OudsTag.text(label: 'Label', status: Positive(), enabled: enable),
/// )
/// ```
class OudsListItemTrailingTag extends OudsListItemTrailing {
  /// Builder used to render the tag with the current enabled state.
  final Widget Function(bool enable) tag;

  /// Creates a trailing tag configuration.
  const OudsListItemTrailingTag(this.tag);
}

// ---------------------------------------------------------------------------
// Icon
// ---------------------------------------------------------------------------

/// Trailing icon slot.
///
/// Use an icon to reinforce the meaning of the item or help users identify
/// a familiar category, object or status.
///
/// Example:
/// ```dart
/// OudsListItemTrailingIcon(Positive())
/// OudsListItemTrailingIcon(Neutral(icon: 'assets/star.svg'), size: OudsListItemIconSize.large)
/// ```
class OudsListItemTrailingIcon extends OudsListItemTrailing {
  /// The icon status that drives both the asset and its color.
  ///
  /// Functional statuses ([Positive], [Info], [Warning], [Negative]) use fixed
  /// icons. The contextual status ([Neutral]) accepts a custom icon asset
  /// path. [Accent] is not supported in list item icon slots.
  final OudsIconStatus iconStatus;

  /// Size of the icon. Defaults to [OudsListItemIconSize.medium].
  ///
  /// - [OudsListItemIconSize.medium]: Preferred for standard and compact items
  ///   when the icon provides secondary visual support.
  /// - [OudsListItemIconSize.large]: Use when the icon needs stronger prominence
  ///   or when the item has multiline content or additional information.
  final OudsListItemIconSize size;

  /// Creates a trailing icon configuration.
  ///
  /// Throws an [AssertionError] if [iconStatus] is [Accent].
  const OudsListItemTrailingIcon(
    this.iconStatus, {
    this.size = OudsListItemIconSize.medium,
  }) : assert(
         iconStatus is! Accent,
         'Accent is not supported in list item icon slots. '
         'Use Neutral with a custom icon instead.',
       );
}

// ---------------------------------------------------------------------------
// Image & flag
// ---------------------------------------------------------------------------

/// Trailing image slot.
///
/// The image comes either from a local [asset] or from an asynchronous
/// source ([NetworkImage], [MemoryImage] or any custom [ImageProvider])
/// via the `provider` named constructor — the Flutter counterpart of passing
/// an async `Painter` on Android.
///
/// Example:
/// ```dart
/// OudsListItemTrailingImage(
///   asset: 'assets/images/photo.jpg',
///   semanticsLabel: 'Product photo',
///   size: OudsListItemImageSize.large,
///   format: OudsListItemImageFormat.widescreen,
///   rounded: true,
/// )
/// // Asynchronous image from the network, with a placeholder shown while
/// // loading (and if loading fails)
/// OudsListItemTrailingImage.provider(
///   provider: NetworkImage('https://example.com/photo.jpg'),
///   semanticsLabel: 'Product photo',
///   placeholder: Image.asset('assets/placeholder.jpg'),
/// )
/// // Or from any other ImageProvider (memory, file, app-provided caching
/// // library), with a custom placeholder
/// OudsListItemTrailingImage.provider(
///   provider: MemoryImage(bytes),
///   placeholder: const ColoredBox(color: Color(0xFFEFEFEF)),
/// )
/// ```
class OudsListItemTrailingImage extends OudsListItemTrailing {
  /// Path to the image asset (raster or SVG).
  ///
  /// Mutually exclusive with [provider] — set by the default constructor.
  final String? asset;

  /// Image provider for an image loaded asynchronously or from a non-asset
  /// source ([NetworkImage], [MemoryImage] or any custom provider).
  ///
  /// Mutually exclusive with [asset] — set by the `provider` named constructor.
  final ImageProvider? provider;

  /// Widget displayed in place of the image while [provider] is loading and
  /// if loading fails. Ignored for asset images.
  ///
  /// When `null`, the image background color is shown as a plain placeholder.
  final Widget? placeholder;

  /// Accessibility description of the image for screen readers.
  ///
  /// When `null`, the image is excluded from the accessibility tree.
  final String? semanticsLabel;

  /// Size of the image. Defaults to [OudsListItemImageSize.medium].
  ///
  /// - [OudsListItemImageSize.medium]: Use in compact or information-dense
  ///   lists where the image remains secondary to the text.
  /// - [OudsListItemImageSize.large]: Use in standard content lists where
  ///   visual identification is important.
  /// - [OudsListItemImageSize.extraLarge]: Use when the image is a significant
  ///   part of the content, such as a product or media preview.
  final OudsListItemImageSize size;

  /// Aspect-ratio format. Defaults to [OudsListItemImageFormat.square].
  ///
  /// - [OudsListItemImageFormat.square] (1:1): Use for square visual content
  ///   such as products, logos, album covers or profile-related imagery.
  /// - [OudsListItemImageFormat.widescreen] (16:9): Use for landscape content
  ///   such as editorial images or wide media thumbnails.
  final OudsListItemImageFormat format;

  /// Whether the image is displayed with rounded corners. Defaults to `false`.
  ///
  /// The corner style should reflect the type of content and remain consistent
  /// with the visual language used elsewhere in the product.
  ///
  /// - `false`: Displays the image with square corners.
  /// - `true`: Displays the image with rounded corners.
  final bool rounded;

  /// Creates a trailing image configuration from a local asset.
  const OudsListItemTrailingImage({
    required String this.asset,
    this.semanticsLabel,
    this.size = OudsListItemImageSize.medium,
    this.format = OudsListItemImageFormat.square,
    this.rounded = false,
  }) : provider = null,
       placeholder = null;

  /// Creates a trailing image configuration from any [ImageProvider]
  /// ([NetworkImage], [MemoryImage] or a provider supplied by the app).
  ///
  /// [placeholder] is shown while the image is loading and if loading fails;
  /// when `null`, the image background color shows through instead.
  ///
  /// ```dart
  /// OudsListItemTrailingImage.provider(
  ///   provider: NetworkImage('https://example.com/photo.jpg'),
  ///   semanticsLabel: 'Product photo',
  ///   placeholder: Image.asset('assets/placeholder.jpg'),
  /// )
  /// ```
  const OudsListItemTrailingImage.provider({
    required this.provider,
    this.semanticsLabel,
    this.size = OudsListItemImageSize.medium,
    this.format = OudsListItemImageFormat.square,
    this.rounded = false,
    this.placeholder,
  }) : asset = null;
}

// TODO[v1.0]: Uncomment when flag support is implemented.
// /// Trailing flag slot — renders an [OudsFlag] on the trailing side of the row.
// ///
// /// Pass an [OudsFlag] with the desired country code. The flag is resized to
// /// match the list item token dimensions, whatever its intrinsic size.
// ///
// /// Example:
// /// ```dart
// /// OudsListItemTrailingFlag(OudsFlag('fr'))
// /// OudsListItemTrailingFlag(OudsFlag('gb'))
// /// ```
// class OudsListItemTrailingFlag extends OudsListItemTrailing {
//   /// The flag widget to display.
//   final OudsFlag flag;
//
//   /// Creates a trailing flag configuration.
//   const OudsListItemTrailingFlag(this.flag);
// }

// ---------------------------------------------------------------------------
// Avatar
// ---------------------------------------------------------------------------

// TODO[v1.0]: Uncomment when avatar support is implemented.
// /// Trailing avatar slot.
// ///
// /// Example:
// /// ```dart
// /// OudsListItemTrailingAvatar(OudsAvatar(monogram: 'JD'))
// /// ```
// class OudsListItemTrailingAvatar extends OudsListItemTrailing {
//   /// The avatar widget to display.
//   final OudsAvatar avatar;
//
//   /// Creates a trailing avatar configuration.
//   const OudsListItemTrailingAvatar(this.avatar);
// }

// ---------------------------------------------------------------------------
// Custom
// ---------------------------------------------------------------------------

/// A custom trailing slot with a widget builder function.
///
/// Used internally by [OudsSmallListItem] to adapt its own trailing types.
class OudsListItemTrailingCustom extends OudsListItemTrailing {
  /// Builder used to render the custom trailing content.
  final Widget Function(BuildContext context, {bool enable}) builder;

  /// Creates a custom trailing configuration.
  const OudsListItemTrailingCustom(this.builder);
}

/// A fully custom trailing slot.
///
/// Use it for custom trailing content that cannot be represented by the other
/// available trailing types. It provides flexibility for specific product
/// requirements, but it should be used as an exception rather than the default
/// solution.
///
/// The [builder] receives the current [OudsListItemControlState] so the custom
/// content can adapt its appearance (e.g. opacity, color) to the item's
/// interaction state.
///
/// The rendered content is capped to the `sizeMaxSizeLeadingTrailingSlot`
/// component token on both dimensions (96 dp on Orange, 72 dp on Orange
/// Compact).
///
/// Example:
/// ```dart
/// OudsListItemTrailingContent(
///   (context, state) => MyCustomTrailingWidget(enabled: state != OudsListItemControlState.disabled),
/// )
/// ```
class OudsListItemTrailingContent extends OudsListItemTrailing {
  /// Builder used to render the custom trailing content with the current [OudsListItemControlState].
  final Widget Function(BuildContext context, OudsListItemControlState state)
  builder;

  /// Creates a trailing content configuration.
  const OudsListItemTrailingContent(this.builder);
}
