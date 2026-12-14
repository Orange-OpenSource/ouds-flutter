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

import 'dart:core';
import 'package:ouds_flutter_demo/ui/utilities/component_life_cycle.dart';
import 'package:material_ui/material_ui.dart';

/// An entry registered in the demo app component list.
///
/// A component exposes either a single demo screen ([SingleScreenComponent])
/// or a list of variant demo screens ([VariantListComponent]). Registering a
/// component with neither is impossible by construction.
sealed class Component {
  const Component(
      this.title,
      this.customComponent,
      this.description,
      this.type,
      );

  final String title;
  final Widget? customComponent;
  final String description;
  final ComponentType type;
}

/// A component registered with one demo [screen].
class SingleScreenComponent extends Component {
  const SingleScreenComponent(
      super.title,
      super.customComponent,
      super.description,
      super.type,
      this.screen,
      );

  final Widget screen;
}

/// A component registered with a list of variant demo screens.
class VariantListComponent extends Component {
  const VariantListComponent(
      super.title,
      super.customComponent,
      super.description,
      super.type,
      this.variants,
      );

  final List<VariantComponent> variants;
}

class VariantComponent {
  String title;
  Widget screen;

  VariantComponent(this.title, this.screen);
}

