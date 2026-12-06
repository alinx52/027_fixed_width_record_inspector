import 'package:flutter/material.dart';

import 'ad_consent.dart';
import 'l10n/app_localizations.dart';

class AdPrivacyOptions extends StatefulWidget {
  const AdPrivacyOptions({super.key});
  @override
  State<AdPrivacyOptions> createState() => _AdPrivacyOptionsState();
}

class _AdPrivacyOptionsState extends State<AdPrivacyOptions> {
  bool _busy = false;
  @override
  Widget build(BuildContext context) {
    return ValueListenableBuilder<bool>(
      valueListenable: AdConsent.privacyRequired,
      builder: (context, required, _) {
        if (!required) return const SizedBox.shrink();
        final strings = AppLocalizations.of(context);
        return TextButton.icon(
          icon: const Icon(Icons.privacy_tip_outlined),
          label: Text(strings.adPrivacyOptions),
          onPressed: _busy
              ? null
              : () async {
                  setState(() => _busy = true);
                  final success = await AdConsent.showOptions();
                  if (!context.mounted) return;
                  setState(() => _busy = false);
                  if (!success) {
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(content: Text(strings.adPrivacyError)),
                    );
                  }
                },
        );
      },
    );
  }
}
