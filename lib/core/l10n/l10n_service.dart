import 'package:seer_app_driver_side/l10n/arb/app_localizations.dart';
import 'package:seer_app_driver_side/utils/routes/app_routes.dart';

class L10n {
  /// Global getter for localization without context
  static AppLocalizations get tr {
    final context = AppRouter.navigatorKey.currentContext;
    if (context == null) {
      throw Exception(
        "Navigator context is null. Ensure navigatorKey is assigned in MaterialApp.",
      );
    }
    return AppLocalizations.of(context)!;
  }
}
