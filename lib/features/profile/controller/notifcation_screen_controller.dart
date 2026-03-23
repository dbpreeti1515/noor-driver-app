import 'dart:developer';

import 'package:get/get.dart';
import 'package:seer_app_driver_side/data/repositories/notification_repository.dart';

class NotificationScreenController extends GetxController {
  var allNotification = false.obs;
  var chatNotification = false.obs;
  final NotificationRepository _repository = NotificationRepository();

  @override
  void onInit() {
    super.onInit();
    fetchNotificationSettings();
  }

  Future<void> fetchNotificationSettings() async {
    try {
      log("🔔 NotificationController: Fetching settings...");
      final response = await _repository.getNotificationSettings();
      log("🔔 NotificationController: Fetch Response: $response");

      if (response['status'] == true || response['status'] == 'success') {
        // handle both boolean and string status if API is inconsistent
        if (response['data'] != null) {
          final data = response['data'];
          allNotification.value = data['allNotifications'] ?? false;
          chatNotification.value = data['chatNotifications'] ?? false;
          log(
            "🔔 NotificationController: Settings loaded - All: ${allNotification.value}, Chat: ${chatNotification.value}",
          );
        }
      }
    } catch (e) {
      log("🔔 NotificationController: Error fetching settings: $e");
    }
  }

  Future<void> updateSettings({
    required bool allNotif,
    required bool chatNotif,
  }) async {
    try {
      // Optimistic update
      allNotification.value = allNotif;
      chatNotification.value = chatNotif;

      log(
        "🔔 NotificationController: Updating settings to All: $allNotif, Chat: $chatNotif",
      );

      final response = await _repository.updateNotificationSettings(
        allNotifications: allNotif,
        chatNotifications: chatNotif,
      );

      log("🔔 NotificationController: Update response: $response");

      if (response['status'] != true && response['status'] != 'success') {
        // Revert if failed
        log(
          "🔔 NotificationController: Update failed (status not true). Reverting.",
        );
        fetchNotificationSettings();
      }
    } catch (e) {
      log("🔔 NotificationController: Error updating settings: $e");
      // Revert if failed
      fetchNotificationSettings();
    }
  }
}
