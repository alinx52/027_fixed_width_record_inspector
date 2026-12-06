import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'package:fixed_width_record_inspector/app.dart';
import 'package:fixed_width_record_inspector/home_page.dart';
import 'package:fixed_width_record_inspector/l10n/app_localizations.dart';

List<String> _helpBodies(AppLocalizations l10n) => [
  l10n.helpProblemSolvedContent,
  l10n.helpHowToUseContent,
  l10n.helpReadingResultsContent,
  l10n.helpExampleContent,
  l10n.helpLimitsContent,
  l10n.helpDataAndPrivacyContent,
];

String _visibleText(WidgetTester tester, Finder finder) {
  final widget = tester.widget(finder);
  final text = widget is SelectableText ? widget.data! : (widget as Text).data!;
  // Strip the LTR isolate used for raw values inside RTL sentences.
  return text.replaceAll('\u2066', '').replaceAll('\u2069', '');
}

void main() {
  setUp(() {
    SharedPreferences.setMockInitialValues({});
  });

  testWidgets('help example is exactly what the inspector shows', (
    tester,
  ) async {
    tester.view.physicalSize = const Size(1080, 2400);
    tester.view.devicePixelRatio = 3;
    addTearDown(tester.view.reset);

    for (final locale in AppLocalizations.supportedLocales) {
      SharedPreferences.setMockInitialValues({
        'app.locale': locale.toLanguageTag(),
      });
      await tester.pumpWidget(MyApp(key: UniqueKey()));
      await tester.pumpAndSettle();
      final l10n = lookupAppLocalizations(locale);
      final example = l10n.helpExampleContent;
      final reason = 'locale $locale';

      expect(example, contains('ABC12345WXYZ\nDEF67890QRST\nGHI1234XYZ'));
      expect(example, contains(l10n.recordTextLabel), reason: reason);
      expect(example, contains(l10n.fieldWidthsLabel), reason: reason);
      expect(example, contains('3,5,4'), reason: reason);

      await tester.enterText(
        find.byKey(const ValueKey('record-input')),
        'ABC12345WXYZ\nDEF67890QRST\nGHI1234XYZ',
      );
      await tester.enterText(
        find.byKey(const ValueKey('widths-input')),
        '3,5,4',
      );
      await tester.tap(find.byKey(const ValueKey('inspect-button')));
      await tester.pumpAndSettle();

      final shown = [
        _visibleText(tester, find.byKey(const ValueKey('result-status'))),
        _visibleText(tester, find.byKey(const ValueKey('mismatch-3'))),
        for (final index in [1, 2, 3])
          _visibleText(tester, find.byKey(ValueKey('field-$index'))),
        l10n.rows(3),
        l10n.expectedLength(12),
        l10n.matchingRows(2),
      ];
      expect(find.text(l10n.rows(3)), findsOneWidget, reason: reason);
      expect(find.text(l10n.expectedLength(12)), findsOneWidget);
      expect(find.text(l10n.matchingRows(2)), findsOneWidget);
      expect(shown.first, l10n.needsReview, reason: reason);
      for (final text in shown) {
        expect(example, contains(text), reason: reason);
      }
    }
  });

  test('help describes only real features and limits', () {
    final en = lookupAppLocalizations(const Locale('en'));
    final text = _helpBodies(en).join(' ').toLowerCase();
    for (final removed in [
      'interactive',
      'boundary shift',
      'anomal',
      'ebcdic',
      'offline',
      'copy',
    ]) {
      expect(text, isNot(contains(removed)), reason: removed);
    }

    for (final locale in AppLocalizations.supportedLocales) {
      final l10n = lookupAppLocalizations(locale);
      final reason = 'locale $locale';
      final howTo = l10n.helpHowToUseContent;
      for (final label in [
        l10n.recordTextLabel,
        l10n.fieldWidthsLabel,
        l10n.inspectRecords,
        l10n.clearInput,
      ]) {
        expect(
          howTo.toLowerCase(),
          contains(label.toLowerCase()),
          reason: '$reason: $label',
        );
      }
      final limits = l10n.helpLimitsContent;
      for (final limit in ['50', '1000', '10000', '100000']) {
        expect(limits, contains(limit), reason: '$reason: $limit');
      }
      if (locale.languageCode != 'en') {
        expect(
          _helpBodies(l10n),
          isNot(anyElement(isIn(_helpBodies(en)))),
          reason: '$reason must not reuse English help',
        );
      }
    }
  });

  test('raw record values are isolated as LTR only inside RTL text', () {
    expect(isolateLtr('-12 ', TextDirection.ltr), '-12 ');
    expect(isolateLtr('-12 ', TextDirection.rtl), '\u2066-12 \u2069');
  });

  testWidgets('Arabic keeps record inputs and field values LTR', (
    tester,
  ) async {
    SharedPreferences.setMockInitialValues({'app.locale': 'ar'});
    tester.view.physicalSize = const Size(1080, 2400);
    tester.view.devicePixelRatio = 3;
    addTearDown(tester.view.reset);
    await tester.pumpWidget(const MyApp());
    await tester.pumpAndSettle();
    expect(
      Directionality.of(tester.element(find.byType(Scaffold))),
      TextDirection.rtl,
    );
    for (final key in ['record-input', 'widths-input']) {
      final field = tester.widget<TextField>(find.byKey(ValueKey(key)));
      expect(field.textDirection, TextDirection.ltr, reason: key);
      expect(field.textAlign, TextAlign.right, reason: key);
    }

    await tester.enterText(
      find.byKey(const ValueKey('record-input')),
      '-1 2.5AB',
    );
    await tester.enterText(find.byKey(const ValueKey('widths-input')), '4,2');
    await tester.tap(find.byKey(const ValueKey('inspect-button')));
    await tester.pumpAndSettle();

    final l10n = lookupAppLocalizations(const Locale('ar'));
    final field = tester.widget<SelectableText>(
      find.byKey(const ValueKey('field-1')),
    );
    expect(field.data, l10n.fieldValue(1, '\u2066-1 2\u2069'));
    final overflow = tester.widget<SelectableText>(
      find.byKey(const ValueKey('overflow')),
    );
    expect(overflow.data, l10n.overflowValue('\u2066AB\u2069'));
  });
}
