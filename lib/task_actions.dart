import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:share_plus/share_plus.dart';

import 'app_haptics.dart';
import 'l10n/app_localizations.dart';

/// Compact copy and share buttons for a finished result. Place it in the
/// result's header row. [text] is the plain-text form of the result that the
/// user would paste elsewhere: include labels and units, not decoration.
class ResultActions extends StatelessWidget {
  const ResultActions({super.key, required this.text});

  final String text;

  @override
  Widget build(BuildContext context) {
    final strings = AppLocalizations.of(context);
    final enabled = text.trim().isNotEmpty;
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        IconButton(
          key: const ValueKey('copy-result'),
          icon: const Icon(Icons.content_copy_outlined),
          tooltip: strings.copyResultTooltip,
          onPressed: enabled ? () => _copy(context, strings) : null,
        ),
        IconButton(
          key: const ValueKey('share-result'),
          icon: const Icon(Icons.share_outlined),
          tooltip: strings.shareResultTooltip,
          onPressed: enabled ? () => unawaited(_share()) : null,
        ),
      ],
    );
  }

  Future<void> _copy(BuildContext context, AppLocalizations strings) async {
    final messenger = ScaffoldMessenger.maybeOf(context);
    try {
      await Clipboard.setData(ClipboardData(text: text));
    } catch (_) {
      return;
    }
    AppHaptics.success();
    messenger
      ?..hideCurrentSnackBar()
      ..showSnackBar(
        SnackBar(
          content: Text(strings.resultCopied),
          duration: const Duration(seconds: 2),
        ),
      );
  }

  Future<void> _share() async {
    AppHaptics.selection();
    try {
      await SharePlus.instance.share(ShareParams(text: text));
    } catch (_) {}
  }
}

/// A quiet action that fills the inputs with the HelpPage example so a new
/// user sees a real result in one tap. [onPressed] must set the example
/// inputs and show their result immediately.
class TryExampleButton extends StatelessWidget {
  const TryExampleButton({super.key, required this.onPressed});

  final VoidCallback onPressed;

  @override
  Widget build(BuildContext context) {
    return TextButton.icon(
      key: const ValueKey('try-example'),
      // Keep the 48 dp target even if an app theme lowers vertical density.
      style: TextButton.styleFrom(visualDensity: VisualDensity.standard),
      icon: const Icon(Icons.lightbulb_outline, size: 18),
      label: Text(AppLocalizations.of(context).tryExample),
      onPressed: () {
        AppHaptics.selection();
        onPressed();
      },
    );
  }
}
