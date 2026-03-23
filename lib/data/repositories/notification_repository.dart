import 'package:seer_app_driver_side/data/datasources/ApiManager/network_api_service.dart';
import 'package:seer_app_driver_side/utils/ApiConstants/api_constants.dart';
import 'package:seer_app_driver_side/utils/constants/enum.dart';

class NotificationRepository {
  final NetworkApiServices _apiServices = NetworkApiServices();

  Future<MapSD> getNotificationSettings() async {
    try {
      final response = await _apiServices.sendHttpRequest(
        endpoints: ApiConstants.endPoints.notificationEndpoint,
        method: HttpMethod.get,
        includeHeaders: true,
      );
      return response;
    } catch (e) {
      rethrow;
    }
  }

  Future<MapSD> updateNotificationSettings({
    required bool allNotifications,
    required bool chatNotifications,
  }) async {
    try {
      final MapSD data = {
        "allNotifications": allNotifications,
        "chatNotifications": chatNotifications,
      };

      final response = await _apiServices.sendHttpRequest(
        endpoints: ApiConstants.endPoints.notificationEndpoint,
        method: HttpMethod.patch,
        body: data,
        includeHeaders: true,
      );
      return response;
    } catch (e) {
      rethrow;
    }
  }
}
