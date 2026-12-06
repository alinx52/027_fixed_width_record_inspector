import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:fixed_width_record_inspector/app.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() {
  setUp(() {
    SharedPreferences.setMockInitialValues({});
  });

  Future<void> pumpAt(WidgetTester tester, double width) async {
    tester.view.physicalSize = Size(width * 3, 2400);
    tester.view.devicePixelRatio = 3;
    addTearDown(tester.view.reset);
    await tester.pumpWidget(const MyApp());
    await tester.pumpAndSettle();
  }

  Future<void> inspect(WidgetTester tester, String records) async {
    await tester.enterText(find.byKey(const ValueKey('record-input')), records);
    await tester.enterText(find.byKey(const ValueKey('widths-input')), '3,5,4');
    await tester.tap(find.byKey(const ValueKey('inspect-button')));
    await tester.pumpAndSettle();
  }

  // Layout overflow on common narrow phones fails the test automatically.
  for (final width in [320.0, 360.0]) {
    testWidgets('first screen fits a $width dp wide phone', (tester) async {
      await pumpAt(tester, width);
      expect(find.byType(MaterialApp), findsOneWidget);
    });

    for (final tag in ['en', 'de', 'fr', 'ru', 'ar', 'hi', 'vi', 'it']) {
      for (final records in [
        // store_screenshots phone-02 example inputs (all rows match).
        'ABC12345WXYZ\nDEF67890QRST',
        // A short row switches the status badge to "Needs review".
        'ABC12345WXYZ\nDEF67890QRST\nGHI1234XYZ',
      ]) {
        final rows = records.split('\n').length;
        testWidgets('$tag result with $rows rows fits a $width dp phone', (
          tester,
        ) async {
          SharedPreferences.setMockInitialValues({'app.locale': tag});
          await pumpAt(tester, width);
          await inspect(tester, records);

          final result = find.byKey(const ValueKey('inspection-result'));
          expect(result, findsOneWidget);
          await tester.ensureVisible(find.byKey(const ValueKey('field-3')));
          await tester.pumpAndSettle();
          expect(tester.takeException(), isNull);
          for (final key in [
            'inspect-button',
            'clear-button',
            'result-status',
          ]) {
            final rect = tester.getRect(find.byKey(ValueKey(key)));
            expect(rect.left, greaterThanOrEqualTo(0), reason: key);
            expect(rect.right, lessThanOrEqualTo(width), reason: key);
          }
        });
      }
    }
  }
}
