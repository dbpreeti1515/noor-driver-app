import 'dart:developer';
import 'package:get/get.dart';
import 'package:permission_handler/permission_handler.dart';
import 'package:seer_app_driver_side/data/datasources/local/user_prefrence.dart';

class BottomBarController extends GetxController {
  RxInt selectedIndex = 0.obs;

  void changeIndex(int index) {
    selectedIndex.value = index;
  }

  @override
  void onInit() {
    selectedIndex.value = 0;
    requestLocationPermission();
    _logToken();
    super.onInit();
  }

  Future<void> _logToken() async {
    final userPrefs = UserPreferences();
    final token = await userPrefs.getAccessToken();
    log("🔑 Bearer Token on BottomBar Init --> Bearer $token");
  }

  Future<void> requestLocationPermission() async {
    final status = await Permission.location.request();
    if (status.isGranted) {
    } else if (status.isPermanentlyDenied) {
      await openAppSettings();
    }
  }
}
