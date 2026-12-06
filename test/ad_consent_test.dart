import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:google_mobile_ads/google_mobile_ads.dart';
// The plugin's own codec encodes the MobileAds#initialize reply.
// ignore: implementation_imports
import 'package:google_mobile_ads/src/ad_instance_manager.dart'
    show AdMessageCodec;

import 'package:fixed_width_record_inspector/ad_consent.dart';

class _NoConsent extends Fake implements ConsentInformation {
  int updates = 0;
  ConsentRequestParameters? lastParams;
  final bool failUpdate;

  _NoConsent({this.failUpdate = false});

  @override
  void requestConsentInfoUpdate(
    ConsentRequestParameters params,
    OnConsentInfoUpdateSuccessListener success,
    OnConsentInfoUpdateFailureListener failure,
  ) {
    updates++;
    lastParams = params;
    if (failUpdate) {
      failure(FormError(errorCode: 2, message: 'network unavailable'));
      return;
    }
    success();
  }

  @override
  Future<bool> canRequestAds() async => false;
  @override
  Future<PrivacyOptionsRequirementStatus>
  getPrivacyOptionsRequirementStatus() async =>
      PrivacyOptionsRequirementStatus.required;
}

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  test(
    'release/non-debug mode strictly ignores debug geography and consent reset',
    () {
      final releaseParams = AdConsent.buildRequestParameters(
        isDebugBuild: false,
        geographyRaw: 'eea',
        testDeviceIdsRaw: 'SYNTHETIC_DEVICE_1,SYNTHETIC_DEVICE_2',
      );
      expect(releaseParams.consentDebugSettings, isNull);
      expect(AdConsent.parseDebugGeography('eea', isDebugBuild: false), isNull);
      expect(
        AdConsent.shouldResetConsentForDebug(
          isDebugBuild: false,
          resetRequested: true,
        ),
        isFalse,
      );
    },
  );

  test(
    'debug mode parses eea/other geographies and rejects invalid values',
    () {
      final eeaParams = AdConsent.buildRequestParameters(
        isDebugBuild: true,
        geographyRaw: 'eea',
        testDeviceIdsRaw: 'TEST_HASH_A, TEST_HASH_B',
      );
      expect(
        eeaParams.consentDebugSettings?.debugGeography,
        DebugGeography.debugGeographyEea,
      );
      expect(eeaParams.consentDebugSettings?.testIdentifiers, [
        'TEST_HASH_A',
        'TEST_HASH_B',
      ]);

      final otherParams = AdConsent.buildRequestParameters(
        isDebugBuild: true,
        geographyRaw: 'other',
        testDeviceIdsRaw: '',
      );
      expect(
        otherParams.consentDebugSettings?.debugGeography,
        DebugGeography.debugGeographyOther,
      );
      expect(otherParams.consentDebugSettings?.testIdentifiers, isNull);

      expect(
        () => AdConsent.parseDebugGeography('invalid_geo', isDebugBuild: true),
        throwsArgumentError,
      );
    },
  );

  test('no consent or unavailable options never enables ad requests', () async {
    AdConsent.resetForTesting();
    final original = ConsentInformation.instance;
    final consent = _NoConsent();
    ConsentInformation.instance = consent;
    final calls = <String>[];
    var fail = false;
    const ump = MethodChannel('plugins.flutter.io/google_mobile_ads/ump');
    const ads = MethodChannel('plugins.flutter.io/google_mobile_ads');
    final messenger =
        TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger;
    messenger.setMockMethodCallHandler(ump, (call) async {
      calls.add(call.method);
      if (fail) throw PlatformException(code: '1', message: 'offline');
      return null;
    });
    messenger.setMockMethodCallHandler(ads, (call) async {
      throw TestFailure(
        'Mobile Ads must not initialize or request ads without consent',
      );
    });
    addTearDown(() {
      ConsentInformation.instance = original;
      messenger.setMockMethodCallHandler(ump, null);
      messenger.setMockMethodCallHandler(ads, null);
      AdConsent.resetForTesting();
    });
    await AdConsent.initialize();
    expect(consent.updates, 1);
    expect(
      calls,
      contains('UserMessagingPlatform#loadAndShowConsentFormIfRequired'),
    );
    expect(AdConsent.ready.value, isFalse);
    expect(AdConsent.privacyRequired.value, isTrue);
    expect(await AdConsent.showOptions(), isTrue);
    expect(AdConsent.ready.value, isFalse);
    fail = true;
    expect(await AdConsent.showOptions(), isFalse);
    expect(AdConsent.ready.value, isFalse);
    expect(AdConsent.privacyRequired.value, isTrue);
  }, skip: !const bool.fromEnvironment('ENABLE_TEST_ADS'));

  test('initial consent network error keeps ads disabled safely', () async {
    AdConsent.resetForTesting();
    final original = ConsentInformation.instance;
    final consent = _NoConsent(failUpdate: true);
    ConsentInformation.instance = consent;
    const ads = MethodChannel('plugins.flutter.io/google_mobile_ads');
    final messenger =
        TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger;
    messenger.setMockMethodCallHandler(ads, (call) async {
      throw TestFailure('Mobile Ads must not initialize on consent error');
    });
    addTearDown(() {
      ConsentInformation.instance = original;
      messenger.setMockMethodCallHandler(ads, null);
      AdConsent.resetForTesting();
    });
    await AdConsent.initialize();
    expect(consent.updates, 1);
    expect(AdConsent.ready.value, isFalse);
  }, skip: !const bool.fromEnvironment('ENABLE_TEST_ADS'));

  test(
    'a failed privacy options form restores ads when consent still allows them',
    () async {
      AdConsent.resetForTesting();
      final original = ConsentInformation.instance;
      ConsentInformation.instance = _GrantedConsentForOptions();
      const ump = MethodChannel('plugins.flutter.io/google_mobile_ads/ump');
      final adsChannel = MethodChannel(
        'plugins.flutter.io/google_mobile_ads',
        StandardMethodCodec(AdMessageCodec()),
      );
      final messenger =
          TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger;
      var formFails = false;
      messenger.setMockMethodCallHandler(ump, (call) async {
        if (formFails && call.method.contains('PrivacyOptions')) {
          throw PlatformException(code: '1', message: 'offline');
        }
        return null;
      });
      messenger.setMockMethodCallHandler(adsChannel, (call) async {
        if (call.method == 'MobileAds#initialize') {
          return InitializationStatus(<String, AdapterStatus>{});
        }
        return null;
      });
      addTearDown(() {
        ConsentInformation.instance = original;
        messenger.setMockMethodCallHandler(ump, null);
        messenger.setMockMethodCallHandler(adsChannel, null);
        AdConsent.resetForTesting();
      });

      await AdConsent.initialize();
      expect(AdConsent.ready.value, isTrue);

      // The form succeeds: ads stay allowed.
      expect(await AdConsent.showOptions(), isTrue);
      expect(AdConsent.ready.value, isTrue);

      // The form throws (e.g. offline): stored consent still allows ads,
      // so the banner is allowed again instead of staying off all session.
      formFails = true;
      expect(await AdConsent.showOptions(), isFalse);
      expect(AdConsent.ready.value, isTrue);
    },
    skip: !const bool.fromEnvironment('ENABLE_TEST_ADS'),
  );
}

class _GrantedConsentForOptions extends Fake implements ConsentInformation {
  @override
  void requestConsentInfoUpdate(
    ConsentRequestParameters params,
    OnConsentInfoUpdateSuccessListener success,
    OnConsentInfoUpdateFailureListener failure,
  ) => success();

  @override
  Future<bool> canRequestAds() async => true;

  @override
  Future<PrivacyOptionsRequirementStatus>
  getPrivacyOptionsRequirementStatus() async =>
      PrivacyOptionsRequirementStatus.required;
}
