import 'dart:developer';

import 'package:firebase_core/firebase_core.dart';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';
import 'package:seer_app_driver_side/data/datasources/local/storage_utility.dart';
import 'package:seer_app_driver_side/data/notificationSection/notification_service.dart';
import 'package:seer_app_driver_side/features/profile/controller/change_language_controller.dart';
import 'package:seer_app_driver_side/l10n/arb/app_localizations.dart';
import 'package:seer_app_driver_side/utils/components/internet_check/internet_check_wrapper.dart';
import 'package:seer_app_driver_side/utils/constants/app_colors.dart';
import 'package:seer_app_driver_side/utils/routes/app_routes.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'package:seer_app_driver_side/utils/constants/app_sizer.dart';

final GlobalKey<NavigatorState> navigatorKey = GlobalKey<NavigatorState>();
void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await dotenv.load();

  // ✅ Initialize Firebase (NO silent failure)
  await Firebase.initializeApp();

  await GetStorage.init();
  Get.put(LanguageController());
  await AppLocalStorage.init('seer_app_driver_side');

  FirebaseMessaging.onBackgroundMessage(firebaseMessagingBackgroundHandler);

  // Initializing notifications
  final notificationService = NotificationService();
  await notificationService.initialize();
  await notificationService.requestPermission();
  notificationService.getToken();

  final String token = await FirebaseMessaging.instance.getAPNSToken() ?? '';
  log('🔥 Firebase token: $token');
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    AppSizer(context);
    final languageController = Get.put(LanguageController());
    SystemChrome.setEnabledSystemUIMode(
      SystemUiMode.manual,
      overlays: [SystemUiOverlay.top, SystemUiOverlay.bottom],
    );

    SystemChrome.setSystemUIOverlayStyle(
      const SystemUiOverlayStyle(
        statusBarColor: Colors.transparent,
        statusBarIconBrightness: Brightness.dark,
        statusBarBrightness: Brightness.light,
      ),
    );

    SystemChrome.setPreferredOrientations([
      DeviceOrientation.portraitUp,
      DeviceOrientation.portraitDown,
    ]);

    return Obx(
      () => MaterialApp.router(
        builder: (context, child) {
          return InternetCheckWrapper(child: child ?? const SizedBox.shrink());
        },
        title: "Seer-app-driver-side",
        debugShowCheckedModeBanner: false,
        routerConfig: AppRouter.router,
        locale: languageController.appLocale.value,
        localizationsDelegates: const [
          AppLocalizations.delegate,
          GlobalMaterialLocalizations.delegate,
          GlobalWidgetsLocalizations.delegate,
          GlobalCupertinoLocalizations.delegate,
        ],
        supportedLocales: const [Locale('en'), Locale('ar'), Locale('ur')],
        theme: ThemeData(
          scaffoldBackgroundColor: AppColor.primaryColor1,
          progressIndicatorTheme: ProgressIndicatorThemeData(
            color: AppColor.greenText,
          ),
          colorScheme: const ColorScheme.light(
            primary: AppColor.primaryColor1,
            onPrimary: Colors.white,
          ),
          textSelectionTheme: const TextSelectionThemeData(
            cursorColor: Colors.green,
            selectionColor: Color(0x5532CD32),
            selectionHandleColor: Colors.green,
          ),
        ),
      ),
    );
  }
}
