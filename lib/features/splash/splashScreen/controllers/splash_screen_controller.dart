import 'dart:async';
import 'package:flutter/cupertino.dart';
import 'package:get/get.dart';
import 'package:go_router/go_router.dart';
import 'package:seer_app_driver_side/data/datasources/local/user_prefrence.dart';
import 'package:seer_app_driver_side/utils/routes/route_constant.dart';

class SplashScreenController extends GetxController {
  final UserPreferences _userPreferences = UserPreferences();

  void startSplashTimer(BuildContext context) {
    Timer(const Duration(milliseconds: 3500), () async {
      final bool isFirstTime = await _userPreferences.getIsFirstTime();
      final String? userId = await _userPreferences.getDriverId();

      if (!context.mounted) {
        return;
      }
      if (isFirstTime) {
        await _userPreferences.setIsFirstTime(false);
        if (context.mounted) {
          context.pushReplacementNamed(RouteConstants.onboarding);
        }
      } else if (userId != null && userId.isNotEmpty) {
        context.pushReplacementNamed(RouteConstants.bottomBar);
      } else {
        context.pushReplacementNamed(RouteConstants.login);
      }
    });
  }
}
