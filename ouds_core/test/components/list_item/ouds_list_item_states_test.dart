import 'package:flutter_test/flutter_test.dart';
import 'package:flutter/gestures.dart';
import 'package:material_ui/material_ui.dart';
import 'package:ouds_core/components/list_item/internal/ouds_list_item_types.dart';
import 'package:ouds_core/components/list_item/ouds_list_item.dart';
import 'package:ouds_core/components/list_item/ouds_small_list_item.dart';
import 'package:ouds_core/components/list_item/trailing/ouds_list_item_trailing.dart';

import '../../helpers/testable_widget_helper.dart';

void main() {
  group('OudsListItem indicators', () {
    for (final indicator in <OudsListItemIndicator>[
      const OudsListItemIndicatorNext(),
      const OudsListItemIndicatorPrevious(),
      const OudsListItemIndicatorExternal(),
    ]) {
      testWidgets('renders ${indicator.runtimeType} and handles tap', (
        tester,
      ) async {
        var taps = 0;
        await tester.pumpWidget(
          testableWidget(
            OudsListItem(
              label: const OudsListItemText(text: 'Label'),
              indicator: indicator,
              onTap: () => taps++,
            ),
          ),
        );

        await tester.tap(find.text('Label'));
        expect(taps, 1);
      });
    }

    testWidgets('does not call onTap when disabled', (tester) async {
      var taps = 0;
      await tester.pumpWidget(
        testableWidget(
          OudsListItem(
            label: const OudsListItemText(text: 'Label'),
            enable: false,
            onTap: () => taps++,
          ),
        ),
      );

      await tester.tap(find.text('Label'));
      expect(taps, 0);
    });
  });

  group('OudsListItem trailing text variants', () {
    const variants = <OudsListItemTrailingTextType>[
      OudsListItemTrailingLabel('A'),
      OudsListItemTrailingLabelMuted('B'),
      OudsListItemTrailingLabelStrong('C'),
      OudsListItemTrailingLabelAndExtraLabel('D', 'E'),
    ];

    for (final variant in variants) {
      for (final alignment in OudsListItemContentAlignment.values) {
        testWidgets('${variant.runtimeType} with $alignment', (tester) async {
          await tester.pumpWidget(
            testableWidget(
              OudsListItem(
                label: const OudsListItemText(text: 'Label'),
                contentAlignment: alignment,
                trailing: OudsListItemTrailingText(variant),
              ),
            ),
          );

          expect(find.text('Label'), findsOneWidget);
          expect(tester.takeException(), isNull);
        });
      }
    }
  });

  group('OudsListItem decorations', () {
    const decorations = <OudsListItemDecoration>[
      OudsListItemDecorationNone(),
      OudsListItemDecorationBackground(),
      OudsListItemDecorationBackgroundOnInteraction(),
      OudsListItemDecorationOutlined(),
      OudsListItemDecorationOutlinedOnInteraction(),
    ];

    for (final decoration in decorations) {
      for (final enable in [true, false]) {
        testWidgets('${decoration.runtimeType} enable=$enable', (tester) async {
          await tester.pumpWidget(
            testableWidget(
              OudsListItem(
                label: const OudsListItemText(text: 'Label'),
                decoration: decoration,
                enable: enable,
                onTap: () {},
                bottomContent: (context, state) => const Text('Bottom'),
              ),
            ),
          );

          expect(find.text('Bottom'), findsOneWidget);
          expect(tester.takeException(), isNull);
        });
      }
    }
  });

  group('OudsListItem hover state', () {
    testWidgets('is reset when the item becomes disabled', (tester) async {
      Widget build(bool enable) => testableWidget(
        OudsListItem(
          label: const OudsListItemText(text: 'Label'),
          enable: enable,
          decoration: const OudsListItemDecorationBackgroundOnInteraction(),
          onTap: () {},
        ),
      );

      final gesture = await tester.createGesture(kind: PointerDeviceKind.mouse);
      await gesture.addPointer(location: Offset.zero);
      await tester.pumpWidget(build(true));
      await gesture.moveTo(tester.getCenter(find.text('Label')));
      await tester.pump();

      await tester.pumpWidget(build(false));
      await tester.pump();

      final container = tester.widget<Container>(
        find
            .descendant(
              of: find.byType(OudsListItem),
              matching: find.byType(Container),
            )
            .first,
      );
      final color = (container.decoration as BoxDecoration).color;
      expect(color == null || color.a == 0, isTrue);
    });
  });

  group('OudsSmallListItem', () {
    testWidgets('renders trailing text and handles tap', (tester) async {
      var taps = 0;
      await tester.pumpWidget(
        testableWidget(
          OudsSmallListItem(
            label: const OudsListItemText(text: 'Small'),
            description: const OudsListItemText(text: 'Desc'),
            trailing: const OudsSmallListItemTrailingText('99€'),
            onTap: () => taps++,
          ),
        ),
      );

      expect(find.text('99€'), findsOneWidget);
      await tester.tap(find.text('Small'));
      expect(taps, 1);
    });
  });
}
