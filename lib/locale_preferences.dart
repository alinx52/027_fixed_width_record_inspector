import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

class AppLocalePreferences {
  AppLocalePreferences._();

  static const _localeKey = 'app.locale';

  /// The selectable locales, in language-menu order. A device locale resolves
  /// to one of these; English is the fallback when none of them matches.
  static const selectableLocaleTags = <String>[
    'en',
    'ko',
    'ja',
    'zh-Hans',
    'zh-Hant',
    'es',
    'fr',
    'de',
    'pt-BR',
    'it',
    'nl',
    'ru',
    'ar',
    'hi',
    'id',
    'vi',
  ];

  static const _traditionalChineseRegions = {'TW', 'HK', 'MO'};

  static Locale? parseLocaleTag(String? tag) {
    if (tag == null || tag.isEmpty) {
      return null;
    }

    final parts = tag.split('-');
    if (parts.isEmpty || parts.first.isEmpty) {
      return null;
    }
    final languageCode = parts.first;
    String? scriptCode;
    String? countryCode;
    for (final part in parts.skip(1)) {
      if (part.length == 4 && scriptCode == null) {
        scriptCode = part;
      } else if ((part.length == 2 || part.length == 3) &&
          countryCode == null) {
        countryCode = part;
      }
    }
    return Locale.fromSubtags(
      languageCode: languageCode,
      scriptCode: scriptCode,
      countryCode: countryCode,
    );
  }

  /// Maps one device locale to the selectable locale tag that serves it, or
  /// null when the app offers no translation for its language.
  static String? selectableTagFor(Locale deviceLocale) {
    final language = switch (deviceLocale.languageCode) {
      'in' => 'id',
      final code => code,
    };
    final tag = switch (language) {
      'zh' =>
        deviceLocale.scriptCode == 'Hant' ||
                (deviceLocale.scriptCode == null &&
                    _traditionalChineseRegions.contains(
                      deviceLocale.countryCode,
                    ))
            ? 'zh-Hant'
            : 'zh-Hans',
      'pt' => 'pt-BR',
      _ => language,
    };
    return selectableLocaleTags.contains(tag) ? tag : null;
  }

  /// Picks the first-run locale from the device's preferred locales, in the
  /// device's order. Returns null when no preferred locale is translated, in
  /// which case the app uses English.
  static Locale? resolveDeviceLocale(
    Iterable<Locale> deviceLocales,
    Iterable<Locale> supportedLocales,
  ) {
    final supportedTags = {
      for (final locale in supportedLocales) locale.toLanguageTag(),
    };
    for (final deviceLocale in deviceLocales) {
      final tag = selectableTagFor(deviceLocale);
      if (tag != null && supportedTags.contains(tag)) {
        return parseLocaleTag(tag);
      }
    }
    return null;
  }

  static Future<Locale?> load() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      return parseLocaleTag(prefs.getString(_localeKey));
    } catch (_) {
      return null;
    }
  }

  static Future<void> save(Locale locale) async {
    try {
      final prefs = await SharedPreferences.getInstance();
      await prefs.setString(_localeKey, locale.toLanguageTag());
    } catch (_) {}
  }
}
