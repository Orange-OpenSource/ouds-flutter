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

// Layout regression tests for OudsLink.next / OudsLink.external:
// long labels must wrap instead of overflowing, in LTR and RTL, with Latin
// and Arabic text.

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:ouds_core/components/link/ouds_link.dart';

import '../../helpers/testable_widget_helper.dart';

const _labels = [
  'Averyveryveryverylongwordwithoutspacesatall',
  'Un lien très long qui passe à la ligne suivante',
  'نص طويل جدا للرابط هنا',
  'رابط طويل',
  'ab cd',
];

void main() {
  for (final label in _labels) {
    for (final external in [false, true]) {
      for (final direction in TextDirection.values) {
        testWidgets(
          'no overflow: "$label" external=$external ${direction.name}',
          (tester) async {
            for (final width in [80.0, 120.0, 200.0]) {
              await tester.pumpWidget(
                testableWidget(
                  Directionality(
                    textDirection: direction,
                    child: Align(
                      alignment: AlignmentDirectional.topStart,
                      child: SizedBox(
                        width: width,
                        child: external
                            ? OudsLink.external(label: label, onPressed: () {})
                            : OudsLink.next(label: label, onPressed: () {}),
                      ),
                    ),
                  ),
                ),
              );
              expect(tester.takeException(), isNull);
              expect(
                tester.getSize(find.byType(OudsLink)).width,
                lessThanOrEqualTo(width),
              );
            }
          },
        );
      }
    }
  }
}
