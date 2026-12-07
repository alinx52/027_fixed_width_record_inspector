import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:fixed_width_record_inspector/app.dart';
import 'package:fixed_width_record_inspector/locale_preferences.dart';
import 'package:shared_preferences_platform_interface/in_memory_shared_preferences_async.dart';
import 'package:shared_preferences_platform_interface/shared_preferences_async_platform_interface.dart';

Locale _appLocale(WidgetTester tester) =>
    Localizations.localeOf(tester.element(find.byType(Scaffold).first));

Future<void> _pumpOnDevice(WidgetTester tester, List<Locale> locales) async {
  tester.platformDispatcher.localesTestValue = locales;
  addTearDown(tester.platformDispatcher.clearLocalesTestValue);
  await tester.pumpWidget(const MyApp());
  await tester.pumpAndSettle();
}

void main() {
  setUp(() {
    SharedPreferencesAsyncPlatform.instance =
        InMemorySharedPreferencesAsync.empty();
  });

  testWidgets('first run follows a supported device language', (tester) async {
    await _pumpOnDevice(tester, const [Locale('ko', 'KR')]);
    expect(_appLocale(tester).languageCode, 'ko');
  });

  testWidgets('a Taiwan Chinese device opens in Traditional Chinese', (
    tester,
  ) async {
    await _pumpOnDevice(tester, const [Locale('zh', 'TW')]);
    expect(_appLocale(tester).scriptCode, 'Hant');
  });

  testWidgets('unsupported device language falls back to English', (
    tester,
  ) async {
    await _pumpOnDevice(tester, const [Locale('sv', 'SE')]);
    expect(_appLocale(tester).languageCode, 'en');
  });

  test('device locale resolution picks the first supported language', () {
    expect(
      AppLocalePreferences.selectableTagFor(const Locale('pt', 'PT')),
      'pt-BR',
    );
    expect(AppLocalePreferences.selectableTagFor(const Locale('sv')), isNull);
  });
}
