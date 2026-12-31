// /*
//  * // Software Name: OUDS Flutter
//  * // SPDX-FileCopyrightText: Copyright (c) Orange SA
//  * // SPDX-License-Identifier: MIT
//  * //
//  * // This software is distributed under the MIT license,
//  * // the text of which is available at https://opensource.org/license/MIT/
//  * // or see the "LICENSE" file for more details.
//  * //
//  * // Software description: Flutter library of reusable graphical components
//  * //
//  */
//
/// {@category Tabs}
library;

import 'package:material_ui/material_ui.dart';
import 'package:ouds_core/components/common/ouds_icon.dart';

///Base sealed class for the visual slot (icon, image, or widget) of an [OudsTab].
///
///
sealed class OudsTabAsset {
  const OudsTabAsset();
}

/// Icon visual slot for [OudsTab].
///
/// Displays a vector icon using a predefined, fixed size.
class OudsTabIcon extends OudsTabAsset {
  /// The OUDS icon to display.
  final OudsIcon icon;

  const OudsTabIcon(this.icon);
}

/// Image visual slot for [OudsTab].
class OudsTabImage extends OudsTabAsset {
  final String? asset;
  final ImageProvider? provider;
  final Widget? placeholder;
  final String? semanticsLabel;
  final bool rounded;

  /// Creates a tabs image configuration from a local asset.
  ///
  /// Displays a bitmap (jpeg, png) image using a predefined, fixed size.
  /// An additional Rounded corner option controls whether the image corners are rounded (True) or square (False).
  const OudsTabImage({
    required String this.asset,
    this.semanticsLabel,
    this.rounded = false,
  }) : provider = null,
       placeholder = null;

  /// Creates a tabs image configuration from any [ImageProvider].
  const OudsTabImage.provider({
    required this.provider,
    this.semanticsLabel,
    this.rounded = false,
    this.placeholder,
  }) : asset = null;
}

/// Custom visual content slot for [OudsTab].
///
/// Provides a flexible content area allowing designers to insert their
/// own asset and freely define its size.
class OudsTabWidget extends OudsTabAsset {
  final Widget Function(BuildContext context) builder;
  final String? semanticsLabel;

  const OudsTabWidget(this.builder, {this.semanticsLabel});
}
