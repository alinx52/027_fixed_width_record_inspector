import 'package:shared_preferences/shared_preferences.dart';

import 'design_system.dart';

/// Stores the AppAppearanceMenu choice on this device so it survives relaunch.
class AppAppearancePreferences {
  AppAppearancePreferences._();

  static const _styleKey = 'app.appearance';

  /// Returns the saved style, or null when nothing valid was saved. Only the
  /// runtime-selectable styles are accepted.
  static Future<String?> load() async {
    try {
      final style = await SharedPreferencesAsync().getString(_styleKey);
      return selectableAppearanceStyles.contains(style) ? style : null;
    } catch (_) {
      return null;
    }
  }

  static Future<void> save(String style) async {
    if (!selectableAppearanceStyles.contains(style)) {
      return;
    }
    try {
      await SharedPreferencesAsync().setString(_styleKey, style);
    } catch (_) {}
  }
}
