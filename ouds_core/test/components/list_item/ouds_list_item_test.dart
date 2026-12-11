import 'package:flutter_svg/flutter_svg.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:ouds_core/components/common/ouds_icon_status.dart';
import 'package:ouds_core/components/list_item/internal/ouds_list_item_types.dart';
import 'package:ouds_core/components/list_item/leading/ouds_list_item_leading.dart';
import 'package:ouds_core/components/list_item/ouds_list_item.dart';
import 'package:ouds_core/components/list_item/ouds_small_list_item.dart';
import 'package:ouds_core/components/list_item/trailing/ouds_list_item_trailing.dart';
import 'package:ouds_core/components/skeleton/internal/ouds_skeleton_layout.dart';
import 'package:ouds_core/components/typography/ouds_annotated_text.dart';
import 'package:ouds_core/components/typography/ouds_label_text.dart';
import 'package:ouds_theme_contract/ouds_theme.dart';

import '../../helpers/async_image_test_helpers.dart';
import '../../helpers/testable_widget_helper.dart';

void main() {
  group('OudsListItemIconSize', () {
    test(
      'exposes exactly the medium and large sizes for default-size items',
      () {
        // Default-size list/card items support two icon sizes only.
        expect(OudsListItemIconSize.values, [
          OudsListItemIconSize.medium,
          OudsListItemIconSize.large,
        ]);
      },
    );
  });

  group('OudsListItemImageSize', () {
    test('exposes exactly the medium, large and extraLarge sizes for default-size items', () {
      // Default-size list/card items support three image sizes only.
      expect(OudsListItemImageSize.values, [
        OudsListItemImageSize.medium,
        OudsListItemImageSize.large,
        OudsListItemImageSize.extraLarge,
      ]);
    });
  });

  group('OudsListItem', () {
    testWidgets('keeps the provided configuration', (tester) async {
      await tester.pumpWidget(
        testableWidget(
          const OudsListItem(
            label: OudsListItemText(text: 'Main label'),
            overline: OudsListItemText(text: 'Category'),
            extraLabel: OudsListItemText(text: 'Strong info'),
            description: OudsListItemText(text: 'Additional detail'),
            trailing: OudsListItemTrailingText(
              OudsListItemTrailingLabel('99€'),
            ),
            helperText: OudsListItemText(text: 'Helper text'),
            boldLabel: true,
            enable: false,
            decoration: OudsListItemDecorationOutlined(),
          ),
        ),
      );

      final listItem = tester.widget<OudsListItem>(find.byType(OudsListItem));

      expect(listItem.label!.text.plainText, 'Main label');
      expect(listItem.size, OudsListItemSize.defaultSize);
      expect(listItem.overline!.text.plainText, 'Category');
      expect(listItem.extraLabel!.text.plainText, 'Strong info');
      expect(listItem.description!.text.plainText, 'Additional detail');
      expect(listItem.helperText!.text.plainText, 'Helper text');
      expect(listItem.boldLabel, isTrue);
      expect(listItem.enable, isFalse);
      expect(listItem.card, isFalse);
      expect(listItem.decoration, isA<OudsListItemDecorationOutlined>());
    });

    testWidgets('is tappable and announced as a button when interactive', (
      tester,
    ) async {
      final semanticsHandle = tester.ensureSemantics();
      var tapCount = 0;

      await tester.pumpWidget(
        testableWidget(
          OudsListItem(
            label: OudsListItemText(text: 'Navigate'),
            onTap: () => tapCount++,
          ),
        ),
      );

      expect(find.bySemanticsLabel('Navigate'), findsOneWidget);

      await tester.tap(find.text('Navigate'));
      await tester.pumpAndSettle();

      expect(tapCount, 1);
      semanticsHandle.dispose();
    });

    testWidgets('hides the leading slot when the Previous indicator is shown', (
      tester,
    ) async {
      await tester.pumpWidget(
        testableWidget(
          OudsListItem(
            label: OudsListItemText(text: 'Back'),
            leading: OudsListItemLeadingIcon(Positive()),
            indicator: const OudsListItemIndicatorPrevious(),
            onTap: () {},
          ),
        ),
      );

      // The leading icon must not be rendered: the Previous indicator
      // takes over the start slot exclusively.
      expect(find.byType(SvgPicture), findsOneWidget);
    });

    testWidgets('renders labelContent instead of label when provided', (
      tester,
    ) async {
      await tester.pumpWidget(
        testableWidget(
          OudsListItem.labelContent(
            labelContent: (context, state) => const Text('Custom label'),
          ),
        ),
      );

      expect(find.text('Custom label'), findsOneWidget);

      final listItem = tester.widget<OudsListItem>(find.byType(OudsListItem));
      expect(listItem.label, isNull);
    });

    testWidgets(
      'renders rich descriptions through Typography with themed color',
      (tester) async {
        final annotatedText = buildOudsAnnotatedText((builder) {
          builder.append('Activated on ');
          builder.withColor(
            (context) =>
                OudsTheme.of(context)
                    .colorScheme(context)
                    .contentStatusPositive,
            () => builder.append('**24 July**'),
          );
        });

        await tester.pumpWidget(
          testableWidget(
            Builder(
              builder: (context) => OudsListItem(
                label: OudsListItemText.rich(
                  text: buildOudsAnnotatedText(
                    (b) => b.append('eSIM activation'),
                  ),
                ),
                description: OudsListItemText.rich(
                  text: annotatedText,
                  color: OudsTheme.of(context)
                      .colorScheme(context)
                      .contentStatusNegative,
                ),
              ),
            ),
          ),
        );

        final context = tester.element(find.byType(OudsListItem));
        final textWidget = tester
            .widgetList<Text>(find.byType(Text))
            .firstWhere(
              (text) =>
                  text.textSpan?.toPlainText().contains('24 July') ?? false,
            );
        final dateSpan = _findTextSpan(textWidget.textSpan!, '24 July')!;
        final expectedStyle = OudsTheme.of(context).typographyTokens
            .typeLabelStrongMedium(context);

        expect(
          dateSpan.style?.color,
          OudsTheme.of(context).colorScheme(context).contentStatusPositive,
        );
        expect(
          dateSpan.style,
          expectedStyle.copyWith(
            color: OudsTheme.of(context)
                .colorScheme(context)
                .contentStatusPositive,
          ),
        );
        final label = tester.widget<OudsLabelText>(
          find.ancestor(
            of: find.byWidget(textWidget),
            matching: find.byType(OudsLabelText),
          ),
        );
        expect(label.size, OudsLabelTextSize.medium);
        expect(label.weight, OudsTextWeight.defaultWeight);
        expect(
          resolvedLabelColor(tester, label),
          OudsTheme.of(context).colorScheme(context).contentStatusNegative,
        );
      },
    );

    testWidgets('uses Typography sizes and weights for every rich text slot', (
      tester,
    ) async {
      final text = OudsListItemText.rich(
        text: buildOudsAnnotatedText((b) => b.append('Example')),
      );
      await tester.pumpWidget(
        testableWidget(
          OudsListItem(
            label: text,
            overline: text,
            extraLabel: text,
            description: text,
            helperText: text,
            boldLabel: true,
          ),
        ),
      );

      final labels = tester
          .widgetList<OudsLabelText>(find.byType(OudsLabelText))
          .toList();
      expect(labels, hasLength(5));
      expect(labels.map((label) => label.size), [
        OudsLabelTextSize.small,
        OudsLabelTextSize.large,
        OudsLabelTextSize.medium,
        OudsLabelTextSize.medium,
        OudsLabelTextSize.medium,
      ]);
      expect(labels.map((label) => label.weight), [
        OudsTextWeight.moderate,
        OudsTextWeight.strong,
        OudsTextWeight.strong,
        OudsTextWeight.defaultWeight,
        OudsTextWeight.defaultWeight,
      ]);
    });

    testWidgets('renders belowTextContent after the description', (
      tester,
    ) async {
      await tester.pumpWidget(
        testableWidget(
          OudsListItem(
            label: OudsListItemText(text: 'Main label'),
            description: OudsListItemText(text: 'Description'),
            belowTextContent: (context, state) =>
                const Text('Below text content'),
          ),
        ),
      );

      expect(find.text('Below text content'), findsOneWidget);
    });

    testWidgets('renders bottomContent below the main row', (tester) async {
      await tester.pumpWidget(
        testableWidget(
          OudsListItem(
            label: OudsListItemText(text: 'Main label'),
            bottomContent: (context, state) =>
                const Text('Bottom content', key: Key('bottom-content')),
          ),
        ),
      );

      expect(find.byKey(const Key('bottom-content')), findsOneWidget);
    });

    testWidgets('renders OudsListItemTrailingContent with the control state', (
      tester,
    ) async {
      await tester.pumpWidget(
        testableWidget(
          OudsListItem(
            label: OudsListItemText(text: 'Main label'),
            enable: false,
            trailing: OudsListItemTrailingContent(
              (context, state) => Text(state.name),
            ),
          ),
        ),
      );

      expect(find.text('disabled'), findsOneWidget);
    });

    testWidgets('renders OudsListItemLeadingContent with the control state', (
      tester,
    ) async {
      await tester.pumpWidget(
        testableWidget(
          OudsListItem(
            label: OudsListItemText(text: 'Main label'),
            enable: false,
            leading: OudsListItemLeadingContent(
              (context, state) => Text(state.name),
            ),
          ),
        ),
      );

      expect(find.text('disabled'), findsOneWidget);
    });

    testWidgets(
      'caps leading and trailing Content to sizeMaxSizeLeadingTrailingSlot',
      (tester) async {
        await tester.pumpWidget(
          testableWidget(
            OudsListItem(
              label: OudsListItemText(text: 'Main label'),
              leading: OudsListItemLeadingContent(
                (context, state) =>
                    Container(color: Colors.red, width: 200, height: 200),
              ),
              trailing: OudsListItemTrailingContent(
                (context, state) =>
                    Container(color: Colors.blue, width: 200, height: 200),
              ),
            ),
          ),
        );

        // Orange theme token value: dimension1200 = 96 dp.
        final redBox = find.byWidgetPredicate(
          (w) => w is Container && w.color == Colors.red,
        );
        final blueBox = find.byWidgetPredicate(
          (w) => w is Container && w.color == Colors.blue,
        );
        expect(tester.getSize(redBox), const Size(96, 96));
        expect(tester.getSize(blueBox), const Size(96, 96));
      },
    );

    testWidgets(
      'propagates the control state to labelContent, belowTextContent and '
      'bottomContent builders',
      (tester) async {
        await tester.pumpWidget(
          testableWidget(
            OudsListItem.labelContent(
              labelContent: (context, state) => Text('label-${state.name}'),
              belowTextContent: (context, state) => Text('below-${state.name}'),
              bottomContent: (context, state) => Text('bottom-${state.name}'),
              enable: false,
            ),
          ),
        );

        expect(find.text('label-disabled'), findsOneWidget);
        expect(find.text('below-disabled'), findsOneWidget);
        expect(find.text('bottom-disabled'), findsOneWidget);
      },
    );
  });

  group('OudsSmallListItem', () {
    testWidgets(
      'delegates to OudsListItem with restricted small-item content',
      (tester) async {
        await tester.pumpWidget(
          testableWidget(
            const OudsSmallListItem(
              label: OudsListItemText(text: 'Compact item'),
              description: OudsListItemText(text: 'Secondary text'),
              trailing: OudsSmallListItemTrailingText('99€'),
              decoration: OudsListItemDecorationBackgroundOnInteraction(),
            ),
          ),
        );

        final listItem = tester.widget<OudsListItem>(find.byType(OudsListItem));

        expect(listItem.label!.text.plainText, 'Compact item');
        expect(listItem.size, OudsListItemSize.smallSize);
        expect(listItem.description!.text.plainText, 'Secondary text');
        expect(listItem.overline, isNull);
        expect(listItem.extraLabel, isNull);
        expect(listItem.card, isFalse);
        expect(
          listItem.decoration,
          isA<OudsListItemDecorationBackgroundOnInteraction>(),
        );
        expect(listItem.trailing, isA<OudsListItemTrailingCustom>());
      },
    );

    testWidgets('is tappable and announced as a button when interactive', (
      tester,
    ) async {
      final semanticsHandle = tester.ensureSemantics();
      var tapCount = 0;

      await tester.pumpWidget(
        testableWidget(
          OudsSmallListItem(
            label: OudsListItemText(text: 'Compact navigate'),
            onTap: () => tapCount++,
          ),
        ),
      );

      expect(find.bySemanticsLabel('Compact navigate'), findsOneWidget);

      await tester.tap(find.text('Compact navigate'));
      await tester.pumpAndSettle();

      expect(tapCount, 1);
      semanticsHandle.dispose();
    });

    testWidgets(
      'always renders leading/trailing icons at the single small size',
      (tester) async {
        // OudsSmallListItem has no icon-size parameter: leading and trailing
        // icons must render identically regardless of status.
        await tester.pumpWidget(
          testableWidget(
            OudsSmallListItem(
              label: OudsListItemText(text: 'Compact icons'),
              leading: OudsSmallListItemLeadingIcon(Positive()),
              trailing: OudsSmallListItemTrailingIcon(Negative()),
            ),
          ),
        );

        final sizes = tester
            .widgetList<SvgPicture>(find.byType(SvgPicture))
            .map((w) => w.width)
            .toSet();

        expect(
          sizes.length,
          1,
          reason: 'leading and trailing icons must share the same fixed size',
        );
      },
    );

    testWidgets('rounds small image slots when rounded is true', (
      tester,
    ) async {
      await tester.pumpWidget(
        testableWidget(
          const OudsSmallListItem(
            label: OudsListItemText(text: 'Rounded image'),
            leading: OudsSmallListItemLeadingImage(
              asset: 'assets/component/alert/tick-confirmation-fill.svg',
              rounded: true,
            ),
            trailing: OudsSmallListItemTrailingImage(
              asset: 'assets/component/alert/tick-confirmation-fill.svg',
              rounded: true,
            ),
          ),
        ),
      );

      // Each rounded image is wrapped in a ClipRRect applying the
      // borderRadiusMediaRounded token.
      final clipRects = find.byType(ClipRRect);
      expect(clipRects, findsNWidgets(2));
    });

    testWidgets('keeps small image slots square when rounded is false', (
      tester,
    ) async {
      await tester.pumpWidget(
        testableWidget(
          const OudsSmallListItem(
            label: OudsListItemText(text: 'Square image'),
            leading: OudsSmallListItemLeadingImage(
              asset: 'assets/component/alert/tick-confirmation-fill.svg',
            ),
          ),
        ),
      );

      final svg = find.byType(SvgPicture);
      expect(svg, findsOneWidget);
      expect(
        find.ancestor(of: svg, matching: find.byType(ClipRRect)),
        findsNothing,
      );
    });

    testWidgets(
      'forwards enable into OudsSmallListItemTrailingBadge and TrailingTag',
      (tester) async {
        await tester.pumpWidget(
          testableWidget(
            OudsSmallListItem(
              label: OudsListItemText(text: 'Badge and tag'),
              enable: false,
              trailing: OudsSmallListItemTrailingBadge(
                (enable) => Text('badge-$enable'),
              ),
            ),
          ),
        );
        expect(find.text('badge-false'), findsOneWidget);

        await tester.pumpWidget(
          testableWidget(
            OudsSmallListItem(
              label: OudsListItemText(text: 'Badge and tag'),
              trailing: OudsSmallListItemTrailingTag(
                (enable) => Text('tag-$enable'),
              ),
            ),
          ),
        );
        expect(find.text('tag-true'), findsOneWidget);
      },
    );
  });

  group('skeleton', () {
    testWidgets('shows the skeleton layout when a skeleton is provided', (
      tester,
    ) async {
      await tester.pumpWidget(
        testableWidget(
          const OudsListItem(
            label: OudsListItemText(text: 'Skeleton item'),
            skeleton: true,
          ),
        ),
      );

      final layout = tester.widget<OudsSkeletonLayout>(
        find.byType(OudsSkeletonLayout),
      );
      expect(layout.visible, isTrue);
    });

    testWidgets('keeps the skeleton layout hidden by default', (tester) async {
      await tester.pumpWidget(
        testableWidget(
          const OudsListItem(label: OudsListItemText(text: 'Plain item')),
        ),
      );

      final layout = tester.widget<OudsSkeletonLayout>(
        find.byType(OudsSkeletonLayout),
      );
      expect(layout.visible, isFalse);
    });
  });

  group('icon status Accent rejection', () {
    test('rejects Accent in leading and trailing icon slots', () {
      expect(
        () => OudsListItemLeadingIcon(Accent()),
        throwsAssertionError,
        reason: 'OudsListItemLeadingIcon must reject Accent',
      );
      expect(
        () => OudsListItemTrailingIcon(Accent()),
        throwsAssertionError,
        reason: 'OudsListItemTrailingIcon must reject Accent',
      );
      expect(
        () => OudsSmallListItemLeadingIcon(Accent()),
        throwsAssertionError,
        reason: 'OudsSmallListItemLeadingIcon must reject Accent',
      );
      expect(
        () => OudsSmallListItemTrailingIcon(Accent()),
        throwsAssertionError,
        reason: 'OudsSmallListItemTrailingIcon must reject Accent',
      );
    });

    test('accepts Neutral and functional statuses', () {
      expect(
        OudsListItemLeadingIcon(Neutral(icon: 'assets/star.svg')),
        isA<OudsListItemLeadingIcon>(),
      );
      expect(
        OudsListItemTrailingIcon(Positive()),
        isA<OudsListItemTrailingIcon>(),
      );
      expect(
        OudsSmallListItemLeadingIcon(Info()),
        isA<OudsSmallListItemLeadingIcon>(),
      );
      expect(
        OudsSmallListItemTrailingIcon(Negative()),
        isA<OudsSmallListItemTrailingIcon>(),
      );
    });
  });

  group('async image', () {
    test('provider constructors keep the provider and no asset', () {
      const leading = OudsListItemLeadingImage.provider(
        provider: NetworkImage('https://example.test/a.png'),
      );
      const trailing = OudsListItemTrailingImage.provider(
        provider: NetworkImage('https://example.test/b.png'),
      );

      expect(leading.asset, isNull);
      expect(leading.provider, isA<NetworkImage>());
      expect(trailing.asset, isNull);
      expect(trailing.provider, isA<NetworkImage>());
    });

    testWidgets('shows the placeholder while the image is loading', (
      tester,
    ) async {
      await tester.pumpWidget(
        testableWidget(
          OudsListItem(
            label: OudsListItemText(text: 'Async item'),
            leading: OudsListItemLeadingImage.provider(
              provider: NeverCompletingImageProvider(),
              placeholder: const SizedBox(
                key: Key('placeholder'),
                width: 10,
                height: 10,
              ),
            ),
          ),
        ),
      );
      await tester.pump();

      expect(find.byKey(const Key('placeholder')), findsOneWidget);
    });

    testWidgets('shows the resolved image once loading succeeds', (
      tester,
    ) async {
      final image = createTestImageSync();

      await tester.pumpWidget(
        testableWidget(
          OudsListItem(
            label: OudsListItemText(text: 'Async item'),
            leading: OudsListItemLeadingImage.provider(
              provider: SucceedingImageProvider(image),
              placeholder: const SizedBox(
                key: Key('placeholder'),
                width: 10,
                height: 10,
              ),
            ),
          ),
        ),
      );
      await tester.pumpAndSettle();

      expect(find.byKey(const Key('placeholder')), findsNothing);
    });

    testWidgets('keeps the placeholder when loading fails', (tester) async {
      await tester.pumpWidget(
        testableWidget(
          OudsListItem(
            label: OudsListItemText(text: 'Async item'),
            leading: OudsListItemLeadingImage.provider(
              provider: FailingImageProvider(),
              placeholder: const SizedBox(
                key: Key('placeholder'),
                width: 10,
                height: 10,
              ),
            ),
          ),
        ),
      );
      await tester.pump();

      expect(find.byKey(const Key('placeholder')), findsOneWidget);
    });

    testWidgets('exposes the semantics label of an async image', (
      tester,
    ) async {
      final handle = tester.ensureSemantics();
      await tester.pumpWidget(
        testableWidget(
          OudsListItem(
            label: OudsListItemText(text: 'Async item'),
            leading: OudsListItemLeadingImage.provider(
              provider: NeverCompletingImageProvider(),
              semanticsLabel: 'Product photo',
            ),
          ),
        ),
      );

      // The label is merged into the item node by MergeSemantics, so read
      // the merged semantics instead of searching for a standalone label.
      final semantics = tester.getSemantics(find.text('Async item'));
      expect(semantics.label, contains('Product photo'));
      handle.dispose();
    });

    testWidgets('small list item supports async images', (tester) async {
      await tester.pumpWidget(
        testableWidget(
          OudsSmallListItem(
            label: OudsListItemText(text: 'Async small item'),
            leading: OudsSmallListItemLeadingImage.provider(
              provider: NeverCompletingImageProvider(),
              placeholder: const SizedBox(
                key: Key('placeholder'),
                width: 10,
                height: 10,
              ),
            ),
          ),
        ),
      );
      await tester.pump();

      expect(find.byKey(const Key('placeholder')), findsOneWidget);
    });
  });
}

TextSpan? _findTextSpan(InlineSpan span, String text) {
  if (span is! TextSpan) return null;
  if (span.text == text) return span;
  for (final child in span.children ?? const <InlineSpan>[]) {
    final match = _findTextSpan(child, text);
    if (match != null) return match;
  }
  return null;
}

/// Resolves the effective color of [label] from its own element context,
/// mirroring the `color` getter replaced by `colorBuilder`.
Color? resolvedLabelColor(WidgetTester tester, OudsLabelText label) =>
    label.colorBuilder?.call(tester.element(find.byWidget(label)));
