import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:google_mobile_ads/google_mobile_ads.dart';

/// Ads stay disabled until UMP permits requests. App tools work independently.
class AdConsent {
  AdConsent._();

  static final ready = ValueNotifier<bool>(false);
  static final privacyRequired = ValueNotifier<bool>(false);
  static Future<void>? _initialization;
  static bool _sdkInitialized = false;
  static const _disabled =
      bool.fromEnvironment('STORE_CAPTURE') ||
      bool.fromEnvironment('DISABLE_ADS');
  static const _testAds = bool.fromEnvironment('ENABLE_TEST_ADS');
  static const _debugGeographyEnv = String.fromEnvironment(
    'UMP_DEBUG_GEOGRAPHY',
  );
  static const _umpTestDeviceIdsEnv = String.fromEnvironment(
    'UMP_TEST_DEVICE_IDS',
  );
  static const _umpResetConsentEnv = bool.fromEnvironment('UMP_RESET_CONSENT');
  static const _umpDebugLogEnv = bool.fromEnvironment('UMP_DEBUG_LOG');

  static void _log(String event) {
    if (kDebugMode && _umpDebugLogEnv) {
      debugPrint('[UMP_EVENT] $event');
    }
  }

  static List<String> _parseIds(String raw) => raw
      .split(',')
      .map((id) => id.trim())
      .where((id) => id.isNotEmpty)
      .toList();

  @visibleForTesting
  static DebugGeography? parseDebugGeography(
    String raw, {
    bool isDebugBuild = kDebugMode,
  }) {
    if (!isDebugBuild) return null;
    final normalized = raw.trim().toLowerCase();
    if (normalized.isEmpty) return null;
    return switch (normalized) {
      'eea' => DebugGeography.debugGeographyEea,
      'other' || 'non_eea' => DebugGeography.debugGeographyOther,
      'disabled' => DebugGeography.debugGeographyDisabled,
      _ => throw ArgumentError.value(
        raw,
        'UMP_DEBUG_GEOGRAPHY',
        'Supported debug values: eea, other, disabled',
      ),
    };
  }

  @visibleForTesting
  static bool shouldResetConsentForDebug({
    bool isDebugBuild = kDebugMode,
    bool resetRequested = _umpResetConsentEnv,
  }) => isDebugBuild && resetRequested;

  @visibleForTesting
  static ConsentRequestParameters buildRequestParameters({
    bool isDebugBuild = kDebugMode,
    String geographyRaw = _debugGeographyEnv,
    String testDeviceIdsRaw = _umpTestDeviceIdsEnv,
  }) {
    if (!isDebugBuild) {
      return ConsentRequestParameters();
    }
    final geography = parseDebugGeography(
      geographyRaw,
      isDebugBuild: isDebugBuild,
    );
    final testIds = _parseIds(testDeviceIdsRaw);
    if (geography == null && testIds.isEmpty) {
      return ConsentRequestParameters();
    }
    return ConsentRequestParameters(
      consentDebugSettings: ConsentDebugSettings(
        debugGeography: geography,
        testIdentifiers: testIds.isEmpty ? null : testIds,
      ),
    );
  }

  @visibleForTesting
  static void resetForTesting() {
    if (!kDebugMode) return;
    _initialization = null;
    _sdkInitialized = false;
    ready.value = false;
    privacyRequired.value = false;
  }

  static Future<void> initialize() => _initialization ??= _initialize();

  static Future<void> _initialize() async {
    if (_disabled || (!kReleaseMode && !_testAds)) {
      _log('initialize_skipped disabled=$_disabled testAds=$_testAds');
      return;
    }
    try {
      if (kDebugMode && shouldResetConsentForDebug()) {
        _log('consent_reset_start');
        await ConsentInformation.instance.reset();
        _log('consent_reset_done');
      }
      final params = kDebugMode
          ? buildRequestParameters()
          : ConsentRequestParameters();
      _log(
        'info_update_start '
        'geography=${params.consentDebugSettings?.debugGeography?.name ?? "none"} '
        'umpTestIdsCount=${params.consentDebugSettings?.testIdentifiers?.length ?? 0} '
        'ready=${ready.value} sdkInit=$_sdkInitialized',
      );
      final updated = Completer<void>();
      ConsentInformation.instance.requestConsentInfoUpdate(
        params,
        () => updated.complete(),
        (err) => updated.completeError(
          StateError('Consent update unavailable (${err.errorCode})'),
        ),
      );
      await updated.future.timeout(const Duration(seconds: 30));
      if (kDebugMode && _umpDebugLogEnv) {
        try {
          final preStatus = await ConsentInformation.instance
              .getConsentStatus();
          final formAvailable = await ConsentInformation.instance
              .isConsentFormAvailable();
          final preCanRequest = await ConsentInformation.instance
              .canRequestAds();
          _log(
            'info_update_done status=${preStatus.name} '
            'formAvailable=$formAvailable '
            'canRequestAdsPreForm=$preCanRequest '
            'sdkInit=$_sdkInitialized',
          );
        } catch (_) {
          _log('info_update_done');
        }
      }
      _log('form_load_show_start');
      final completed = Completer<void>();
      await ConsentForm.loadAndShowConsentFormIfRequired((error) {
        if (error == null) {
          completed.complete();
        } else {
          completed.completeError(
            StateError('Consent form unavailable (${error.errorCode})'),
          );
        }
      });
      await completed.future;
      _log('form_load_show_done');
      await _refresh();
    } catch (error) {
      // No fallback to requesting ads on consent/network/platform errors.
      _log('initialize_error type=${error.runtimeType}');
      ready.value = false;
      await _refreshPrivacyRequirement();
    }
  }

  static Future<void> _refreshPrivacyRequirement() async {
    try {
      privacyRequired.value =
          await ConsentInformation.instance
              .getPrivacyOptionsRequirementStatus() ==
          PrivacyOptionsRequirementStatus.required;
    } catch (_) {
      // Retain a previously required entry point when a later query fails.
    }
  }

  static Future<void> _refresh() async {
    await _refreshPrivacyRequirement();
    final canRequest = await ConsentInformation.instance.canRequestAds();
    if (kDebugMode && _umpDebugLogEnv) {
      try {
        final postStatus = await ConsentInformation.instance.getConsentStatus();
        _log(
          'refresh_state status=${postStatus.name} '
          'privacyOptionsRequired=${privacyRequired.value} '
          'canRequestAds=$canRequest',
        );
      } catch (_) {
        _log(
          'refresh_state privacyOptionsRequired=${privacyRequired.value} '
          'canRequestAds=$canRequest',
        );
      }
    }
    if (!canRequest) {
      ready.value = false;
      _log('ads_blocked canRequestAds=false');
      return;
    }
    if (!_sdkInitialized) {
      const configured = String.fromEnvironment('ADMOB_TEST_DEVICE_IDS');
      final ids = _parseIds(configured);
      _log('mobile_ads_init_start admobTestIdsCount=${ids.length}');
      if (ids.isNotEmpty) {
        await MobileAds.instance.updateRequestConfiguration(
          RequestConfiguration(testDeviceIds: ids),
        );
      }
      await MobileAds.instance.initialize();
      _sdkInitialized = true;
      _log('mobile_ads_init_done');
    }
    ready.value = true;
    _log('ads_ready value=true');
  }

  static Future<bool> showOptions() async {
    _log('privacy_options_open_start readyWas=${ready.value}');
    ready.value = false;
    var success = false;
    try {
      final completed = Completer<bool>();
      await ConsentForm.showPrivacyOptionsForm((error) {
        completed.complete(error == null);
      });
      success = await completed.future;
      _log('privacy_options_done success=$success');
    } catch (error) {
      _log('privacy_options_error type=${error.runtimeType}');
    }
    // Re-check stored consent on every outcome so a failed or unavailable form
    // never leaves ads off for the session while consent still allows them.
    try {
      await _refresh();
    } catch (error) {
      _log('privacy_options_refresh_error type=${error.runtimeType}');
    }
    return success;
  }
}
