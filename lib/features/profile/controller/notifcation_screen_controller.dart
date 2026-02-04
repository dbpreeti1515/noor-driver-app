import 'package:get/get.dart';
import 'package:seer_app_driver_side/data/datasources/local/user_prefrence.dart';

class NotificationScreenController extends GetxController {
  var allNotification = false.obs;
  var chatNotification = false.obs;
  final UserPreferences _userPreferences = UserPreferences();

  @override
  void onInit() {
    super.onInit();
    _loadSettings();
  }

  Future<void> _loadSettings() async {
    allNotification.value = await _userPreferences.getAllNotification();
    chatNotification.value = await _userPreferences.getChatNotification();

    // Listen to changes
    ever(allNotification, (bool value) {
      _userPreferences.setAllNotification(value);
    });

    ever(chatNotification, (bool value) {
      _userPreferences.setChatNotification(value);
    });
  }
}
