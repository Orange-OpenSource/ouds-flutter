// Software Name: OUDS Flutter
// SPDX-FileCopyrightText: Copyright (c) Orange SA
// SPDX-License-Identifier: MIT
//
// This software is distributed under the MIT license,
// the text of which is available at https://opensource.org/license/MIT/
// or see the "LICENSE" file for more details.


import 'package:flutter/gestures.dart';
import 'package:flutter/semantics.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:ouds_core/components/bottom_sheet/ouds_bottom_sheet_scaffold.dart';
import 'package:ouds_core/components/bottom_sheet/ouds_modal_bottom_sheet.dart';
import 'package:ouds_core/components/button/internal/ouds_button_background_modifier.dart';
import 'package:ouds_core/components/button/ouds_button.dart';
import 'package:ouds_core/components/card/internal/ouds_card_style.dart';
import 'package:ouds_core/components/card/internal/ouds_card_surface.dart';
import 'package:ouds_core/components/card/ouds_action_card.dart';
import 'package:ouds_core/components/card/ouds_card.dart';
import 'package:ouds_core/components/card/ouds_card_on_background_color.dart';
import 'package:ouds_core/components/link/ouds_link.dart';
import 'package:ouds_core/components/ouds_colored_box.dart';
import 'package:ouds_core/components/progress_indicator/ouds_progress_indicator.dart';
import 'package:ouds_core/components/skeleton/ouds_skeleton.dart';
import 'package:ouds_core/components/switch/ouds_switch_item.dart';
import 'package:ouds_core/components/typography/ouds_body_text.dart';
import 'package:ouds_core/l10n/gen/ouds_localizations.dart';
import 'package:ouds_theme_contract/config/component/ouds_card_config.dart';
import 'package:ouds_theme_contract/config/ouds_theme_config_model.dart';
import 'package:ouds_theme_contract/ouds_theme.dart';
import 'package:ouds_theme_orange/orange_theme.dart';

Widget _host(
    Widget child, {
      ThemeMode mode = ThemeMode.light,
      TextDirection direction = TextDirection.ltr,
      double textScale = 1,
    }) {
  final theme = OrangeTheme();
  return MaterialApp(
    theme: theme.themeData,
    darkTheme: theme.darkThemeData,
    themeMode: mode,
    localizationsDelegates: OudsLocalizations.localizationsDelegates,
    supportedLocales: OudsLocalizations.supportedLocales,
    home: OudsTheme(
      themeContract: theme,
      themeMode: mode,
      onColoredSurface: false,
      child: Builder(
        builder: (context) => MediaQuery(
          data: MediaQuery.of(context)
              .copyWith(textScaler: TextScaler.linear(textScale)),
          child: Directionality(
            textDirection: direction,
            child: Scaffold(
              body: Center(child: SizedBox(width: 320, child: child)),
            ),
          ),
        ),
      ),
    ),
  );
}

Material _surface(WidgetTester tester) => tester.widget<Material>(
  find
      .descendant(
    of: find.byType(OudsCardSurface),
    matching: find.byType(Material),
  )
      .first,
);

Color _defaultOnBackgroundColor(WidgetTester tester, Key key) {
  final context = tester.element(find.byKey(key));
  return OudsCardOnBackgroundColor.defaultColor.getValue(context);
}

void main() {
  group('OudsCard', () {
    testWidgets('names the group without merging its content or actions', (
        tester,
        ) async {
      final handle = tester.ensureSemantics();
      var first = 0;
      var second = 0;
      await tester.pumpWidget(
        _host(
          OudsCard.elevated(
            semanticsLabel: 'Manage plan',
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                const Text('Your current mobile plan'),
                OudsLink(label: 'View plan', onPressed: () => first++),
                OudsLink(label: 'Manage options', onPressed: () => second++),
              ],
            ),
          ),
        ),
      );
      await tester.pumpAndSettle();

      final group = tester.getSemantics(find.bySemanticsLabel('Manage plan'));
      expect(group.label, 'Manage plan');
      expect(group.flagsCollection.isButton, isFalse);
      expect(group.getSemanticsData().hasAction(SemanticsAction.tap), isFalse);
      expect(find.bySemanticsLabel('Your current mobile plan'), findsOneWidget);
      await tester.tap(find.text('View plan'));
      await tester.pumpAndSettle();
      await tester.tap(find.text('Manage options'));
      await tester.pumpAndSettle();
      expect(first, 1);
      expect(second, 1);
      handle.dispose();
    });

    testWidgets('keyboard focus goes to children, never the container', (
        tester,
        ) async {
      await tester.pumpWidget(
        _host(
          OudsCard.elevated(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                TextButton(onPressed: () {}, child: const Text('First')),
                TextButton(onPressed: () {}, child: const Text('Second')),
              ],
            ),
          ),
        ),
      );
      await tester.sendKeyEvent(LogicalKeyboardKey.tab);
      await tester.pump();
      final firstButton = tester.element(find.text('First'));
      expect(Focus.of(firstButton).hasFocus, isTrue);
      await tester.sendKeyEvent(LogicalKeyboardKey.tab);
      await tester.pump();
      final secondButton = tester.element(find.text('Second'));
      expect(Focus.of(secondButton).hasFocus, isTrue);
      expect(find.byType(InkWell), findsNWidgets(2));
    });

    testWidgets('disabled content blocks native pointer and semantic actions', (
        tester,
        ) async {
      final handle = tester.ensureSemantics();
      var count = 0;
      await tester.pumpWidget(
        _host(
          OudsCard.elevated(
            enabled: false,
            child: TextButton(
              onPressed: () => count++,
              child: const Text('View plan'),
            ),
          ),
        ),
      );
      await tester.pumpAndSettle();
      await tester.tap(find.text('View plan'), warnIfMissed: false);
      await tester.sendKeyEvent(LogicalKeyboardKey.tab);
      await tester.sendKeyEvent(LogicalKeyboardKey.enter);
      await tester.pumpAndSettle();
      expect(count, 0);
      final button = tester.getSemantics(find.bySemanticsLabel('View plan'));
      expect(button.getSemanticsData().hasAction(SemanticsAction.tap), isFalse);
      handle.dispose();
    });

    testWidgets('disabled card renders its OUDS content as disabled', (
        tester,
        ) async {
      Widget card({required bool enabled, required Widget child}) =>
          _host(OudsCard.elevated(enabled: enabled, child: child));
      Color? textColor(WidgetTester tester, String text) {
        Color? found;
        tester
            .widget<RichText>(find.text(text, findRichText: true))
            .text
            .visitChildren((span) {
          if (span is TextSpan && span.text == text) {
            found = span.style?.color;
          }
          return true;
        });
        return found;
      }

      Widget content() => Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          const OudsBodyText(text: 'Plan'),
          OudsButton(
            label: 'View plan',
            appearance: OudsButtonAppearance.strong,
            onPressed: () {},
          ),
        ],
      );
      await tester.pumpWidget(card(enabled: true, child: content()));
      final context = tester.element(find.byType(OudsCard));
      final colors = OudsTheme.of(context).colorScheme(context);
      expect(textColor(tester, 'Plan'), colors.contentDefault);

      await tester.pumpWidget(card(enabled: false, child: content()));
      await tester.pumpAndSettle();
      expect(textColor(tester, 'Plan'), colors.contentDisabled);

      await tester.pumpWidget(
        card(
          enabled: false,
          child: const OudsCard.elevated(child: OudsBodyText(text: 'Nested')),
        ),
      );
      await tester.pumpAndSettle();
      expect(textColor(tester, 'Nested'), colors.contentDisabled);
    });

    testWidgets(
      'elevated status colors are backgrounds, not content overlays',
          (tester) async {
        for (final enabled in [true, false]) {
          await tester.pumpWidget(
            _host(
              OudsCard.elevated(
                enabled: enabled,
                child: const OudsBodyText(text: 'Plan'),
              ),
            ),
          );
          final context = tester.element(find.byType(OudsCard));
          final cardTokens = OudsTheme.of(context)
              .componentsTokens(context)
              .card;
          final cardColor = enabled
              ? cardTokens.colorBgElevatedEnabled
              : cardTokens.colorBgElevatedDisabled;
          final backgroundColor = OudsCardOnBackgroundColor.defaultColor
              .getValue(context);

          expect(
            _surface(tester).color,
            Color.alphaBlend(cardColor, backgroundColor),
          );
          expect(find.text('Plan'), findsOneWidget);
          expect(
            find.descendant(
              of: find.byType(OudsCardSurface),
              matching: find.byWidgetPredicate(
                    (widget) =>
                widget is ColoredBox &&
                    widget.color ==
                        Color.alphaBlend(cardColor, backgroundColor),
              ),
            ),
            findsNothing,
          );
        }
      },
    );

    testWidgets('alternative elevated background blends over selected color', (
        tester,
        ) async {
      for (final enabled in [true, false]) {
        await tester.pumpWidget(
          _host(
            OudsCard.elevated(
              enabled: enabled,
              alternativeBackground: true,
              onBackgroundColor: OudsCardOnBackgroundColor.backgroundSecondary,
              child: const SizedBox(height: 48),
            ),
          ),
        );

        final context = tester.element(find.byType(OudsCard));
        final colors = OudsTheme.of(context).colorScheme(context);
        final alternativeColor = enabled
            ? colors.actionSupportEnabled
            : colors.actionSupportDisabled;
        expect(
          _surface(tester).color,
          Color.alphaBlend(alternativeColor, colors.bgSecondary),
        );
        expect(
          find.descendant(
            of: find.byType(OudsCardSurface),
            matching: find.byWidgetPredicate(
                  (widget) =>
              widget is ColoredBox && widget.color == alternativeColor,
            ),
          ),
          findsNothing,
        );
      }
    });

    testWidgets('disabled card disables control items', (tester) async {
      var changes = 0;
      Widget card(bool enabled) => _host(
        OudsCard.elevated(
          enabled: enabled,
          child: OudsSwitchButtonItem(
            value: false,
            title: 'Notifications',
            onChanged: (_) => changes++,
          ),
        ),
      );
      await tester.pumpWidget(card(false));
      await tester.pumpAndSettle();
      await tester.tap(find.text('Notifications'), warnIfMissed: false);
      expect(changes, 0);
      await tester.pumpWidget(card(true));
      await tester.pumpAndSettle();
      await tester.tap(find.text('Notifications'));
      await tester.pumpAndSettle();
      expect(changes, 1);
    });

    testWidgets('disabled card blocks OUDS actions and restores on re-enable', (
        tester,
        ) async {
      final handle = tester.ensureSemantics();
      var count = 0;
      Widget card(bool enabled) => _host(
        OudsCard.elevated(
          enabled: enabled,
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              OudsButton(
                label: 'View plan',
                appearance: OudsButtonAppearance.strong,
                onPressed: () => count++,
              ),
              OudsLink(label: 'Manage options', onPressed: () => count++),
            ],
          ),
        ),
      );
      await tester.pumpWidget(card(false));
      await tester.pumpAndSettle();
      for (final name in ['View plan', 'Manage options']) {
        final node = tester.getSemantics(find.bySemanticsLabel(name));
        expect(node.getSemanticsData().hasAction(SemanticsAction.tap), isFalse);
        await tester.tap(find.text(name), warnIfMissed: false);
      }
      await tester.pumpAndSettle();
      expect(count, 0);
      await tester.pumpWidget(card(true));
      await tester.pumpAndSettle();
      await tester.tap(find.text('View plan'));
      await tester.pumpAndSettle();
      await tester.tap(find.text('Manage options'));
      await tester.pumpAndSettle();
      expect(count, 2);
      handle.dispose();
    });

    testWidgets('a nested card cannot re-enable its disabled parent', (
        tester,
        ) async {
      final handle = tester.ensureSemantics();
      await tester.pumpWidget(
        _host(
          OudsCard.elevated(
            enabled: false,
            child: OudsActionCard.elevated(
              semanticsLabel: 'View plan',
              onPressed: () {},
              child: const SizedBox(height: 100, child: Text('Plan')),
            ),
          ),
        ),
      );
      await tester.pumpAndSettle();
      final node = tester.getSemantics(find.bySemanticsLabel('View plan'));
      expect(node.getSemanticsData().hasAction(SemanticsAction.tap), isFalse);
      handle.dispose();
    });

    testWidgets('named constructors select their card variants', (
        tester,
        ) async {
      await tester.pumpWidget(
        _host(
          Column(
            children: [
              const OudsCard.elevated(child: SizedBox(height: 40)),
              const OudsCard.filled(child: SizedBox(height: 40)),
              const OudsCard.outlined(child: SizedBox(height: 40)),
            ],
          ),
        ),
      );

      final cards = tester
          .widgetList<OudsCardSurface>(find.byType(OudsCardSurface))
          .toList();
      expect(cards.map((card) => card.style), [
        OudsCardStyle.elevated,
        OudsCardStyle.filled,
        OudsCardStyle.outlined,
      ]);
    });

    testWidgets('never shows hover or press feedback', (tester) async {
      await tester.pumpWidget(
        _host(
          const OudsCard.elevated(
            child: SizedBox(height: 100, child: Text('Plan')),
          ),
        ),
      );
      final mouse = await tester.createGesture(kind: PointerDeviceKind.mouse);
      addTearDown(mouse.removePointer);
      await mouse.addPointer();
      await mouse.moveTo(tester.getCenter(find.byType(OudsCard)));
      await tester.pump();
      expect(find.byType(InkWell), findsNothing);
      final context = tester.element(find.byType(OudsCard));
      final colors = OudsTheme.of(context).colorScheme(context);
      for (final color in [
        colors.actionSupportHover,
        colors.actionSupportPressed,
      ]) {
        expect(
          find.descendant(
            of: find.byType(OudsCard),
            matching: find.byWidgetPredicate(
                  (widget) => widget is ColoredBox && widget.color == color,
            ),
          ),
          findsNothing,
        );
      }
    });
  });

  group('OudsActionCard', () {
    testWidgets('named constructors select their card variants', (
        tester,
        ) async {
      await tester.pumpWidget(
        _host(
          Column(
            children: [
              OudsActionCard.elevated(
                semanticsLabel: 'Elevated card',
                onPressed: () {},
                child: const SizedBox(height: 40),
              ),
              OudsActionCard.filled(
                semanticsLabel: 'Filled card',
                onPressed: () {},
                child: const SizedBox(height: 40),
              ),
              OudsActionCard.outlined(
                semanticsLabel: 'Outlined card',
                onPressed: () {},
                child: const SizedBox(height: 40),
              ),
            ],
          ),
        ),
      );

      final cards = tester
          .widgetList<OudsCardSurface>(find.byType(OudsCardSurface))
          .toList();
      expect(cards.map((card) => card.style), [
        OudsCardStyle.elevated,
        OudsCardStyle.filled,
        OudsCardStyle.outlined,
      ]);
    });

    testWidgets(
      'keeps the card action and exposes interactive child actions',
          (tester) async {
        final handle = tester.ensureSemantics();
        var primary = 0;
        var buttonAction = 0;
        var linkAction = 0;
        await tester.pumpWidget(
          _host(
            OudsActionCard.elevated(
              semanticsLabel: 'Activate your eSIM',
              onPressed: () => primary++,
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  const Text('Instructions for activating your eSIM'),
                  OudsButton(
                    label: 'Activate',
                    appearance: OudsButtonAppearance.strong,
                    onPressed: () => buttonAction++,
                  ),
                  OudsLink(
                    label: 'Manage options',
                    onPressed: () => linkAction++,
                  ),
                ],
              ),
            ),
          ),
        );
        await tester.pumpAndSettle();
        final node = tester.getSemantics(
          find.bySemanticsLabel('Activate your eSIM'),
        );
        expect(node.label, 'Activate your eSIM');
        expect(node.flagsCollection.isButton, isTrue);
        expect(node.getSemanticsData().hasAction(SemanticsAction.tap), isTrue);
        expect(find.bySemanticsLabel('Activate'), findsOneWidget);
        expect(find.bySemanticsLabel('Manage options'), findsOneWidget);
        expect(
          tester
              .getSemantics(find.bySemanticsLabel('Activate'))
              .getSemanticsData()
              .hasAction(SemanticsAction.tap),
          isTrue,
        );
        final buttonNode = tester.getSemantics(
          find.bySemanticsLabel('Activate'),
        );
        final linkNode = tester.getSemantics(
          find.bySemanticsLabel('Manage options'),
        );

        await tester.tap(find.text('Activate'));
        await tester.pumpAndSettle();
        expect(primary, 0);
        expect(buttonAction, 1);
        expect(linkAction, 0);
        await tester.tap(find.text('Manage options'));
        await tester.pumpAndSettle();
        expect(primary, 0);
        expect(buttonAction, 1);
        expect(linkAction, 1);
        for (final node in [buttonNode, linkNode]) {
          tester.binding.performSemanticsAction(
            SemanticsActionEvent(
              type: SemanticsAction.tap,
              viewId: tester.view.viewId,
              nodeId: node.id,
            ),
          );
        }
        await tester.pumpAndSettle();
        expect(primary, 0);
        expect(buttonAction, 2);
        expect(linkAction, 2);

        await tester.tap(find.text('Instructions for activating your eSIM'));
        await tester.pumpAndSettle();
        expect(primary, 1);

        tester.binding.performSemanticsAction(
          SemanticsActionEvent(
            type: SemanticsAction.tap,
            viewId: tester.view.viewId,
            nodeId: node.id,
          ),
        );
        await tester.pumpAndSettle();
        expect(primary, 2);
        expect(buttonAction, 2);
        expect(linkAction, 2);
        handle.dispose();
      },
      variant: TargetPlatformVariant({
        TargetPlatform.android,
        TargetPlatform.iOS,
      }),
    );

    for (final disabledByCallback in [true, false]) {
      testWidgets(
        'cannot activate when disabled by ${disabledByCallback ? 'callback' : 'flag'}',
            (tester) async {
          final handle = tester.ensureSemantics();
          var count = 0;
          await tester.pumpWidget(
            _host(
              OudsActionCard.elevated(
                semanticsLabel: 'View plan',
                enabled: disabledByCallback,
                onPressed: disabledByCallback ? null : () => count++,
                child: const SizedBox(height: 100, child: Text('Plan')),
              ),
            ),
          );
          final node = tester.getSemantics(find.bySemanticsLabel('View plan'));
          expect(
            node.hasFlag(SemanticsFlag.isEnabled),
            isFalse,
          );
          expect(node.flagsCollection.isEnabled.name, 'isFalse');
          expect(
            node.getSemanticsData().hasAction(SemanticsAction.tap),
            isFalse,
          );
          await tester.tap(find.text('Plan'), warnIfMissed: false);
          await tester.sendKeyEvent(LogicalKeyboardKey.tab);
          await tester.sendKeyEvent(LogicalKeyboardKey.enter);
          await tester.pumpAndSettle();
          expect(count, 0);
          handle.dispose();
        },
      );
    }

    testWidgets('hover, focus and press feedback spans the surface', (
        tester,
        ) async {
      await tester.pumpWidget(
        _host(
          OudsActionCard.filled(
            semanticsLabel: 'View plan',
            onPressed: () {},
            child: const SizedBox(height: 100, child: Text('Plan')),
          ),
        ),
      );
      final context = tester.element(find.byType(OudsActionCard));
      final colors = OudsTheme.of(context).colorScheme(context);
      Finder overlay(Color color) => find.byWidgetPredicate(
            (widget) => widget is ColoredBox && widget.color == color,
      );
      final mouse = await tester.createGesture(kind: PointerDeviceKind.mouse);
      addTearDown(mouse.removePointer);
      await mouse.addPointer();
      await mouse.moveTo(tester.getCenter(find.byType(OudsActionCard)));
      await tester.pump();
      expect(overlay(colors.actionSupportHover), findsOneWidget);
      expect(
        tester.getSize(overlay(colors.actionSupportHover)),
        tester.getSize(find.byType(OudsActionCard)),
      );
      await mouse.down(tester.getCenter(find.byType(OudsActionCard)));
      await tester.pump();
      expect(overlay(colors.actionSupportPressed), findsOneWidget);
      await mouse.up();
      await mouse.moveTo(Offset.zero);
      await tester.pumpAndSettle();
      await tester.sendKeyEvent(LogicalKeyboardKey.tab);
      await tester.pump();
      expect(overlay(colors.actionSupportFocus), findsOneWidget);
      Finder focusBorder(Color color) => find.byWidgetPredicate((widget) {
        if (widget is! DecoratedBox) {
          return false;
        }
        final decoration = widget.decoration;
        if (decoration is! BoxDecoration) {
          return false;
        }
        final border = decoration.border;
        return border is Border &&
            border.top.color == color &&
            border.left.color == color;
      });
      expect(focusBorder(colors.borderFocus), findsOneWidget);
      expect(focusBorder(colors.borderFocusInset), findsOneWidget);
      expect(
        tester.getSize(focusBorder(colors.borderFocus)).width,
        greaterThan(tester.getSize(find.byType(OudsActionCard)).width),
      );
    });

    testWidgets('loading retains size, announces progress and blocks actions', (
        tester,
        ) async {
      final handle = tester.ensureSemantics();
      var count = 0;
      Widget card(OudsCardLoader? loader) => _host(
        OudsActionCard.elevated(
          semanticsLabel: 'Activate eSIM',
          onPressed: () => count++,
          loader: loader,
          child: const SizedBox(height: 100, child: Text('Activation details')),
        ),
      );
      await tester.pumpWidget(card(null));
      final initialSize = tester.getSize(find.byType(OudsActionCard));
      await tester.pumpWidget(card(const OudsCardLoader()));
      await tester.pump();
      expect(tester.getSize(find.byType(OudsActionCard)), initialSize);
      final node = tester.getSemantics(find.bySemanticsLabel('Activate eSIM'));
      expect(node.value, 'Loading');
      expect(node.getSemanticsData().hasAction(SemanticsAction.tap), isFalse);
      expect(node.flagsCollection.isLiveRegion, isTrue);
      expect(find.text('Activation details').hitTestable(), findsNothing);
      await tester.tap(find.byType(OudsActionCard), warnIfMissed: false);
      await tester.pump();
      expect(count, 0);

      final indicator = tester.widget<OudsCircularProgressIndicator>(
        find.byType(OudsCircularProgressIndicator),
      );
      expect(indicator.progressType, OudsProgressIndicatorType.indeterminate);
      await tester.pumpWidget(card(null));
      await tester.pumpAndSettle();
      await tester.tap(find.text('Activation details'));
      await tester.pumpAndSettle();
      expect(count, 1);
      handle.dispose();
    });

    testWidgets('disabling a loading card takes precedence over its loader', (
        tester,
        ) async {
      await tester.pumpWidget(
        _host(
          OudsActionCard.elevated(
            semanticsLabel: 'Activate eSIM',
            enabled: false,
            onPressed: () {},
            loader: const OudsCardLoader(),
            child: const SizedBox(
              height: 100,
              child: Text('Activation details'),
            ),
          ),
        ),
      );
      await tester.pumpAndSettle();
      expect(find.byType(OudsCircularProgressIndicator), findsNothing);
      expect(find.text('Activation details'), findsOneWidget);
    });

    testWidgets('skeleton hides card semantics and interaction', (
        tester,
        ) async {
      final handle = tester.ensureSemantics();
      var count = 0;
      await tester.pumpWidget(
        _host(
          OudsActionCard.elevated(
            semanticsLabel: 'View plan',
            onPressed: () => count++,
            skeleton: const OudsSkeleton(animated: false),
            child: const SizedBox(height: 100, child: Text('Plan')),
          ),
        ),
      );
      await tester.pump();
      expect(find.bySemanticsLabel('View plan'), findsNothing);
      await tester.tap(find.byType(OudsActionCard), warnIfMissed: false);
      await tester.sendKeyEvent(LogicalKeyboardKey.tab);
      await tester.sendKeyEvent(LogicalKeyboardKey.enter);
      await tester.pump();
      expect(count, 0);
      handle.dispose();
    });
  });

  group('Card styles and layout', () {
    for (final actionable in [false, true]) {
      testWidgets('theme config updates rounding for actionable=$actionable', (
          tester,
          ) async {
        final card = actionable
            ? OudsActionCard.elevated(
          semanticsLabel: 'Plan',
          onPressed: () {},
          child: const SizedBox(height: 100),
        )
            : const OudsCard.elevated(child: SizedBox(height: 100));
        BorderRadiusGeometry radius() =>
            (_surface(tester).shape! as RoundedRectangleBorder).borderRadius;
        await tester.pumpWidget(_host(card));
        expect(radius(), BorderRadius.zero);
        for (final rounded in [true, false, null]) {
          await tester.pumpWidget(
            _host(
              OudsThemeConfigModel(
                card: OudsCardConfig(rounded: rounded),
                child: card,
              ),
            ),
          );
          await tester.pumpAndSettle();
          final context = tester.element(find.byType(OudsCardSurface));
          expect(
            radius(),
            BorderRadius.circular(
              rounded == true
                  ? OudsTheme.of(context).borderTokens.radiusLarge
                  : OudsTheme.of(context).borderTokens.radiusNone,
            ),
          );
        }
      });
    }

    for (final mode in [ThemeMode.light, ThemeMode.dark]) {
      for (final style in OudsCardStyle.values) {
        testWidgets('$style in $mode uses theme values and natural height', (
            tester,
            ) async {
          final card = switch (style) {
            OudsCardStyle.filled => OudsCard.filled(
              divider: true,
              backgroundColor: true,
              child: const SizedBox(height: 100),
            ),
            OudsCardStyle.outlined => OudsCard.outlined(
              divider: true,
              backgroundColor: true,
              child: const SizedBox(height: 100),
            ),
            OudsCardStyle.elevated => OudsCard.elevated(
              divider: true,
              child: const SizedBox(height: 100),
            ),
          };
          await tester.pumpWidget(
            _host(
              OudsThemeConfigModel(
                card: const OudsCardConfig(rounded: true),
                child: card,
              ),
              mode: mode,
            ),
          );
          final context = tester.element(find.byType(OudsCard));
          final theme = OudsTheme.of(context);
          final material = _surface(tester);
          expect(
            material.elevation,
            style == OudsCardStyle.elevated
                ? theme.elevationTokens.raised
                : theme.elevationTokens.none,
          );
          expect(material.color, switch (style) {
            OudsCardStyle.filled ||
            OudsCardStyle.outlined => Colors.transparent,
            OudsCardStyle.elevated => Color.alphaBlend(
              theme.componentsTokens(context).card.colorBgElevatedEnabled,
              OudsCardOnBackgroundColor.defaultColor.getValue(context),
            ),
          });
          final shape = material.shape! as RoundedRectangleBorder;
          expect(
            shape.borderRadius,
            BorderRadius.circular(theme.borderTokens.radiusLarge),
          );
          expect(
            shape.side.style,
            style == OudsCardStyle.outlined
                ? BorderStyle.solid
                : BorderStyle.none,
          );
          final divider = find.byWidgetPredicate(
                (widget) =>
            widget is ColoredBox &&
                widget.color == theme.colorScheme(context).borderMuted,
          );
          expect(
            divider,
            style == OudsCardStyle.filled ? findsOneWidget : findsNothing,
          );
          expect(tester.getSize(find.byType(OudsCard)).height, 100);
        });
      }
    }

    testWidgets('supports RTL, landscape and large system text', (
        tester,
        ) async {
      tester.view.physicalSize = const Size(1000, 600);
      tester.view.devicePixelRatio = 1;
      addTearDown(tester.view.resetPhysicalSize);
      addTearDown(tester.view.resetDevicePixelRatio);
      await tester.pumpWidget(
        _host(
          OudsActionCard.elevated(
            semanticsLabel: 'View your plan',
            onPressed: () {},
            child: const Padding(
              padding: EdgeInsets.all(16),
              child: Text('View your mobile plan and available options'),
            ),
          ),
          direction: TextDirection.rtl,
          textScale: 2,
        ),
      );
      await tester.pumpAndSettle();
      expect(tester.takeException(), isNull);
      expect(
        tester.getSize(find.byType(OudsActionCard)).height,
        greaterThan(48),
      );
    });
  });

  group('OudsCardOnBackgroundColor', () {
    testWidgets('keeps strong button press state orange on inverse-low', (
        tester,
        ) async {
      const key = ValueKey('inverse-low-button-probe');
      await tester.pumpWidget(
        _host(
          OudsColoredBox(
            color: OudsColoredBoxColor.backgroundInverseLow,
            child: Builder(key: key, builder: (context) => const SizedBox()),
          ),
          mode: ThemeMode.dark,
        ),
      );

      final context = tester.element(find.byKey(key));
      final theme = OudsTheme.of(context);
      final pressedColor = OudsButtonBackgroundModifier.resolveBackgroundColor(
        context,
        OudsButtonAppearance.strong,
        null,
      ).resolve({WidgetState.pressed});

      expect(pressedColor, theme.colorScheme(context).actionPressed);
    });

    testWidgets(
      'renders an elevated card in dark mode over the inverse-low background',
          (tester) async {
        await tester.pumpWidget(
          _host(
            OudsColoredBox(
              color: OudsColoredBoxColor.backgroundInverseLow,
              child: OudsCard.elevated(
                child: const SizedBox(height: 48, child: Text('Card')),
              ),
            ),
          ),
        );

        final cardContext = tester.element(find.byType(OudsCard));
        final inverseLow = OudsCardOnBackgroundColor.backgroundInverseLow
            .getValue(cardContext);
        final token = OudsTheme.of(cardContext)
            .componentsTokens(cardContext)
            .card
            .colorBgElevatedEnabled;
        expect(OudsTheme.modeOf(cardContext), ThemeMode.dark);
        expect(_surface(tester).color, Color.alphaBlend(token, inverseLow));
      },
    );

    testWidgets('uses the primary background on non-background boxes', (
        tester,
        ) async {
      const key = ValueKey('brand-box-probe');
      await tester.pumpWidget(
        _host(
          OudsColoredBox(
            color: OudsColoredBoxColor.backgroundSecondary,
            child: OudsColoredBox(
              color: OudsColoredBoxColor.brandPrimary,
              child: Builder(key: key, builder: (_) => const SizedBox()),
            ),
          ),
        ),
      );
      final context = tester.element(find.byKey(key));
      expect(
        _defaultOnBackgroundColor(tester, key),
        OudsTheme.of(context).colorScheme(context).bgPrimary,
      );
    });

    testWidgets('renders an elevated card in dark mode on inverse-low', (
        tester,
        ) async {
      const key = ValueKey('elevated-low-probe');
      await tester.pumpWidget(
        _host(
          OudsColoredBox(
            color: OudsColoredBoxColor.backgroundInverseLow,
            child: OudsCard.elevated(
              child: Builder(key: key, builder: (_) => const SizedBox()),
            ),
          ),
        ),
      );

      final context = tester.element(find.byKey(key));
      expect(OudsTheme.modeOf(context), ThemeMode.dark);
      expect(
        OudsTheme.of(context)
            .componentsTokens(context)
            .card
            .colorBgElevatedEnabled,
        const Color(0x0affffff),
      );
    });

    for (final mode in [ThemeMode.light, ThemeMode.dark]) {
      testWidgets('inverts an elevated card on inverse-high in $mode', (
          tester,
          ) async {
        const key = ValueKey('elevated-high-probe');
        await tester.pumpWidget(
          _host(
            OudsColoredBox(
              color: OudsColoredBoxColor.backgroundInverseHigh,
              child: OudsCard.elevated(
                child: Builder(key: key, builder: (_) => const SizedBox()),
              ),
            ),
            mode: mode,
          ),
        );

        expect(
          OudsTheme.modeOf(tester.element(find.byKey(key))),
          mode == ThemeMode.light ? ThemeMode.dark : ThemeMode.light,
        );
      });
    }

    testWidgets('keeps an elevated card unchanged on other backgrounds', (
        tester,
        ) async {
      const key = ValueKey('elevated-other-probe');
      await tester.pumpWidget(
        _host(
          OudsColoredBox(
            color: OudsColoredBoxColor.backgroundSecondary,
            child: OudsCard.elevated(
              child: Builder(key: key, builder: (_) => const SizedBox()),
            ),
          ),
        ),
      );

      expect(
        OudsTheme.modeOf(tester.element(find.byKey(key))),
        ThemeMode.light,
      );
    });

    testWidgets('detects an OudsColoredBox background', (tester) async {
      const key = ValueKey('colored-box-probe');
      await tester.pumpWidget(
        _host(
          OudsColoredBox(
            color: OudsColoredBoxColor.backgroundSecondary,
            child: Builder(key: key, builder: (context) => const SizedBox()),
          ),
        ),
      );

      final context = tester.element(find.byKey(key));
      expect(
        _defaultOnBackgroundColor(tester, key),
        OudsTheme.of(context).colorScheme(context).bgSecondary,
      );
    });

    testWidgets('uses the modal overlay in a persistent bottom sheet', (
        tester,
        ) async {
      const key = ValueKey('persistent-sheet-probe');
      await tester.pumpWidget(
        _host(
          OudsBottomSheetScaffold(
            sheetContent: (_) =>
                Builder(key: key, builder: (context) => const SizedBox()),
            content: (_) => const SizedBox(),
          ),
        ),
      );

      final context = tester.element(find.byKey(key));
      expect(
        _defaultOnBackgroundColor(tester, key),
        OudsTheme.of(context).colorScheme(context).overlayModal,
      );
    });

    testWidgets('uses the modal overlay in a modal bottom sheet', (
        tester,
        ) async {
      const key = ValueKey('modal-sheet-probe');
      final theme = OrangeTheme();
      await tester.pumpWidget(
        MaterialApp(
          theme: theme.themeData,
          localizationsDelegates: OudsLocalizations.localizationsDelegates,
          supportedLocales: OudsLocalizations.supportedLocales,
          builder: (_, child) => OudsTheme(
            themeContract: theme,
            themeMode: ThemeMode.light,
            onColoredSurface: false,
            child: child!,
          ),
          home: Builder(
            builder: (context) => TextButton(
              onPressed: () async {
                await OudsModalBottomSheet(
                  builder: (_) =>
                      Builder(key: key, builder: (context) => const SizedBox()),
                ).show(context: context);
              },
              child: const Text('Open sheet'),
            ),
          ),
        ),
      );
      await tester.tap(find.text('Open sheet'));
      await tester.pumpAndSettle();

      final context = tester.element(find.byKey(key));
      expect(
        _defaultOnBackgroundColor(tester, key),
        OudsTheme.of(context).colorScheme(context).overlayModal,
      );
    });
  });
}
