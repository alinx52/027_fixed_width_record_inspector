import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:google_mobile_ads/google_mobile_ads.dart';

import 'ad_consent.dart';

class AdBanner extends StatefulWidget {
  const AdBanner({super.key});
  @override
  State<AdBanner> createState() => _AdBannerState();
}

class _AdBannerState extends State<AdBanner> {
  static const _testId = 'ca-app-pub-3940256099942544/9214589741';
  static const _releaseId = String.fromEnvironment('ADMOB_BANNER_AD_UNIT_ID');
  static const _hidden =
      bool.fromEnvironment('STORE_CAPTURE') ||
      bool.fromEnvironment('DISABLE_ADS');
  static const _umpDebugLog = bool.fromEnvironment('UMP_DEBUG_LOG');
  BannerAd? _pending;
  bool _loaded = false;

  static void _log(String event) {
    if (kDebugMode && _umpDebugLog) {
      debugPrint('[UMP_EVENT] $event');
    }
  }

  @override
  void initState() {
    super.initState();
    AdConsent.ready.addListener(_consentChanged);
    _consentChanged();
  }

  void _consentChanged() {
    if (_hidden || !AdConsent.ready.value) {
      if (_pending != null) {
        _log('banner_disposed reason=consent_not_ready');
      }
      _pending?.dispose();
      _pending = null;
      if (_loaded && mounted) setState(() => _loaded = false);
      return;
    }
    if (_pending != null) return;
    const testAds = bool.fromEnvironment('ENABLE_TEST_ADS');
    final id = kReleaseMode ? _releaseId : (testAds ? _testId : '');
    if (id.isEmpty) return;
    final ad = BannerAd(
      adUnitId: id,
      size: AdSize.banner,
      request: const AdRequest(),
      listener: BannerAdListener(
        onAdLoaded: (ad) {
          if (!mounted || !identical(ad, _pending) || !AdConsent.ready.value) {
            ad.dispose();
            return;
          }
          _log('banner_loaded isTestAdUnit=${!kReleaseMode}');
          setState(() => _loaded = true);
        },
        onAdFailedToLoad: (ad, error) {
          _log('banner_load_failed code=${error.code}');
          ad.dispose();
          if (identical(ad, _pending)) {
            _pending = null;
            if (mounted) setState(() => _loaded = false);
          }
        },
      ),
    );
    _pending = ad;
    _log('banner_request_start isTestAdUnit=${!kReleaseMode}');
    ad.load();
  }

  @override
  void dispose() {
    AdConsent.ready.removeListener(_consentChanged);
    _pending?.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    // Debug builds without test ads never request a banner, so reserve no space.
    const testAds = bool.fromEnvironment('ENABLE_TEST_ADS');
    if (_hidden || (!kReleaseMode && !testAds)) return const SizedBox.shrink();
    return SafeArea(
      top: false,
      child: SizedBox(
        height: AdSize.banner.height.toDouble(),
        child: Center(
          child: _loaded && _pending != null
              ? SizedBox(
                  width: AdSize.banner.width.toDouble(),
                  height: AdSize.banner.height.toDouble(),
                  child: AdWidget(ad: _pending!),
                )
              : const SizedBox.shrink(),
        ),
      ),
    );
  }
}
