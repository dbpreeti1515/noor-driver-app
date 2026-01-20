import 'package:get/get.dart';
import 'package:permission_handler/permission_handler.dart';

class BottomBarController extends GetxController {
  RxInt selectedIndex = 0.obs;

  void changeIndex(int index) {
    selectedIndex.value = index;
  }

  @override
  void onInit() {
    selectedIndex.value = 0;
    requestLocationPermission();
    super.onInit();
  }

  Future<void> requestLocationPermission() async {
    final status = await Permission.location.request();
    if (status.isGranted) {
    } else if (status.isPermanentlyDenied) {
      await openAppSettings();
    }
  }
}
