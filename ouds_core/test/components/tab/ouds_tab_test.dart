// Software Name: OUDS Flutter
// SPDX-FileCopyrightText: Copyright (c) Orange SA
// SPDX-License-Identifier: MIT
//
// This software is distributed under the MIT license,
// the text of which is available at https://opensource.org/license/MIT/
// or see the "LICENSE" file for more details.

import 'package:material_ui/material_ui.dart';
import 'package:flutter/services.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:ouds_core/components/common/ouds_icon.dart';
import 'package:ouds_core/components/tabs/ouds_line_tabs.dart';
import 'package:ouds_core/components/tabs/ouds_tab.dart';
import 'package:ouds_core/components/skeleton/ouds_skeleton.dart';
import 'package:ouds_core/components/tabs/ouds_tab_asset.dart';
import 'package:ouds_theme_contract/ouds_theme.dart';
import 'package:ouds_theme_orange/orange_theme.dart';

Widget _host(Widget child) {
  final theme = OrangeTheme();
  return MaterialApp(
    theme: theme.themeData,
    home: OudsTheme(
      themeContract: theme,
      themeMode: ThemeMode.light,
      onColoredSurface: false,
      child: Scaffold(
        body: Center(child: SizedBox(width: 240, child: child)),
      ),
    ),
  );
}

Finder _focusBorder(double width) => find.byWidgetPredicate((widget) {
  if (widget is! DecoratedBox) {
    return false;
  }
  final decoration = widget.decoration;
  if (decoration is! BoxDecoration) {
    return false;
  }
  final border = decoration.border;
  return border is Border &&
      border.top.width == width &&
      border.left.width == width &&
      border.top.style == BorderStyle.solid;
});

Widget _buildCustomIcon(BuildContext context) => const Icon(Icons.favorite);

void main() {
  test('OudsTabIcon retains each visual configuration', () {
    const svgIcon = OudsTabIcon(
      OudsIcon('assets/icon.svg', semanticsLabel: 'Favorite'),
    );
    const imageIcon = OudsTabImage(
      asset: 'assets/image.png',
      semanticsLabel: 'Photo',
      rounded: true,
    );
    const widgetIcon = OudsTabWidget(
      _buildCustomIcon,
      semanticsLabel: 'Favorite widget',
    );

    expect(svgIcon.icon.assetsName, 'assets/icon.svg');
    expect(imageIcon.semanticsLabel, 'Photo');
    expect(imageIcon.rounded, isTrue);
    expect(widgetIcon.semanticsLabel, 'Favorite widget');
    expect(
      const OudsTab(
        label: 'Tab',
        icon: OudsTabWidget(
          _buildCustomIcon,
          semanticsLabel: 'Favorite widget',
        ),
      ).label,
      'Tab',
    );
  });

  testWidgets('OudsTab renders custom content with tinting and state', (
    tester,
  ) async {
    await tester.pumpWidget(
      _host(
        OudsTab(
          label: 'Favorite',
          icon: const OudsTabIcon(OudsIcon('assets/icon.svg', tinted: true)),
        ),
      ),
    );

    expect(find.byType(SvgPicture), findsOneWidget);
  });

  testWidgets('OudsTab renders rounded list-item images', (tester) async {
    await tester.pumpWidget(
      _host(
        OudsTab(
          label: 'Profile',
          icon: OudsTabImage.provider(
            provider: MemoryImage(Uint8List(0)),
            semanticsLabel: 'Profile photo',
            rounded: true,
          ),
        ),
      ),
    );

    expect(find.byType(ClipRRect), findsOneWidget);
    expect(find.byType(Image), findsOneWidget);
  });

  testWidgets('keyboard focus shows the external and inset focus borders', (
    tester,
  ) async {
    await tester.pumpWidget(
      _host(const OudsTab(label: 'Tab', selected: true, onTap: _noop)),
    );
    final context = tester.element(find.byType(OudsTab));
    final theme = OudsTheme.of(context);
    final borderTokens = theme.borderTokens;
    final lineTabsTokens = theme.componentsTokens(context).lineTabs;

    await tester.sendKeyEvent(LogicalKeyboardKey.tab);
    await tester.pump();

    expect(
      tester.widget<InkWell>(find.byType(InkWell)).focusNode!.hasFocus,
      isTrue,
    );
    expect(_focusBorder(borderTokens.widthFocus), findsOneWidget);
    expect(_focusBorder(borderTokens.widthFocusInset), findsOneWidget);
    expect(
      tester.getSize(_focusBorder(borderTokens.widthFocus)).width,
      greaterThan(tester.getSize(find.text('Tab')).width),
    );
    expect(
      tester.getSize(_focusBorder(borderTokens.widthFocus)).width,
      greaterThan(tester.getSize(find.byType(OudsTab)).width),
    );
    final focusRect = tester.getRect(_focusBorder(borderTokens.widthFocus));
    final indicator = find.byWidgetPredicate((widget) {
      if (widget is! DecoratedBox || widget.decoration is! BoxDecoration) {
        return false;
      }
      final border = (widget.decoration as BoxDecoration).border;
      return border is Border &&
          border.bottom.color == theme.colorScheme(context).actionFocus &&
          border.bottom.width == lineTabsTokens.sizeHeightCurrentIndicator;
    });
    final indicatorRect = tester.getRect(indicator);
    expect(indicatorRect.left, greaterThan(focusRect.left));
    expect(indicatorRect.right, lessThan(focusRect.right));
  });

  testWidgets('disabled tabs cannot receive keyboard focus', (tester) async {
    await tester.pumpWidget(
      _host(const OudsTab(label: 'Tab', enabled: false, onTap: _noop)),
    );
    final context = tester.element(find.byType(OudsTab));
    final borderTokens = OudsTheme.of(context).borderTokens;

    await tester.sendKeyEvent(LogicalKeyboardKey.tab);
    await tester.pump();

    expect(_focusBorder(borderTokens.widthFocus), findsNothing);
    expect(_focusBorder(borderTokens.widthFocusInset), findsNothing);
  });

  testWidgets('line tabs skeleton preserves size and blocks tabs interaction', (
    tester,
  ) async {
    var tapCount = 0;
    OudsLineTabs lineTabs({required bool skeleton}) => OudsLineTabs(
      skeleton: skeleton,
      divider: false,
      gridMargin: false,
      tabs: [OudsTab(label: 'Tab', onTap: () => tapCount++)],
    );

    await tester.pumpWidget(_host(lineTabs(skeleton: false)));
    final initialSize = tester.getSize(find.byType(OudsLineTabs));

    await tester.pumpWidget(_host(lineTabs(skeleton: true)));

    expect(find.byType(OudsSkeleton), findsOneWidget);
    expect(tester.getSize(find.byType(OudsLineTabs)), initialSize);

    await tester.tap(find.byType(OudsLineTabs));
    await tester.pump();
    expect(tapCount, 0);
  });

  testWidgets(
    'line tabs switch to start-aligned scrolling when labels do not fit',
    (tester) async {
      await tester.pumpWidget(
        _host(
          MediaQuery(
            data: const MediaQueryData(textScaler: TextScaler.linear(2)),
            child: OudsLineTabs(
              gridMargin: false,
              divider: false,
              tabs: const [
                OudsTab(label: 'First long tabs label'),
                OudsTab(label: 'Second long tabs label'),
                OudsTab(label: 'Third long tabs label'),
              ],
            ),
          ),
        ),
      );

      expect(find.byType(SingleChildScrollView), findsOneWidget);
      for (final label in [
        'First long tabs label',
        'Second long tabs label',
        'Third long tabs label',
      ]) {
        final richText = tester.widget<RichText>(
          find.byWidgetPredicate(
            (widget) =>
                widget is RichText && widget.text.toPlainText() == label,
          ),
        );
        expect(richText.maxLines, 1);
        expect(richText.softWrap, isFalse);
      }
    },
  );

  testWidgets('line tabs remain justified when scaled labels fit', (
    tester,
  ) async {
    await tester.pumpWidget(
      _host(
        OudsLineTabs(
          gridMargin: false,
          divider: false,
          tabs: const [
            OudsTab(label: 'Home'),
            OudsTab(label: 'News'),
          ],
        ),
      ),
    );

    expect(find.byType(SingleChildScrollView), findsNothing);
    expect(find.byType(Expanded), findsNWidgets(2));
  });
}

void _noop() {}
