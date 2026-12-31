//
// Software Name: OUDS Flutter
// SPDX-FileCopyrightText: Copyright (c) Orange SA
// SPDX-License-Identifier: MIT
//
// This software is distributed under the MIT license,
// the text of which is available at https://opensource.org/license/MIT/
// or see the "LICENSE" file for more details.
//
// Software description: Flutter library of reusable graphical components
//

import 'package:material_ui/material_ui.dart';
import 'package:ouds_core/components/common/ouds_icon.dart';
import 'package:ouds_core/components/tabs/ouds_tab_enum.dart';
import 'package:ouds_core/components/tabs/ouds_tab_asset.dart';
import 'package:ouds_flutter_demo/ui/components/tabs/tabs_customization.dart';
import 'package:ouds_flutter_demo/ui/theme/theme_controller.dart';
import 'package:ouds_flutter_demo/ui/utilities/app_assets.dart';
import 'package:ouds_flutter_demo/ui/utilities/customizable/tinted_enum.dart';
import 'package:ouds_theme_contract/ouds_theme.dart';

class TabsCustomizationUtils {
  /// Determines the icon to display based on the selected layout.
  ///
  /// Uses a single-color, theme-tintable asset when [ButtonCustomizationState.isTinted]
  /// is true, or a multi-color asset kept as-is (untinted) otherwise. This mirrors
  /// the behavior used in the Link component demo.
  static OudsTabAsset? getIcon(
    BuildContext context,
    TabsCustomizationState? customizationState,
    ThemeController themeController,
    String semanticsLabel,
  ) {
    final textOnly =
        customizationState?.selectedLayout == OudsTabLayout.textOnly;

    final assetOnly =
        customizationState?.selectedLayout == OudsTabLayout.assetOnly;

    if (!textOnly) {
      final isTinted =
          customizationState?.selectedTintedIcon == TintedEnum.tinted;
      final iconSemanticsLabel = assetOnly ? semanticsLabel : null;
      final roundedImage = customizationState?.roundedImage;

      return switch (customizationState?.selectedIconType ??
          TabsDemoIconType.icon) {
        TabsDemoIconType.icon => OudsTabIcon(
          OudsIcon(
            isTinted
                ? AppAssets.icons.assistanceTipsAndTricks(themeController)
                : AppAssets.icons.icUntintedSquare,
            tinted: isTinted,
            backgroundColor: isTinted
                ? null
                : OudsTheme.of(context)
                      .colorScheme(context)
                      .surfaceBrandPrimary,
            semanticsLabel: iconSemanticsLabel,
          ),
        ),
        TabsDemoIconType.image => OudsTabImage(
          asset: AppAssets.images.ilTopAppBarAvatar,
          semanticsLabel: iconSemanticsLabel,
          rounded: roundedImage ?? false,
        ),
        TabsDemoIconType.content => OudsTabWidget(
          (context) => SizedBox(
            width: 50,
            height: 50,
            child: Image.asset(AppAssets.images.ilTopAppBarAvatar),
          ),
          semanticsLabel: iconSemanticsLabel,
        ),
      };
    }
    return null;
  }
}
