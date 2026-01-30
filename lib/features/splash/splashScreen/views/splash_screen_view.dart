import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';
import 'package:go_router/go_router.dart';
import 'package:lottie/lottie.dart';
import 'package:seer_app_driver_side/features/splash/splashScreen/controllers/splash_screen_controller.dart';
import 'package:seer_app_driver_side/utils/constants/app_colors.dart';
import 'package:seer_app_driver_side/utils/routes/app_routes.dart';

import '../../../../data/datasources/local/user_prefrence.dart';
import '../../../../utils/routes/route_constant.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenViewState();
}

class _SplashScreenViewState extends State<SplashScreen> {
  final UserPreferences _prefs = UserPreferences();
  @override
  void initState() {
    super.initState();
    final controller = Get.put(SplashScreenController());
    _navigate();
  }

  Future<void> _navigate() async {
    await Future.delayed(const Duration(seconds: 2)); // splash animation time

    final isFirstTime = await _prefs.getIsFirstTime();

    debugPrint("🎬 Splash → isFirstTime: $isFirstTime");

    if (isFirstTime) {
      context.go(AppRoutes.onboarding);
    } else {
      context.go(AppRoutes.login);
    }
  }

  @override
  Widget build(BuildContext context) {
    // final width = MediaQuery.sizeOf(context).width;
    //-----------this line for an appbar colour----------------
    SystemChrome.setSystemUIOverlayStyle(
      SystemUiOverlayStyle(
        statusBarColor: Colors.transparent,
        statusBarIconBrightness: Brightness.dark,
        statusBarBrightness: Brightness.light,
      ),
    );

    return Scaffold(
      backgroundColor: AppColor.primaryColor1,
      body: Center(child: Lottie.asset("assets/lotties/seer_animation.json")),
    );
  }
}
