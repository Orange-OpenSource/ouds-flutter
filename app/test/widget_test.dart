// This is a basic Flutter widget test.
//
// To perform an interaction with a widget in your test, use the WidgetTester
// utility in the flutter_test package. For example, you can send tap and scroll
// gestures. You can also use WidgetTester to find child widgets in the widget
// tree, read text, and verify that the values of widget properties are correct.

import 'package:flutter/semantics.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:ouds_flutter_demo/main.dart';

void main() {
  testWidgets('OudsApplication', (WidgetTester tester) async {
    // Build our app and trigger a frame.
    await tester.pumpWidget(const OudsApplication());
  });

  testWidgets('merged product title keeps its heading semantics', (
    tester,
  ) async {
    final semantics = tester.ensureSemantics();

    await tester.pumpWidget(
      MaterialApp(
        home: Scaffold(
          body: Semantics(
            sortKey: const OrdinalSortKey(1),
            child: MergeSemantics(
              child: Column(
                children: [
                  Semantics(
                    header: true,
                    headingLevel: 1,
                    child: Text('Samsung'),
                  ),
                  Text('Galaxy S26 FE EE'),
                ],
              ),
            ),
          ),
        ),
      ),
    );

    final title = tester.getSemantics(find.bySemanticsLabel(RegExp('Samsung')));
    expect(title.flagsCollection.isHeader, isTrue);
    expect(title.getSemanticsData().headingLevel, 1);
    expect(title.label, contains('Galaxy S26 FE EE'));
    semantics.dispose();
  });
}
