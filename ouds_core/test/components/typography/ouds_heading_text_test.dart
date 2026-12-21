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
import 'package:flutter_svg/flutter_svg.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:ouds_core/components/card/ouds_card.dart';
import 'package:ouds_core/components/typography/ouds_annotated_text.dart';
import 'package:ouds_core/components/typography/ouds_heading_text.dart';
import 'package:ouds_theme_contract/ouds_theme.dart';

import '../../helpers/testable_widget_helper.dart';

void main() {
  group('OudsHeadingText common behavior', () {
    testWidgets('renders the provided text', (tester) async {
      await tester.pumpWidget(
        testableWidget(const OudsHeadingText(text: 'Hello world')),
      );

      expect(find.text('Hello world'), findsOneWidget);
    });
  });

  group('OudsHeadingText', () {
    testWidgets('defaults to OudsHeadingSize.large', (tester) async {
      const widget = OudsHeadingText(text: 'Heading');
      expect(widget.size, OudsHeadingTextSize.large);
    });

    testWidgets('renders every size without error', (tester) async {
      for (final size in OudsHeadingTextSize.values) {
        await tester.pumpWidget(
          testableWidget(OudsHeadingText(text: 'Heading $size', size: size)),
        );
        expect(find.text('Heading $size'), findsOneWidget);
      }
    });
  });

  group('OudsHeadingText marker', () {
    testWidgets('is shown by default for OudsHeadingSize.large', (
      tester,
    ) async {
      await tester.pumpWidget(
        testableWidget(const OudsHeadingText(text: 'Heading')),
      );

      expect(find.byType(SvgPicture), findsOneWidget);
    });

    testWidgets('uses the disabled content color inside a disabled card', (
      tester,
    ) async {
      await tester.pumpWidget(
        testableWidget(
          OudsCard.elevated(
            enabled: false,
            child: const OudsHeadingText(text: 'Heading'),
          ),
        ),
      );

      final context = tester.element(find.byType(OudsHeadingText));
      final colors = OudsTheme.of(context).colorScheme(context);
      final marker = tester.widget<SvgPicture>(find.byType(SvgPicture));

      expect(
        marker.colorFilter,
        ColorFilter.mode(colors.contentDisabled, BlendMode.srcIn),
      );
    });

    testWidgets('is not shown for sizes other than large', (tester) async {
      for (final size in OudsHeadingTextSize.values.where(
        (s) => s != OudsHeadingTextSize.large,
      )) {
        await tester.pumpWidget(
          testableWidget(OudsHeadingText(text: 'Heading $size', size: size)),
        );
        expect(find.byType(SvgPicture), findsNothing);
      }
    });

    testWidgets('is not shown when marker is set to false', (tester) async {
      await tester.pumpWidget(
        testableWidget(const OudsHeadingText(text: 'Heading', marker: false)),
      );

      expect(find.byType(SvgPicture), findsNothing);
    });

    testWidgets('is still shown together with .rich colored text', (
      tester,
    ) async {
      await tester.pumpWidget(
        testableWidget(
          OudsHeadingText.rich(
            text: buildOudsAnnotatedText((builder) {
              builder.append('Plain ');
              builder.withColor(
                (context) => Colors.red,
                () => builder.append('Colored'),
              );
            }),
          ),
        ),
      );

      // The marker follows its own rules, independent of the text content.
      expect(find.byType(SvgPicture), findsOneWidget);
    });
  });

  group('OudsHeadingText.rich', () {
    testWidgets('renders every appended span', (tester) async {
      await tester.pumpWidget(
        testableWidget(
          OudsHeadingText.rich(
            text: buildOudsAnnotatedText((builder) {
              builder.append('This is ');
              builder.withColor(
                (context) => Colors.red,
                () => builder.append('brand primary text'),
              );
            }),
          ),
        ),
      );

      final textWidget = tester.widget<Text>(find.byType(Text));
      final spans = (textWidget.textSpan! as TextSpan).children!;
      expect(spans, hasLength(2));
      expect((spans[0] as TextSpan).toPlainText(), 'This is ');
      expect((spans[1] as TextSpan).toPlainText(), 'brand primary text');
    });

    testWidgets('colors only the span wrapped in withColor', (tester) async {
      await tester.pumpWidget(
        testableWidget(
          OudsHeadingText.rich(
            text: buildOudsAnnotatedText((builder) {
              builder.append('Plain ');
              builder.withColor(
                (context) => Colors.red,
                () => builder.append('Colored'),
              );
            }),
          ),
        ),
      );

      final textWidget = tester.widget<Text>(find.byType(Text));
      final spans = (textWidget.textSpan! as TextSpan).children!;
      expect((spans[0] as TextSpan).style?.color, isNot(Colors.red));
      expect((spans[1] as TextSpan).style?.color, Colors.red);
    });

    testWidgets('restores the previous color after withColor returns', (
      tester,
    ) async {
      await tester.pumpWidget(
        testableWidget(
          OudsHeadingText.rich(
            text: buildOudsAnnotatedText((builder) {
              builder.withColor(
                (context) => Colors.red,
                () => builder.append('Red'),
              );
              builder.append('Default again');
            }),
          ),
        ),
      );

      final textWidget = tester.widget<Text>(find.byType(Text));
      final spans = (textWidget.textSpan! as TextSpan).children!;
      expect((spans[0] as TextSpan).style?.color, Colors.red);
      expect((spans[1] as TextSpan).style?.color, isNot(Colors.red));
    });

    testWidgets('also supports bold markdown syntax within a colored span', (
      tester,
    ) async {
      await tester.pumpWidget(
        testableWidget(
          OudsHeadingText.rich(
            text: buildOudsAnnotatedText((builder) {
              builder.withColor(
                (context) => Colors.red,
                () => builder.append('**Bold and red**'),
              );
            }),
          ),
        ),
      );

      final textWidget = tester.widget<Text>(find.byType(Text));
      final outerSpans = (textWidget.textSpan! as TextSpan).children!;
      final innerSpans = (outerSpans[0] as TextSpan).children!;
      final boldSpan = innerSpans.first as TextSpan;
      expect(boldSpan.text, 'Bold and red');
      expect(boldSpan.style?.fontWeight, FontWeight.bold);
      expect(boldSpan.style?.color, Colors.red);
    });
  });
}
