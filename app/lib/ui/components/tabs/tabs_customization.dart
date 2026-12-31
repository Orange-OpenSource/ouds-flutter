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

import 'package:material_ui/material_ui.dart';
import 'package:ouds_flutter_demo/ui/utilities/customizable/customizable_widget_state.dart';
import 'package:ouds_flutter_demo/ui/utilities/customizable/tinted_enum.dart';
import 'package:ouds_core/components/tabs/ouds_tab_enum.dart';

enum TabsDemoIconType { icon, image, content }

enum TabsDemoTintedIcon { tinted, untinted }

/// InheritedWidget to provide Tabs Customization state down the widget tree.
class _TabsCustomization extends InheritedWidget {
  const _TabsCustomization({required super.child, required this.data});

  final TabsCustomizationState data;

  @override
  bool updateShouldNotify(_TabsCustomization oldWidget) => true;
}

/// Tabs customization container widget.
class TabsCustomization extends StatefulWidget {
  const TabsCustomization({super.key, required this.child});

  final Widget child;

  @override
  TabsCustomizationState createState() => TabsCustomizationState();

  static TabsCustomizationState? of(BuildContext context) {
    return (context.dependOnInheritedWidgetOfExactType<_TabsCustomization>())
        ?.data;
  }
}

/// Customization state for [OudsLineTabs].
class TabsCustomizationState
    extends CustomizationWidgetState<TabsCustomization> {
  OudsTabLayout _layout = OudsTabLayout.textOnly;
  bool _gridMargin = true;
  bool _divider = true;
  bool _dividerFullWidth = true;
  bool _skeleton = false;
  bool _roundedImage = false;
  bool _labelStrong = true;
  Distribution _distribution = Distribution.justified;
  TabsDemoIconType _iconType = TabsDemoIconType.icon;
  int _tabCount = 3;
  String _labelText = 'Label';
  String _descriptionText = '';
  TintedEnum _tintedIcon = TintedEnum.tinted;

  final FocusNode labelFocusNode = FocusNode();
  final FocusNode descriptionFocusNode = FocusNode();

  @override
  void dispose() {
    labelFocusNode.dispose();
    descriptionFocusNode.dispose();
    super.dispose();
  }

  OudsTabLayout get selectedLayout => _layout;
  set selectedLayout(OudsTabLayout value) {
    setState(() => _layout = value);
  }

  bool get hasGridMargin => _gridMargin;
  set hasGridMargin(bool value) {
    setState(() => _gridMargin = value);
  }

  bool get hasDivider => _divider;
  set hasDivider(bool value) {
    setState(() => _divider = value);
  }

  bool get hasDividerFullWidth => _dividerFullWidth;
  set hasDividerFullWidth(bool value) {
    setState(() => _dividerFullWidth = value);
  }

  bool get skeletonEnabled => _skeleton;
  set skeletonEnabled(bool value) {
    setState(() => _skeleton = value);
  }

  TabsDemoIconType get selectedIconType => _iconType;
  set selectedIconType(TabsDemoIconType value) {
    setState(() => _iconType = value);
  }

  int get tabCount => _tabCount;
  set tabCount(int value) {
    setState(() => _tabCount = value);
  }

  String get labelText => _labelText;
  set labelText(String value) {
    setState(() => _labelText = value);
  }

  String get descriptionText => _descriptionText;
  set descriptionText(String value) {
    setState(() => _descriptionText = value);
  }

  TintedEnum get selectedTintedIcon => _tintedIcon;
  set selectedTintedIcon(TintedEnum value) {
    setState(() => _tintedIcon = value);
  }

  bool get roundedImage => _roundedImage;
  set roundedImage(bool value) {
    setState(() => _roundedImage = value);
  }

  bool get labelStrong => _labelStrong;
  set labelStrong(bool value) {
    setState(() => _labelStrong = value);
  }

  Distribution get distribution => _distribution;
  set distribution(Distribution value) {
    setState(() => _distribution = value);
  }

  @override
  Widget build(BuildContext context) {
    return _TabsCustomization(data: this, child: widget.child);
  }
}
