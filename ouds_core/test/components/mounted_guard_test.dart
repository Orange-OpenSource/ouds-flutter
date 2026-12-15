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

import 'dart:ui';

import 'package:material_ui/material_ui.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:ouds_core/components/checkbox/ouds_checkbox.dart'
    show OudsCheckbox;
import 'package:ouds_core/components/card/internal/ouds_card_scope.dart'
    show OudsCardScope;
import 'package:ouds_core/components/chip/ouds_filter_chip.dart'
    show OudsFilterChip;
import 'package:ouds_core/components/chip/ouds_suggestion_chip.dart'
    show OudsSuggestionChip;
import 'package:ouds_core/components/radio_button/ouds_radio_button.dart'
    show OudsRadioButton;
import 'package:ouds_core/components/switch/ouds_switch.dart' show OudsSwitch;
import 'package:ouds_core/components/switch/ouds_switch_item.dart'
    show OudsSwitchButtonItem;
import 'package:ouds_theme_contract/ouds_theme.dart';
import 'package:ouds_theme_orange/orange_theme.dart';

/// Wraps a widget with the minimum setup required for widget tests.
Widget _testableWidget(Widget child) {
  final theme = OrangeTheme();
  return MaterialApp(
    theme: theme.themeData,
    darkTheme: theme.darkThemeData,
    home: OudsTheme(
      themeContract: theme,
      themeMode: ThemeMode.light,
      onColoredSurface: false,
      child: Scaffold(body: child),
    ),
  );
}

final _deferredCallbackWidgets =
    <({String name, Type type, Widget Function(VoidCallback) build})>[
      (
        name: 'OudsCheckbox',
        type: OudsCheckbox,
        build: (callback) =>
            OudsCheckbox(value: false, onChanged: (_) => callback()),
      ),
      (
        name: 'OudsRadioButton',
        type: OudsRadioButton<int>,
        build: (callback) => OudsRadioButton<int>(
          value: 1,
          groupValue: 0,
          onChanged: (_) => callback(),
        ),
      ),
      (
        name: 'OudsSwitch',
        type: OudsSwitch,
        build: (callback) =>
            OudsSwitch(value: false, onChanged: (_) => callback()),
      ),
      (
        name: 'OudsFilterChip',
        type: OudsFilterChip,
        build: (callback) =>
            OudsFilterChip(label: 'Filter', onSelected: (_) => callback()),
      ),
    ];

void _noopSwitchCallback(bool value) {}

/// Regression tests for the "Null check operator used on a null value" crash.
///
/// The bug occurred when a component with an async `didChangeDependencies`
/// callback (calling `OudsAccessibilityPlugin.isHighContrastEnabled`) was
/// disposed before the Future completed, causing `setState` on an unmounted
/// State. The fix adds a `if (mounted)` guard before `setState`.
///
/// These tests verify that quickly removing each component from the tree
/// does NOT throw "Null check operator used on a null value".
void main() {
  testWidgets('disabled switch semantics follow the card enabled state', (
    tester,
  ) async {
    final handle = tester.ensureSemantics();
    await tester.pumpWidget(
      _testableWidget(
        const OudsCardScope(
          enabled: false,
          child: OudsSwitch(value: false, onChanged: _noopSwitchCallback),
        ),
      ),
    );

    final semantics = tester
        .getSemantics(find.byType(OudsSwitch))
        .getSemanticsData();
    expect(semantics.flagsCollection.isEnabled, Tristate.isFalse);
    handle.dispose();
  });

  testWidgets('disabled switch-item semantics follow the card enabled state', (
    tester,
  ) async {
    final handle = tester.ensureSemantics();
    await tester.pumpWidget(
      _testableWidget(
        const OudsCardScope(
          enabled: false,
          child: OudsSwitchButtonItem(
            title: 'Notifications',
            value: false,
            onChanged: _noopSwitchCallback,
          ),
        ),
      ),
    );

    final semantics = tester
        .getSemantics(find.byType(OudsSwitchButtonItem))
        .getSemanticsData();
    expect(semantics.flagsCollection.isEnabled, Tristate.isFalse);
    handle.dispose();
  });

  group('Deferred callbacks', () {
    for (final testCase in _deferredCallbackWidgets) {
      testWidgets(
        '${testCase.name} ignores its callback when the card is disabled before the next frame',
        (tester) async {
          var callbackCalled = false;
          final cardEnabled = ValueNotifier(true);
          addTearDown(cardEnabled.dispose);

          await tester.pumpWidget(
            _testableWidget(
              ValueListenableBuilder<bool>(
                valueListenable: cardEnabled,
                builder: (context, enabled, _) => OudsCardScope(
                  enabled: enabled,
                  child: testCase.build(() => callbackCalled = true),
                ),
              ),
            ),
          );

          await tester.tap(find.byType(testCase.type));
          cardEnabled.value = false;
          await tester.pump();

          expect(callbackCalled, isFalse);
        },
      );

      testWidgets(
        '${testCase.name} does not call its deferred callback after unmounting',
        (tester) async {
          var callbackCalled = false;
          await tester.pumpWidget(
            _testableWidget(testCase.build(() => callbackCalled = true)),
          );

          await tester.tap(find.byType(testCase.type));
          await tester.pumpWidget(_testableWidget(const SizedBox.shrink()));

          expect(callbackCalled, isFalse);
        },
      );
    }
  });

  group('Mounted guard - no setState after dispose', () {
    testWidgets('OudsRadioButton does not crash when disposed quickly', (
      tester,
    ) async {
      // Track if "Null check operator" error occurs (the crash we fixed).
      String? nullCheckError;
      final originalOnError = FlutterError.onError;
      FlutterError.onError = (details) {
        if (details.exceptionAsString().contains('Null check operator')) {
          nullCheckError = details.exceptionAsString();
        }
      };

      await tester.pumpWidget(
        _testableWidget(
          OudsRadioButton<int>(value: 1, groupValue: 1, onChanged: (_) {}),
        ),
      );

      await tester.pumpWidget(_testableWidget(const SizedBox.shrink()));
      await tester.pump(const Duration(seconds: 1));

      FlutterError.onError = originalOnError;
      expect(
        nullCheckError,
        isNull,
        reason: 'setState was called after dispose',
      );
    });

    testWidgets('OudsCheckbox does not crash when disposed quickly', (
      tester,
    ) async {
      String? nullCheckError;
      final originalOnError = FlutterError.onError;
      FlutterError.onError = (details) {
        if (details.exceptionAsString().contains('Null check operator')) {
          nullCheckError = details.exceptionAsString();
        }
      };

      await tester.pumpWidget(
        _testableWidget(OudsCheckbox(value: true, onChanged: (_) {})),
      );

      await tester.pumpWidget(_testableWidget(const SizedBox.shrink()));
      await tester.pump(const Duration(seconds: 1));

      FlutterError.onError = originalOnError;
      expect(
        nullCheckError,
        isNull,
        reason: 'setState was called after dispose',
      );
    });

    testWidgets('OudsSwitch does not crash when disposed quickly', (
      tester,
    ) async {
      String? nullCheckError;
      final originalOnError = FlutterError.onError;
      FlutterError.onError = (details) {
        if (details.exceptionAsString().contains('Null check operator')) {
          nullCheckError = details.exceptionAsString();
        }
      };

      await tester.pumpWidget(
        _testableWidget(OudsSwitch(value: true, onChanged: (_) {})),
      );

      await tester.pumpWidget(_testableWidget(const SizedBox.shrink()));
      await tester.pump(const Duration(seconds: 1));

      FlutterError.onError = originalOnError;
      expect(
        nullCheckError,
        isNull,
        reason: 'setState was called after dispose',
      );
    });

    testWidgets('OudsSuggestionChip does not crash when disposed quickly', (
      tester,
    ) async {
      String? nullCheckError;
      final originalOnError = FlutterError.onError;
      FlutterError.onError = (details) {
        if (details.exceptionAsString().contains('Null check operator')) {
          nullCheckError = details.exceptionAsString();
        }
      };

      await tester.pumpWidget(
        _testableWidget(OudsSuggestionChip(label: 'Test', onPressed: () {})),
      );

      await tester.pumpWidget(_testableWidget(const SizedBox.shrink()));
      await tester.pump(const Duration(seconds: 1));

      FlutterError.onError = originalOnError;
      expect(
        nullCheckError,
        isNull,
        reason: 'setState was called after dispose',
      );
    });

    testWidgets('OudsFilterChip does not crash when disposed quickly', (
      tester,
    ) async {
      String? nullCheckError;
      final originalOnError = FlutterError.onError;
      FlutterError.onError = (details) {
        if (details.exceptionAsString().contains('Null check operator')) {
          nullCheckError = details.exceptionAsString();
        }
      };

      await tester.pumpWidget(
        _testableWidget(OudsFilterChip(label: 'Test', onSelected: (_) {})),
      );

      await tester.pumpWidget(_testableWidget(const SizedBox.shrink()));
      await tester.pump(const Duration(seconds: 1));

      FlutterError.onError = originalOnError;
      expect(
        nullCheckError,
        isNull,
        reason: 'setState was called after dispose',
      );
    });
  });
}
