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

/// @nodoc
library;

import 'package:flutter/gestures.dart';
import 'package:material_ui/material_ui.dart';
import 'package:ouds_theme_contract/ouds_theme.dart';

/// Restricts standard list/card text fields to literal text or strong emphasis.
///
/// Kept around individual Typography widgets so custom content slots and other
/// components retain their existing Markdown behavior.
class ListItemMarkdownScope extends InheritedWidget {
  const ListItemMarkdownScope({
    super.key,
    required this.allowStrong,
    this.colorBuilder,
    required super.child,
  });

  final bool allowStrong;

  /// When non-null, applies this color to every span, ignoring field and
  /// segment colors (used for disabled items and uncolored helper text).
  /// Resolved lazily against the rendering text widget's own context.
  final Color Function(BuildContext context)? colorBuilder;

  @override
  bool updateShouldNotify(ListItemMarkdownScope oldWidget) =>
      allowStrong != oldWidget.allowStrong ||
      colorBuilder != oldWidget.colorBuilder;
}

/// A lightweight markdown span builder for Flutter `RichText`.
///
/// Supported syntax:
/// - `**bold**`
/// - `__**underline bold**__`
/// - `~~strikethrough~~`
/// - `[link](https://example.com)`
///
/// This is not a full markdown parser. It is intended for simple styling
/// and inline links in lightweight text content.
class MarkdownSpanBuilder {
  static final _boldPattern = RegExp(r'(\*\*.*?\*\*)');

  static final _richTextPattern = RegExp(
    r'(__\*\*.*?\*\*__)|'
    r'(\*\*.*?\*\*)|'
    r'(~~.*?~~)|'
    r'(\[.*?\]\(.*?\))',
  );

  /// Returns the text represented by the supported inline markup.
  /// Also omits paired `__` delimiters from screen-reader announcements.
  ///
  /// ```dart
  /// MarkdownSpanBuilder.toPlainText('A **bold** word'); // 'A bold word'
  /// ```
  static String toPlainText(String text) {
    final plainText = text.replaceAllMapped(_richTextPattern, (match) {
      final token = match.group(0)!;
      if (token.startsWith('__**')) {
        return token.substring(4, token.length - 4);
      }
      if (token.startsWith('[')) {
        return token.substring(1, token.indexOf(']('));
      }
      return token.substring(2, token.length - 2);
    });
    return plainText.replaceAllMapped(
      RegExp(r'__(.+?)__'),
      (match) => match.group(1)!,
    );
  }

  /// Builds an [InlineSpan] from plain text supporting only bold markdown.
  ///
  /// Supported syntax:
  /// - `**bold**`
  ///
  /// Any text outside markdown markers is preserved as-is.
  ///
  /// Parameters:
  /// - [text]: The source text to parse.
  /// - [baseStyle]: The default style applied to all text.
  /// - [strongStyle]: The complete emphasis style. If omitted, uses [baseStyle]
  ///   with [FontWeight.bold], preserving the behavior of existing callers.
  ///
  /// Returns:
  /// A tree of [InlineSpan] that can be used in `Text.rich` or `RichText`.
  static InlineSpan buildBoldOnly(
    String text, {
    required TextStyle baseStyle,
    TextStyle? strongStyle,
  }) {
    final spans = <InlineSpan>[];

    int currentPosition = 0;

    for (final match in _boldPattern.allMatches(text)) {
      if (match.start > currentPosition) {
        spans.add(
          TextSpan(
            text: text.substring(currentPosition, match.start),
            style: baseStyle,
          ),
        );
      }

      final matchText = match.group(0)!;

      spans.add(
        TextSpan(
          text: matchText.substring(2, matchText.length - 2),
          style: strongStyle ?? baseStyle.copyWith(fontWeight: FontWeight.bold),
        ),
      );

      currentPosition = match.end;
    }

    if (currentPosition < text.length) {
      spans.add(
        TextSpan(text: text.substring(currentPosition), style: baseStyle),
      );
    }

    return TextSpan(style: baseStyle, children: spans);
  }

  /// Builds an [InlineSpan] supporting bold text, underline-bold text, and links.
  ///
  /// Supported syntax:
  /// - `**bold**`
  /// - `__**underline bold**__`
  /// - `~~strikethrough~~`
  /// - `[link](https://example.com)`
  ///
  /// Link text is rendered with an underline style and can trigger [onLinkTap]
  /// when tapped.
  ///
  /// Parameters:
  /// - [context]: Used to access theme typography tokens.
  /// - [text]: The source text to parse.
  /// - [baseStyle]: The default style applied to non-markdown text.
  /// - [onLinkTap]: Optional callback invoked when a link is tapped.
  ///
  /// Returns:
  /// A tree of [InlineSpan] that can be used in `Text.rich` or `RichText`.
  ///
  /// Note:
  /// This function only parses and exposes links through [onLinkTap].
  /// The caller is responsible for handling link opening behavior
  /// (for example with `url_launcher` or an in-app WebView).
  /// Within [ListItemMarkdownScope], text is literal unless
  /// [ListItemMarkdownScope.allowStrong] permits `**strong**`, which uses the
  /// complete Label/Medium/Strong token and retains [baseStyle]'s color.
  /// Other markers remain visible and no link recognizers are created.
  ///
  /// Example:
  /// onLinkTap: (link) async {
  ///   await launchUrl(Uri.parse(link));
  /// },
  ///
  static InlineSpan buildRichText(
    BuildContext context,
    String text, {
    required TextStyle baseStyle,
    void Function(String url)? onLinkTap,
  }) {
    final theme = OudsTheme.of(context);
    final listItemScope = context
        .dependOnInheritedWidgetOfExactType<ListItemMarkdownScope>();
    if (listItemScope != null) {
      final scopeColor = listItemScope.colorBuilder?.call(context);
      final style = scopeColor == null
          ? baseStyle
          : baseStyle.copyWith(color: scopeColor);
      if (!listItemScope.allowStrong) {
        return TextSpan(text: text, style: style);
      }
      return buildBoldOnly(
        text,
        baseStyle: style,
        strongStyle: theme.typographyTokens
            .typeLabelStrongMedium(context)
            .copyWith(color: style.color),
      );
    }
    final spans = <InlineSpan>[];

    int currentPosition = 0;

    for (final match in _richTextPattern.allMatches(text)) {
      if (match.start > currentPosition) {
        spans.add(
          TextSpan(
            text: text.substring(currentPosition, match.start),
            style: baseStyle,
          ),
        );
      }

      final matchText = match.group(0)!;

      // Underline + Bold
      if (matchText.startsWith('__**')) {
        spans.add(
          TextSpan(
            text: matchText.substring(4, matchText.length - 4),
            style: baseStyle.copyWith(
              fontWeight: FontWeight.bold,
              decoration: TextDecoration.underline,
              decorationColor: baseStyle.color,
            ),
          ),
        );
      }
      // line through
      if (matchText.startsWith('~~')) {
        spans.add(
          TextSpan(
            text: matchText.substring(2, matchText.length - 2),
            style: baseStyle.copyWith(
              decoration: TextDecoration.lineThrough,
              decorationColor: baseStyle.color,
            ),
          ),
        );
      }
      // Bold
      else if (matchText.startsWith('**')) {
        spans.add(
          TextSpan(
            text: matchText.substring(2, matchText.length - 2),
            style: baseStyle.copyWith(fontWeight: FontWeight.bold),
          ),
        );
      }
      // Link
      else if (matchText.startsWith('[')) {
        final linkMatch = RegExp(r'\[(.*?)\]\((.*?)\)').firstMatch(matchText);

        if (linkMatch != null) {
          final linkText = linkMatch.group(1)!;
          final url = linkMatch.group(2)!;

          spans.add(
            TextSpan(
              text: linkText,
              style: theme.typographyTokens
                  .typeLabelStrongMedium(context)
                  .copyWith(
                    decoration: TextDecoration.underline,
                    color: baseStyle.color,
                  ),
              recognizer: TapGestureRecognizer()
                ..onTap = () {
                  onLinkTap?.call(url);
                },
            ),
          );
        }
      }

      currentPosition = match.end;
    }

    if (currentPosition < text.length) {
      spans.add(
        TextSpan(text: text.substring(currentPosition), style: baseStyle),
      );
    }

    return TextSpan(style: baseStyle, children: spans);
  }
}
