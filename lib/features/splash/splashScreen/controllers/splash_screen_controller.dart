import 'dart:async';

import 'package:flutter/cupertino.dart';
import 'package:get/get.dart';
import 'package:go_router/go_router.dart';
import 'package:seer_app_driver_side/data/datasources/local/user_prefrence.dart';
import 'package:seer_app_driver_side/utils/routes/route_constant.dart';

class SplashScreenController extends GetxController {
  void startSplashTimer(BuildContext context) {
    Timer(const Duration(milliseconds: 3500), () async {
      final token = await UserPreferences().getAccessToken();
      print("🔍 SPLASH SCREEN: Retrieved Token: '$token'");

      if (context.mounted) {
        if (token != null && token.isNotEmpty) {
          print("✅ Token found. Navigating to BottomBar.");
          context.goNamed(RouteConstants.bottomBar);
        } else {
          final isFirstTime = await UserPreferences().getIsFirstTime();
          if (isFirstTime) {
            print("🆕 First time user. Navigating to Onboarding.");
            await UserPreferences().setIsFirstTime(false);
            context.pushReplacementNamed(RouteConstants.onboarding);
          } else {
            print("🔙 Returning user (no token). Navigating to Login.");
            context.pushReplacementNamed(RouteConstants.login);
          }
        }
      }
    });
  }
}
