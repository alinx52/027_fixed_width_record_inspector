import 'dart:convert';

import 'package:shared_preferences/shared_preferences.dart';

/// Keeps the user's last inputs on this device so the next launch resumes
/// where they left off. Values must be JSON-encodable (strings, numbers,
/// booleans, null, and lists or maps of them). Nothing leaves the device.
///
/// Save after each committed change (a selection, a calculation, a list
/// edit), restore once in initState, and clear when the user resets.
class AppSessionStore {
  AppSessionStore._();

  static const _sessionKey = 'app.session.v1';

  // Writes run one after another in call order, so a slow earlier save can
  // never land after (and overwrite) a later save or clear.
  // Only in-flight writes are kept; a settled chain is dropped so nothing
  // waits on a stale future.
  static Future<void>? _pendingWrites;

  static Future<void> _enqueue(Future<void> Function() write) {
    final previous = _pendingWrites;
    final next =
        (previous == null
                ? Future<void>.sync(write)
                : previous.then((_) => write()))
            .catchError((Object _) {});
    _pendingWrites = next;
    next.whenComplete(() {
      if (identical(_pendingWrites, next)) {
        _pendingWrites = null;
      }
    });
    return next;
  }

  static Future<Map<String, Object?>?> load() async {
    try {
      final pending = _pendingWrites;
      if (pending != null) {
        await pending;
      }
      final raw = await SharedPreferencesAsync().getString(_sessionKey);
      if (raw == null) {
        return null;
      }
      final decoded = jsonDecode(raw);
      return decoded is Map<String, Object?> ? decoded : null;
    } catch (_) {
      return null;
    }
  }

  static Future<void> save(Map<String, Object?> values) {
    final String encoded;
    try {
      encoded = jsonEncode(values);
    } catch (_) {
      return Future<void>.value();
    }
    return _enqueue(
      () => SharedPreferencesAsync().setString(_sessionKey, encoded),
    );
  }

  static Future<void> clear() {
    return _enqueue(() => SharedPreferencesAsync().remove(_sessionKey));
  }
}
