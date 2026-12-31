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

/// Distribution options for [OudsLineTabs].
enum Distribution {
  /// Tabs are justified (equal width, non-scrollable).
  justified,

  /// Tabs are start aligned (natural width, scrollable).
  startAligned,
}

/// Type alias for [Distribution].
typedef OudsLineTabsDistribution = Distribution;
