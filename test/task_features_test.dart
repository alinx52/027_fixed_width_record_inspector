import 'dart:convert';

import 'package:fixed_width_record_inspector/app.dart';
import 'package:fixed_width_record_inspector/home_page.dart';
import 'package:fixed_width_record_inspector/l10n/app_localizations.dart';
import 'package:fixed_width_record_inspector/session_store.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:shared_preferences_platform_interface/in_memory_shared_preferences_async.dart';
import 'package:shared_preferences_platform_interface/shared_preferences_async_platform_interface.dart';

const _exampleSummary =
    'Inspection result\n'
    'Needs review\n'
    'Rows: 3\n'
    'Expected length: 12\n'
    'Matching rows: 2\n'
    'Row 3 · length 10 · Short by 2';

void main() {
  late List<MethodCall> platformCalls;

  setUp(() {
    SharedPreferences.setMockInitialValues(<String, Object>{});
    SharedPreferencesAsyncPlatform.instance =
        InMemorySharedPreferencesAsync.empty();
    platformCalls = [];
    TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger
        .setMockMethodCallHandler(SystemChannels.platform, (call) async {
          platformCalls.add(call);
          return null;
        });
  });

  tearDown(() {
    TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger
        .setMockMethodCallHandler(SystemChannels.platform, null);
  });

  List<String?> haptics() => [
    for (final call in platformCalls)
      if (call.method == 'HapticFeedback.vibrate') call.arguments as String?,
  ];

  String fieldText(WidgetTester tester, String key) =>
      tester.widget<TextField>(find.byKey(ValueKey(key))).controller!.text;

  Future<void> pumpApp(WidgetTester tester) async {
    await tester.pumpWidget(const MyApp());
    await tester.pumpAndSettle();
  }

  Future<void> relaunch(WidgetTester tester) async {
    await tester.pumpWidget(const SizedBox.shrink());
    await tester.pumpWidget(MyApp(key: UniqueKey()));
    await tester.pumpAndSettle();
  }

  testWidgets('try example fills the HelpPage example and shows its result', (
    tester,
  ) async {
    await pumpApp(tester);
    final l10n = lookupAppLocalizations(const Locale('en'));
    expect(l10n.helpExampleContent, contains(exampleRecordText));
    expect(l10n.helpExampleContent, contains(exampleFieldWidths));

    await tester.tap(find.byKey(const ValueKey('try-example')));
    await tester.pumpAndSettle();

    expect(fieldText(tester, 'record-input'), exampleRecordText);
    expect(fieldText(tester, 'widths-input'), exampleFieldWidths);
    expect(find.text('Needs review'), findsOneWidget);
    expect(find.text('Rows: 3'), findsOneWidget);
    expect(find.text('Row 3 · length 10 · Short by 2'), findsOneWidget);
    expect(find.text('Field 2: 12345'), findsOneWidget);
    expect(find.byKey(const ValueKey('try-example')), findsNothing);
  });

  testWidgets('try example hides once the user types their own values', (
    tester,
  ) async {
    await pumpApp(tester);
    expect(find.byKey(const ValueKey('try-example')), findsOneWidget);

    await tester.enterText(find.byKey(const ValueKey('widths-input')), '4');
    await tester.pump();
    expect(find.byKey(const ValueKey('try-example')), findsNothing);

    await tester.tap(find.byKey(const ValueKey('clear-button')));
    await tester.pump();
    expect(find.byKey(const ValueKey('try-example')), findsOneWidget);
  });

  testWidgets('first 360x640 viewport keeps purpose and inputs above footer', (
    tester,
  ) async {
    tester.view.physicalSize = const Size(1080, 1920);
    tester.view.devicePixelRatio = 3;
    addTearDown(tester.view.reset);
    await pumpApp(tester);

    final footerTop = tester
        .getTopLeft(find.byKey(const ValueKey('privacy-policy')))
        .dy;
    final l10n = lookupAppLocalizations(const Locale('en'));
    for (final finder in [
      find.text(l10n.appDescription),
      find.byKey(const ValueKey('record-input')),
      find.byKey(const ValueKey('inspect-button')),
    ]) {
      expect(tester.getBottomLeft(finder).dy, lessThan(footerTop));
    }
  });

  testWidgets('copy puts the localized result summary on the clipboard', (
    tester,
  ) async {
    await pumpApp(tester);
    await tester.tap(find.byKey(const ValueKey('try-example')));
    await tester.pumpAndSettle();

    expect(find.byKey(const ValueKey('share-result')), findsOneWidget);
    await tester.tap(find.byKey(const ValueKey('copy-result')));
    await tester.pump();

    final copy = platformCalls.singleWhere(
      (call) => call.method == 'Clipboard.setData',
    );
    expect((copy.arguments as Map)['text'], _exampleSummary);
    expect(find.text('Result copied'), findsOneWidget);
  });

  testWidgets('share sends only counts, never record text or overflow', (
    tester,
  ) async {
    const shareChannel = MethodChannel('dev.fluttercommunity.plus/share');
    final shared = <MethodCall>[];
    TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger
        .setMockMethodCallHandler(shareChannel, (call) async {
          shared.add(call);
          return 'dev.fluttercommunity.plus/share/unavailable';
        });
    addTearDown(
      () => TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger
          .setMockMethodCallHandler(shareChannel, null),
    );

    await pumpApp(tester);
    await tester.enterText(
      find.byKey(const ValueKey('record-input')),
      'SECRETNAMEPRIVATETAIL\nXY',
    );
    await tester.enterText(find.byKey(const ValueKey('widths-input')), '6,4');
    await tester.tap(find.byKey(const ValueKey('inspect-button')));
    await tester.pumpAndSettle();
    expect(find.text('Field 1: SECRET'), findsOneWidget);
    expect(find.byKey(const ValueKey('overflow')), findsOneWidget);

    await tester.tap(find.byKey(const ValueKey('share-result')));
    await tester.pumpAndSettle();

    final call = shared.singleWhere((call) => call.method == 'share');
    final text = (call.arguments as Map)['text'] as String;
    expect(
      text,
      'Inspection result\n'
      'Needs review\n'
      'Rows: 2\n'
      'Expected length: 10\n'
      'Matching rows: 0\n'
      'Row 1 · length 21 · Long by 11\n'
      'Row 2 · length 2 · Short by 8',
    );
    for (final secret in ['SECRET', 'NAME', 'PRIVATE', 'TAIL', 'XY']) {
      expect(text, isNot(contains(secret)));
    }

    platformCalls.clear();
    await tester.tap(find.byKey(const ValueKey('copy-result')));
    await tester.pump();
    final copied =
        (platformCalls
                    .singleWhere((call) => call.method == 'Clipboard.setData')
                    .arguments
                as Map)['text']
            as String;
    expect(copied, text);
  });

  testWidgets('copy summary is translated', (tester) async {
    SharedPreferences.setMockInitialValues(<String, Object>{
      'app.locale': 'ko',
    });
    await pumpApp(tester);
    await tester.tap(find.byKey(const ValueKey('try-example')));
    await tester.pumpAndSettle();
    await tester.tap(find.byKey(const ValueKey('copy-result')));
    await tester.pump();

    final l10n = lookupAppLocalizations(const Locale('ko'));
    final text =
        (platformCalls
                    .singleWhere((call) => call.method == 'Clipboard.setData')
                    .arguments
                as Map)['text']
            as String;
    expect(text, contains(l10n.needsReview));
    expect(text, contains(l10n.rows(3)));
    expect(text, isNot(contains('ABC')));
    expect(text, isNot(contains('Needs review')));
    expect(find.text(l10n.resultCopied), findsOneWidget);
  });

  testWidgets('latest inputs and result are restored after relaunch', (
    tester,
  ) async {
    await pumpApp(tester);
    await tester.enterText(
      find.byKey(const ValueKey('record-input')),
      'AB\nABCD',
    );
    await tester.enterText(find.byKey(const ValueKey('widths-input')), '2');
    await tester.tap(find.byKey(const ValueKey('inspect-button')));
    await tester.pumpAndSettle();
    expect(find.text('Needs review'), findsOneWidget);

    await relaunch(tester);

    expect(fieldText(tester, 'record-input'), 'AB\nABCD');
    expect(fieldText(tester, 'widths-input'), '2');
    expect(find.text('Rows: 2'), findsOneWidget);
    expect(find.text('Row 2 · length 4 · Long by 2'), findsOneWidget);
    expect(find.byKey(const ValueKey('try-example')), findsNothing);
  });

  testWidgets('a result is restored with the inputs edited after it', (
    tester,
  ) async {
    await pumpApp(tester);
    await tester.enterText(find.byKey(const ValueKey('record-input')), 'AB');
    await tester.enterText(find.byKey(const ValueKey('widths-input')), '2');
    await tester.tap(find.byKey(const ValueKey('inspect-button')));
    await tester.pumpAndSettle();
    await tester.enterText(find.byKey(const ValueKey('widths-input')), '2,x');
    await tester.pump(const Duration(seconds: 1));

    await relaunch(tester);

    expect(fieldText(tester, 'widths-input'), '2,x');
    expect(find.text('All rows match'), findsOneWidget);
    expect(find.text('Field 1: AB'), findsOneWidget);
  });

  testWidgets('manually deleted inputs stay deleted after relaunch', (
    tester,
  ) async {
    await pumpApp(tester);
    await tester.enterText(find.byKey(const ValueKey('record-input')), 'AB');
    await tester.enterText(find.byKey(const ValueKey('widths-input')), '2');
    await tester.pump(const Duration(seconds: 1));
    expect(await AppSessionStore.load(), isNotNull);

    await tester.enterText(find.byKey(const ValueKey('record-input')), '');
    await tester.enterText(find.byKey(const ValueKey('widths-input')), '');
    await tester.pump(const Duration(seconds: 1));

    await relaunch(tester);
    expect(fieldText(tester, 'record-input'), isEmpty);
    expect(fieldText(tester, 'widths-input'), isEmpty);
    expect(find.byKey(const ValueKey('inspection-result')), findsNothing);
    expect(find.byKey(const ValueKey('try-example')), findsOneWidget);
  });

  testWidgets('edits made just before the app closes survive a relaunch', (
    tester,
  ) async {
    await pumpApp(tester);
    await tester.enterText(find.byKey(const ValueKey('record-input')), 'AB');
    await tester.enterText(find.byKey(const ValueKey('widths-input')), '2');
    // Close well within the 500 ms debounce.
    await tester.pump(const Duration(milliseconds: 100));

    await relaunch(tester);

    expect(fieldText(tester, 'record-input'), 'AB');
    expect(fieldText(tester, 'widths-input'), '2');
  });

  for (final state in [
    AppLifecycleState.inactive,
    AppLifecycleState.hidden,
    AppLifecycleState.paused,
  ]) {
    testWidgets('pending edits are saved when the app becomes ${state.name}', (
      tester,
    ) async {
      addTearDown(
        () => tester.binding.handleAppLifecycleStateChanged(
          AppLifecycleState.resumed,
        ),
      );
      await pumpApp(tester);
      await tester.enterText(find.byKey(const ValueKey('record-input')), 'AB');
      await tester.enterText(find.byKey(const ValueKey('widths-input')), '2');
      await tester.pump(const Duration(milliseconds: 100));
      expect(await AppSessionStore.load(), isNull);

      tester.binding.handleAppLifecycleStateChanged(state);
      await tester.pump();

      final saved = await AppSessionStore.load();
      expect(saved?['record'], 'AB');
      expect(saved?['widths'], '2');
    });
  }

  test('session writes land in call order even when one is slow', () async {
    final prefs = _SlowFirstWritePrefs();
    SharedPreferencesAsyncPlatform.instance = prefs;

    final first = AppSessionStore.save({'record': 'old'});
    final second = AppSessionStore.save({'record': 'new'});
    final cleared = AppSessionStore.clear();
    final third = AppSessionStore.save({'record': 'latest'});
    await Future.wait([first, second, cleared, third]);

    expect(prefs.writes, ['old', 'new', 'latest']);
    expect((await AppSessionStore.load())?['record'], 'latest');
  });

  testWidgets('clear input removes the saved session', (tester) async {
    await pumpApp(tester);
    await tester.tap(find.byKey(const ValueKey('try-example')));
    await tester.pumpAndSettle();
    expect(await AppSessionStore.load(), isNotNull);

    await tester.tap(find.byKey(const ValueKey('clear-button')));
    await tester.pumpAndSettle();
    expect(await AppSessionStore.load(), isNull);

    await relaunch(tester);
    expect(fieldText(tester, 'record-input'), isEmpty);
    expect(find.byKey(const ValueKey('inspection-result')), findsNothing);
    expect(find.byKey(const ValueKey('try-example')), findsOneWidget);
  });

  testWidgets('haptics mark example choice, result, and blocked input', (
    tester,
  ) async {
    await pumpApp(tester);
    await tester.tap(find.byKey(const ValueKey('try-example')));
    await tester.pumpAndSettle();
    expect(haptics(), [
      'HapticFeedbackType.selectionClick',
      'HapticFeedbackType.mediumImpact',
    ]);

    platformCalls.clear();
    await tester.enterText(find.byKey(const ValueKey('widths-input')), '0');
    await tester.tap(find.byKey(const ValueKey('inspect-button')));
    await tester.pumpAndSettle();
    expect(haptics(), ['HapticFeedbackType.heavyImpact']);
  });
}

/// Delays the first write so an unordered store would let it land last.
base class _SlowFirstWritePrefs extends InMemorySharedPreferencesAsync {
  _SlowFirstWritePrefs() : super.empty();

  final writes = <Object?>[];
  var _calls = 0;

  @override
  Future<bool> setString(
    String key,
    String value,
    SharedPreferencesOptions options,
  ) async {
    if (_calls++ == 0) {
      await Future<void>.delayed(const Duration(milliseconds: 50));
    }
    writes.add((jsonDecode(value) as Map<String, Object?>)['record']);
    return super.setString(key, value, options);
  }
}
