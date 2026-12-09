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

/// {@category Typography}
library;

import 'package:material_ui/material_ui.dart';
import 'package:ouds_core/components/card/internal/ouds_card_scope.dart';
import 'package:ouds_core/components/typography/ouds_annotated_text.dart';
import 'package:ouds_core/components/utilities/markdown_span_builder.dart';
import 'package:ouds_theme_contract/ouds_theme.dart';

///
/// [OUDS Code Design Guidelines](https://r.orange.fr/r/S-ouds-doc-typography-code)
///
/// **Reference design version : 1.0.0**
///
///  The Code style is dedicated to technical content such as code snippets, commands, system values, and identifiers. It uses a monospace typeface to preserve character alignment and improve readability of structured content.
///  Available in a single size, it provides a consistent presentation of technical information throughout the product.
///  Its use should be limited to content that requires an accurate code-like representation.
///
/// ```dart
/// OudsCodeText(text: 'const x = 1;')
/// ```
///
/// A color override can be provided when the default theme color is not suitable, for example when
/// the text is displayed on a colored surface:
///
/// ```dart
/// OudsCodeText(
///   text: 'const x = 1;',
///   colorBuilder: (context) =>
///       OudsTheme.of(context).colorScheme(context).contentDefault,
/// )
/// ```
///
/// Multiple colors can be used simultaneously within the same text.
///
/// The `.rich` constructor ([OudsCodeText.rich]) is exposed to color only part of the text.
/// Build the `.rich` constructor's `text` argument with [buildOudsAnnotatedText].
///
/// The user must ensure that the contrast between the colors used meets current accessibility standards
/// and that the colors align with the brand’s and its entity’s visual identity.
///
/// ```dart
/// OudsCodeText.rich(
///   text: buildOudsAnnotatedText((builder) {
///     builder.append('const x = ');
///     builder.withColor((context) => color, () => builder.append('1;'));
///   }),
/// )
/// ```
///
class OudsCodeText extends StatelessWidget {
  /// The text to display. Empty when built via [OudsCodeText.rich].
  final String text;

  /// Resolves the base color with this widget's context on each build.
  ///
  /// Use this callback for theme color tokens instead of resolving them before
  /// constructing the widget. If absent or returning null, the theme's
  /// `contentDefault` color is used. Annotated segment colors take priority.
  ///
  /// ```dart
  /// OudsCodeText(
  ///   text: 'Saved',
  ///   colorBuilder: (context) =>
  ///       OudsTheme.of(context).colorScheme(context).contentStatusPositive,
  /// )
  /// ```
  final Color? Function(BuildContext context)? colorBuilder;

  /// An optional maximum number of lines for the text to span, wrapping if necessary.
  /// If the text exceeds the given number of lines, it will be truncated according to [overflow] and
  /// [softWrap].
  final int? maxLines;

  /// Alignment of the text within the lines of the paragraph. See [TextAlign].
  final TextAlign? textAlign;

  /// How visual overflow should be handled.
  final TextOverflow? overflow;

  /// Whether the text should break at soft line breaks. If false, the glyphs in the
  /// text will be positioned as if there was unlimited horizontal space. If [softWrap] is false,
  /// [overflow] and [TextAlign] may have unexpected effects.
  final bool? softWrap;

  /// When set (via [OudsCodeText.rich]), builds the content from these annotated spans instead
  /// of the plain [text].
  final OudsAnnotatedText? _annotatedText;

  /// Creates an [OudsCodeText].
  const OudsCodeText({super.key, required this.text, this.colorBuilder})
    : maxLines = null,
      textAlign = null,
      overflow = null,
      softWrap = null,
      _annotatedText = null;

  /// Creates an [OudsCodeText] whose content is composed of multiple spans, some of which can be
  /// colored independently of the others. Build [text] with [buildOudsAnnotatedText] to color part
  /// of the text, e.g. to highlight a word or phrase.
  const OudsCodeText.rich({
    super.key,
    this.colorBuilder,
    required OudsAnnotatedText text,
    this.maxLines,
    this.textAlign,
    this.overflow,
    this.softWrap,
  }) : text = '',
       _annotatedText = text;

  /// Returns the [TextStyle] used to render the code text in the active theme.
  @protected
  TextStyle textStyle(BuildContext context) {
    return OudsTheme.of(context).typographyTokens.typeCodeMedium(context);
  }

  @override
  Widget build(BuildContext context) {
    final style = textStyle(context);
    final cardEnabled = OudsCardScope.enabledOf(context);
    final colorScheme = OudsTheme.of(context).colorScheme(context);
    // A disabled card always dims its text, even when a color is provided.
    final definedColor = !cardEnabled
        ? colorScheme.contentDisabled
        : colorBuilder?.call(context) ?? colorScheme.contentDefault;
    final annotatedText = _annotatedText;

    final List<InlineSpan> children;
    // Every span (or the plain text) is run through the markdown span builder so bold, underline
    // bold and links are always supported, whether the text is plain or annotated with colors.
    if (annotatedText != null) {
      children = annotatedText.resolveSpans(context).map((span) {
        final segmentColor = cardEnabled
            ? span.style?.color ?? definedColor
            : definedColor;
        return MarkdownSpanBuilder.buildRichText(
          context,
          span.toPlainText(),
          baseStyle: style.copyWith(color: segmentColor),
        );
      }).toList();

      return Text.rich(
        TextSpan(
          style: style.copyWith(color: definedColor),
          children: children,
        ),
        textAlign: textAlign,
        maxLines: maxLines,
        overflow: overflow,
        softWrap: softWrap,
      );
    } else {
      return Text(
        text,
        style: style.copyWith(color: definedColor),
        textAlign: textAlign,
        maxLines: maxLines,
        overflow: overflow,
        softWrap: softWrap,
      );
    }
  }
}
