import 'package:seer_app_driver_side/data/datasources/ApiManager/network_api_service.dart';
import 'package:seer_app_driver_side/utils/ApiConstants/api_constants.dart';
import 'package:seer_app_driver_side/utils/constants/enum.dart';
import '../datasources/ApiManager/api_response_model.dart';

class ChatRepository {
  final NetworkApiServices _apiServices = NetworkApiServices();

  Future<ApiResponse> getChatList() async {
    try {
      final response = await _apiServices.sendHttpRequest(
        endpoints: ApiConstants.endPoints.chatListEndpoint,
        method: HttpMethod.get,
        includeHeaders: true,
      );
      return ApiResponse.fromJson(response, (d) => d);
    } catch (e) {
      rethrow;
    }
  }

  Future<ApiResponse> getChatDetails(String chatId) async {
    try {
      final response = await _apiServices.sendHttpRequest(
        endpoints: "${ApiConstants.endPoints.chatDetailsEndpoint}$chatId",
        method: HttpMethod.get,
        includeHeaders: true,
      );
      return ApiResponse.fromJson(response, (d) => d);
    } catch (e) {
      rethrow;
    }
  }
}
