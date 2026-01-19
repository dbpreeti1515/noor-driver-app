import 'package:flutter/material.dart';
import 'package:seer_app_driver_side/l10n/arb/app_localizations.dart';

class L10n {
  static final GlobalKey<NavigatorState> navigatorKey =
      GlobalKey<NavigatorState>();

  static AppLocalizations get tr {
    final context = navigatorKey.currentContext;
    if (context == null) {
      throw Exception(
        'Navigator context is null. Make sure navigatorKey is attached to MaterialApp.',
      );
    }
    return AppLocalizations.of(context)!;
  }
}
