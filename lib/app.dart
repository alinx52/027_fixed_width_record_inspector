import 'package:flutter/material.dart';

import 'appearance_preferences.dart';
import 'design_system.dart';
import 'home_page.dart';
import 'l10n/app_localizations.dart';
import 'locale_preferences.dart';

class MyApp extends StatefulWidget {
  const MyApp({super.key});

  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> with WidgetsBindingObserver {
  late Locale _locale;

  /// True until the user picks a language or a saved choice is restored;
  /// until then the app follows the device language.
  bool _followDeviceLocale = true;
  String _designStyle = appDesignStyle;
  bool _userChoseStyle = false;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this);
    _locale = _deviceLocale(WidgetsBinding.instance.platformDispatcher.locales);
    _restoreDesignStyle();
    _restoreLocale();
  }

  Future<void> _restoreLocale() async {
    final savedLocale = await AppLocalePreferences.load();
    if (!mounted || savedLocale == null || !_isSupportedLocale(savedLocale)) {
      return;
    }
    setState(() {
      _locale = savedLocale;
      _followDeviceLocale = false;
    });
  }

  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);
    super.dispose();
  }

  /// Until the user picks a language, follow the device language when it is
  /// one of the translated locales; otherwise English.
  @override
  void didChangeLocales(List<Locale>? locales) {
    if (!_followDeviceLocale || locales == null) {
      return;
    }
    final locale = _deviceLocale(locales);
    if (locale != _locale) {
      setState(() => _locale = locale);
    }
  }

  Locale _deviceLocale(List<Locale> deviceLocales) {
    return AppLocalePreferences.resolveDeviceLocale(
          deviceLocales,
          AppLocalizations.supportedLocales,
        ) ??
        const Locale('en');
  }

  /// Restores the saved AppAppearanceMenu choice; a choice made while it
  /// loads wins.
  Future<void> _restoreDesignStyle() async {
    final savedStyle = await AppAppearancePreferences.load();
    if (!mounted || _userChoseStyle || savedStyle == null) {
      return;
    }
    setState(() => _designStyle = savedStyle);
  }

  bool _isSupportedLocale(Locale locale) {
    return AppLocalizations.supportedLocales.any(
      (supported) => supported.toLanguageTag() == locale.toLanguageTag(),
    );
  }

  void _changeLocale(Locale locale) {
    _followDeviceLocale = false;
    if (locale == _locale) {
      return;
    }
    setState(() => _locale = locale);
    AppLocalePreferences.save(locale);
  }

  void _changeDesignStyle(String style) {
    _userChoseStyle = true;
    setState(() => _designStyle = style);
    AppAppearancePreferences.save(style);
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      locale: _locale,
      onGenerateTitle: (context) => AppLocalizations.of(context).appTitle,
      localizationsDelegates: AppLocalizations.localizationsDelegates,
      supportedLocales: AppLocalizations.supportedLocales,
      theme: buildAppTheme(Brightness.light, styleOverride: _designStyle),
      darkTheme: buildAppTheme(Brightness.dark, styleOverride: _designStyle),
      themeMode: appThemeMode,
      home: HomePage(
        locale: _locale,
        onLocaleChanged: _changeLocale,
        designStyle: _designStyle,
        onDesignStyleChanged: _changeDesignStyle,
      ),
    );
  }
}
