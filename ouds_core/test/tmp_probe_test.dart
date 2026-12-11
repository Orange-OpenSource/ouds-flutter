import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:ouds_core/components/list_item/ouds_list_item.dart';
import 'package:ouds_core/components/typography/ouds_annotated_text.dart';
import 'package:ouds_core/components/typography/ouds_label_text.dart';
import 'package:ouds_core/components/utilities/markdown_span_builder.dart';
import 'package:ouds_theme_contract/ouds_theme.dart';
import 'package:ouds_theme_orange/orange_theme.dart';

import 'helpers/testable_widget_helper.dart';

void main() {
  testWidgets('PROBE V1: labelContent scope (Builder)', (tester) async {
    await tester.pumpWidget(testableWidget(OudsListItem.labelContent(
      labelContent: (context, state) => Builder(
        builder: (ctx) {
          final sc = ctx.dependOnInheritedWidgetOfExactType<ListItemMarkdownScope>();
          debugPrint('PROBE V1 labelContent scope=${sc?.allowStrong}');
          return OudsLabelText(text: 'Custom [a](https://x) **b** ~~c~~');
        },
      ),
      description: const OudsListItemText(text: 'D'),
    )));
    for (final t in tester.widgetList<Text>(find.byType(Text))) {
      debugPrint('PROBE V1 text: "${t.textSpan?.toPlainText()}"');
    }
  });

  testWidgets('PROBE V2: belowTextContent scope (Builder)', (tester) async {
    await tester.pumpWidget(testableWidget(OudsListItem(
      label: const OudsListItemText(text: 'Title'),
      belowTextContent: (c, s) => Builder(
        builder: (ctx) {
          final sc = ctx.dependOnInheritedWidgetOfExactType<ListItemMarkdownScope>();
          debugPrint('PROBE V2 belowTextContent scope=${sc?.allowStrong}');
          return OudsLabelText(text: 'Below [a](https://x) **b** ~~c~~');
        },
      ),
    )));
    for (final t in tester.widgetList<Text>(find.byType(Text))) {
      debugPrint('PROBE V2 text: "${t.textSpan?.toPlainText()}"');
    }
  });

  testWidgets('PROBE V3: bottomContent scope (Builder)', (tester) async {
    await tester.pumpWidget(testableWidget(OudsListItem(
      label: const OudsListItemText(text: 'Title'),
      bottomContent: (c, s) => Builder(
        builder: (ctx) {
          final sc = ctx.dependOnInheritedWidgetOfExactType<ListItemMarkdownScope>();
          debugPrint('PROBE V3 bottomContent scope=${sc?.allowStrong}');
          return OudsLabelText(text: 'Bottom [a](https://x) **b**');
        },
      ),
    )));
    for (final t in tester.widgetList<Text>(find.byType(Text))) {
      debugPrint('PROBE V3 text: "${t.textSpan?.toPlainText()}"');
    }
  });

  testWidgets('PROBE V4: nested ** emphasis', (tester) async {
    await tester.pumpWidget(testableWidget(OudsListItem(
      label: const OudsListItemText(text: 'Title'),
      description: const OudsListItemText(text: 'Nested **a **b** c** d'),
    )));
    for (final t in tester.widgetList<Text>(find.byType(Text))) {
      t.textSpan!.visitChildren((s) {
        if (s is TextSpan && s.text != null) {
          debugPrint('PROBE V4 "${s.text}" w=${s.style?.fontWeight}');
        }
        return true;
      });
    }
  });

  testWidgets('PROBE V5: unbalanced **', (tester) async {
    await tester.pumpWidget(testableWidget(OudsListItem(
      label: const OudsListItemText(text: 'Title'),
      description: const OudsListItemText(text: 'Only **start here'),
    )));
    for (final t in tester.widgetList<Text>(find.byType(Text))) {
      debugPrint('PROBE V5 text: "${t.textSpan?.toPlainText()}"');
    }
  });

  testWidgets('PROBE V6: strong markers split across annotated segments', (tester) async {
    await tester.pumpWidget(testableWidget(OudsListItem(
      label: const OudsListItemText(text: 'Title'),
      description: OudsListItemText.rich(
        text: buildOudsAnnotatedText((b) {
          b.append('one **');
          b.withColor((ctx) => const Color(0xFF112233), () => b.append('two** three'));
        }),
      ),
    )));
    for (final t in tester.widgetList<Text>(find.byType(Text))) {
      t.textSpan!.visitChildren((s) {
        if (s is TextSpan && s.text != null) {
          debugPrint('PROBE V6 "${s.text}" w=${s.style?.fontWeight} color=${s.style?.color}');
        }
        return true;
      });
    }
  });
}
