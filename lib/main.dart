import 'dart:async';

import 'package:flutter/material.dart';

import 'app.dart';
import 'ad_consent.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  runApp(const MyApp());
  WidgetsBinding.instance.addPostFrameCallback((_) {
    unawaited(AdConsent.initialize());
  });
}
