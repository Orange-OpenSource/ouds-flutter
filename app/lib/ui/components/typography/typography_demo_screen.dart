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

import 'package:flutter/foundation.dart';
import 'package:material_ui/material_ui.dart';
import 'package:ouds_core/components/typography/ouds_annotated_text.dart';
import 'package:ouds_core/components/typography/ouds_body_text.dart';
import 'package:ouds_core/components/typography/ouds_code_text.dart';
import 'package:ouds_core/components/typography/ouds_display_text.dart';
import 'package:ouds_core/components/typography/ouds_heading_text.dart';
import 'package:ouds_core/components/typography/ouds_label_text.dart';
import 'package:ouds_flutter_demo/l10n/app_localizations.dart';
import 'package:ouds_flutter_demo/main_app_bar.dart';
import 'package:ouds_flutter_demo/ui/components/typography/typography_code_generator.dart';
import 'package:ouds_flutter_demo/ui/components/typography/typography_customization.dart';
import 'package:ouds_flutter_demo/ui/components/typography/typography_enum.dart';
import 'package:ouds_flutter_demo/ui/theme/theme_controller.dart';
import 'package:ouds_flutter_demo/ui/utilities/code.dart';
import 'package:ouds_flutter_demo/ui/utilities/customizable/customizable_chips.dart';
import 'package:ouds_flutter_demo/ui/utilities/customizable/customizable_section.dart';
import 'package:ouds_flutter_demo/ui/utilities/customizable/customizable_switch.dart';
import 'package:ouds_flutter_demo/ui/utilities/customizable/customizable_textfield.dart';
import 'package:ouds_flutter_demo/ui/utilities/detail_screen_header.dart';
import 'package:ouds_flutter_demo/ui/utilities/light_dark_box.dart';
import 'package:ouds_flutter_demo/ui/utilities/reference_design_version_component.dart';
import 'package:ouds_flutter_demo/ui/utilities/sheets_bottom/customize_bottom_sheet.dart';
import 'package:ouds_theme_contract/ouds_component_version.dart';
import 'package:ouds_theme_contract/ouds_theme.dart';
import 'package:provider/provider.dart';
import 'package:url_launcher/url_launcher.dart';

/// This screen displays a typography demo for a given [TypographyVariant] and allows customizing
/// its size and sample text.
class TypographyDemoScreen extends StatefulWidget {
  final TypographyVariant variant;
  final String? previousPageTitle;

  const TypographyDemoScreen({
    super.key,
    required this.variant,
    this.previousPageTitle,
  });

  @override
  State<TypographyDemoScreen> createState() => _TypographyDemoScreenState();
}

String _title(BuildContext context, TypographyVariant variant) {
  switch (variant) {
    case TypographyVariant.display:
      return context.l10n.app_components_typography_display_tech;
    case TypographyVariant.heading:
      return context.l10n.app_components_typography_heading_tech;
    case TypographyVariant.body:
      return context.l10n.app_components_typography_body_tech;
    case TypographyVariant.label:
      return context.l10n.app_components_typography_label_tech;
    case TypographyVariant.code:
      return context.l10n.app_components_typography_code_tech;
  }
}

String _description(BuildContext context, TypographyVariant variant) {
  switch (variant) {
    case TypographyVariant.display:
      return context.l10n.app_components_typography_display_description_text;
    case TypographyVariant.heading:
      return context.l10n.app_components_typography_heading_description_text;
    case TypographyVariant.body:
      return context.l10n.app_components_typography_body_description_text;
    case TypographyVariant.label:
      return context.l10n.app_components_typography_label_description_text;
    case TypographyVariant.code:
      return context.l10n.app_components_typography_code_description_text;
  }
}

class _TypographyDemoScreenState extends State<TypographyDemoScreen> {
  @override
  Widget build(BuildContext context) {
    return TypographyCustomization(
      variant: widget.variant,
      initialText: context.l10n.app_components_common_label_label,
      child: Padding(
        padding: EdgeInsets.only(
          bottom: defaultTargetPlatform == TargetPlatform.android
              ? MediaQuery.of(context).viewPadding.bottom
              : OudsTheme.of(context).spaceScheme(context).paddingBlockNone,
        ),
        child: CustomizeBottomSheet(
          topBar: MainAppBar(
            title: _title(context, widget.variant),
            previousPageTitle: widget.previousPageTitle,
            showBackButton: true,
          ),
          // SafeArea is intentionally not used to allow the TopAppBar blur effect
          // in body content added top padding so the content is not hidden behind the top app bar
          body: _Body(variant: widget.variant),
          title: context.l10n.app_common_customize_label,
          customizationContent: _CustomizationContent(variant: widget.variant),
        ),
      ),
    );
  }
}

/// This widget represents the customization content section that appears in the bottom sheet
class _CustomizationContent extends StatefulWidget {
  final TypographyVariant variant;

  const _CustomizationContent({required this.variant});

  @override
  State<_CustomizationContent> createState() => _CustomizationContentState();
}

class _CustomizationContentState extends State<_CustomizationContent> {
  late final FocusNode labelFocus;

  @override
  void initState() {
    super.initState();
    labelFocus = FocusNode();
  }

  @override
  void dispose() {
    labelFocus.dispose();
    super.dispose();
  }

  /// Clears [TypographyCustomizationState.hasAnnotatedText] when the heading configuration
  /// is incompatible with the active theme's marker support.
  void _enforceAnnotatedTextMarkerExclusivity(BuildContext context) {
    final customizationState = TypographyCustomization.of(context)!;
    final isHeadingLarge =
        widget.variant == TypographyVariant.heading &&
        customizationState.selectedSize == OudsHeadingTextSize.large;
    // The marker is only supported by themes exposing `headingLargeMarker` (Orange, Orange
    // Compact, Wireframe);
    final supportsHeadingMarker = OudsTheme.of(context)
        .componentsTokens(context)
        .typography
        .headingLargeMarker;
    if (supportsHeadingMarker &&
        customizationState.hasMarker &&
        isHeadingLarge &&
        customizationState.hasAnnotatedText) {
      customizationState.hasAnnotatedText = false;
    }
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (mounted) {
        _enforceAnnotatedTextMarkerExclusivity(context);
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    final customizationState = TypographyCustomization.of(context)!;
    // variant code do not have any size, only default size
    final sizes = widget.variant != TypographyVariant.code
        ? customizationState.sizeState.list
        : null;
    final isHeadingLarge =
        widget.variant == TypographyVariant.heading &&
        customizationState.selectedSize == OudsHeadingTextSize.large;
    // The marker is only supported by themes exposing `headingLargeMarker` (Orange, Orange
    // Compact, Wireframe);
    final supportsHeadingMarker = OudsTheme.of(context)
        .componentsTokens(context)
        .typography
        .headingLargeMarker;

    return CustomizableSection(
      children: [
        if (widget.variant != TypographyVariant.code)
          CustomizableChips<Object>(
            title: context.l10n.app_components_common_size_label,
            options: sizes!,
            selectedOption: customizationState.selectedSize!,
            getText: (size) => (size as Enum).formattedName,
            onSelected: (size) {
              setState(() {
                customizationState.selectedSize = size;
                _enforceAnnotatedTextMarkerExclusivity(context);
              });
            },
          ),
        if (hasWeightFor(widget.variant))
          CustomizableChips<OudsTextWeight>(
            title: context.l10n.app_components_typography_weight_tech,
            options: OudsTextWeight.values,
            selectedOption: customizationState.selectedWeight,
            getText: (weight) => weight.formattedName,
            onSelected: (weight) {
              setState(() {
                customizationState.selectedWeight = weight;
              });
            },
          ),
        if (widget.variant == TypographyVariant.heading &&
            supportsHeadingMarker)
          CustomizableSwitch(
            title: context.l10n.app_components_typography_heading_marker_tech,
            value: customizationState.hasMarker,
            onChanged: isHeadingLarge
                ? (value) {
                    setState(() {
                      customizationState.hasMarker = value;
                      _enforceAnnotatedTextMarkerExclusivity(context);
                    });
                  }
                : null,
          ),
        CustomizableSwitch(
          title:
              context.l10n.app_components_typography_annotatedTextExample_tech,
          value: customizationState.hasAnnotatedText,
          onChanged:
              supportsHeadingMarker &&
                  isHeadingLarge &&
                  customizationState.hasMarker
              ? null
              : (value) {
                  setState(() {
                    customizationState.hasAnnotatedText = value;
                  });
                },
        ),
        CustomizableTextField(
          title: context.l10n.app_components_common_label_label,
          text: customizationState.labelText,
          fieldEnable: !customizationState.hasAnnotatedText,
          focusNode: labelFocus,
          fieldType: FieldType.label,
        ),
      ],
    );
  }
}

/// This widget represents the body of the screen where the typography demo and code will be
/// displayed
class _Body extends StatefulWidget {
  final TypographyVariant variant;

  const _Body({required this.variant});

  @override
  State<_Body> createState() => _BodyState();
}

class _BodyState extends State<_Body> {
  @override
  Widget build(BuildContext context) {
    ThemeController? themeController = Provider.of<ThemeController>(
      context,
      listen: false,
    );

    return DetailScreenDescription(
      description: _description(context, widget.variant),
      widget: Column(
        children: [
          _TypographyDemo(variant: widget.variant),
          SizedBox(
            height: themeController.currentTheme
                .spaceScheme(context)
                .fixedMedium,
          ),
          Code(
            code: TypographyCodeGenerator.updateCode(context, widget.variant),
          ),
          ReferenceDesignVersionComponent(version: _versionFor(widget.variant)),
        ],
      ),
    );
  }

  String _versionFor(TypographyVariant variant) {
    switch (variant) {
      case TypographyVariant.display:
        return OudsComponentVersion.typographyDisplay;
      case TypographyVariant.heading:
        return OudsComponentVersion.typographyHeading;
      case TypographyVariant.body:
        return OudsComponentVersion.typographyBody;
      case TypographyVariant.label:
        return OudsComponentVersion.typographyLabel;
      case TypographyVariant.code:
        return OudsComponentVersion.typographyCode;
    }
  }
}

/// This widget demonstrates the behavior and functionality of the selected typography variant.
class _TypographyDemo extends StatefulWidget {
  final TypographyVariant variant;

  const _TypographyDemo({required this.variant});

  @override
  State<_TypographyDemo> createState() => _TypographyDemoState();
}

class _TypographyDemoState extends State<_TypographyDemo> {
  @override
  Widget build(BuildContext context) {
    final customizationState = TypographyCustomization.of(context)!;
    final themeController = Provider.of<ThemeController>(
      context,
      listen: false,
    );

    // Adding post-frame callback to update theme based on customization state
    WidgetsBinding.instance.addPostFrameCallback((_) {
      themeController.setOnColoredSurface(customizationState.hasOnColoredBox);
    });

    if (customizationState.hasAnnotatedText) {
      return LightDarkBox(
        child: buildOudsAnnotatedTypography(
          context,
          widget.variant,
          customizationState.selectedSize,
          marker: customizationState.hasMarker,
          weight: customizationState.selectedWeight,
        ),
      );
    }

    return LightDarkBox(
      child: buildOudsTypography(
        context,
        widget.variant,
        customizationState.selectedSize,
        customizationState.labelText,
        marker: customizationState.hasMarker,
        weight: customizationState.selectedWeight,
      ),
    );
  }

  /// Builds the `.rich` typography widget matching [variant], with a sample text showcasing a
  /// per-variant sentence (see [annotatedTextSegmentsFor]) where some words are colored via
  /// [buildOudsAnnotatedText]. Each segment's color is resolved lazily from the widget's own
  /// [BuildContext] (see [OudsAnnotatedText.resolveSpans]), so it reflects the active theme even
  /// when the same text is reused across different theme contexts (e.g. the light/dark demo
  /// boxes). [size] is cast to the enum type expected by that variant's widget.
  Widget buildOudsAnnotatedTypography(
    BuildContext context,
    TypographyVariant variant,
    Object? size, {
    bool marker = true,
    OudsTextWeight weight = OudsTextWeight.defaultWeight,
  }) {
    final text = buildOudsAnnotatedText((builder) {
      for (final segment in annotatedTextSegmentsFor(context, variant)) {
        final colorTokenName = segment.colorTokenName;
        if (colorTokenName == null) {
          builder.append(segment.text);
        } else {
          builder.withColor(
            (ctx) => resolveAnnotatedTextSegmentColor(
              OudsTheme.of(ctx).colorScheme(ctx),
              colorTokenName,
            ),
            () => builder.append(segment.text),
          );
        }
      }
    });

    switch (variant) {
      case TypographyVariant.display:
        return OudsDisplayText.rich(
          text: text,
          size: size as OudsDisplayTextSize,
        );
      case TypographyVariant.heading:
        return OudsHeadingText.rich(
          text: text,
          size: size as OudsHeadingTextSize,
          marker: marker,
        );
      case TypographyVariant.body:
        return OudsBodyText.rich(
          text: text,
          size: size as OudsBodyTextSize,
          weight: weight,
          onLinkTap: (url) async {
            await launchUrl(Uri.parse(url));
          },
        );
      case TypographyVariant.label:
        return OudsLabelText.rich(
          text: text,
          size: size as OudsLabelTextSize,
          weight: weight,
        );
      case TypographyVariant.code:
        return OudsCodeText.rich(text: text);
    }
  }

  /// Builds the typography widget matching [variant], casting [size] to the enum type expected
  /// by that variant's widget. Any theme-dependent value (e.g. [OudsBodyText]'s `color` override)
  /// is resolved from [context], which must be the widget's own build context — see
  /// [LightDarkBox.builder] for why this matters (light/dark demo boxes).
  Widget buildOudsTypography(
    BuildContext context,
    TypographyVariant variant,
    Object? size,
    String text, {
    bool marker = true,
    OudsTextWeight weight = OudsTextWeight.defaultWeight,
  }) {
    switch (variant) {
      case TypographyVariant.display:
        return OudsDisplayText(text: text, size: size as OudsDisplayTextSize);
      case TypographyVariant.heading:
        return OudsHeadingText(
          text: text,
          size: size as OudsHeadingTextSize,
          marker: marker,
        );
      case TypographyVariant.body:
        return OudsBodyText(
          text: text,
          size: size as OudsBodyTextSize,
          weight: weight,
        );
      case TypographyVariant.label:
        return OudsLabelText(
          text: text,
          size: size as OudsLabelTextSize,
          weight: weight,
        );
      case TypographyVariant.code:
        return OudsCodeText(text: text);
    }
  }
}
