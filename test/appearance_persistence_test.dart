import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:fixed_width_record_inspector/app.dart';
import 'package:fixed_width_record_inspector/design_system.dart';
import 'package:shared_preferences_platform_interface/in_memory_shared_preferences_async.dart';
import 'package:shared_preferences_platform_interface/shared_preferences_async_platform_interface.dart';

String _appearance(WidgetTester tester) => tester
    .widget<AppAppearanceMenu>(
      find.byType(AppAppearanceMenu, skipOffstage: false),
    )
    .selectedStyle;

void main() {
  setUp(() {
    SharedPreferencesAsyncPlatform.instance =
        InMemorySharedPreferencesAsync.empty();
  });

  testWidgets('appearance choice applies instantly and survives relaunch', (
    tester,
  ) async {
    tester.view.physicalSize = const Size(1080, 2400);
    tester.view.devicePixelRatio = 3;
    addTearDown(tester.view.reset);
    await tester.pumpWidget(const MyApp());
    await tester.pumpAndSettle();
    expect(_appearance(tester), appDesignStyle);
    final chosen = appDesignStyle == 'flat' ? 'soft' : 'flat';

    final menu = find.byKey(const ValueKey('appearance-menu'));
    await tester.ensureVisible(menu);
    await tester.tap(menu);
    await tester.pumpAndSettle();
    await tester.tap(find.byKey(ValueKey('appearance-$chosen')).last);
    await tester.pumpAndSettle();
    expect(_appearance(tester), chosen);

    await tester.pumpWidget(const SizedBox.shrink());
    await tester.pumpWidget(const MyApp());
    await tester.pumpAndSettle();
    expect(_appearance(tester), chosen);
  });
}
