import 'package:seer_app_driver_side/data/datasources/ApiManager/api_response_model.dart';
import 'package:seer_app_driver_side/data/datasources/ApiManager/network_api_service.dart';
import 'package:seer_app_driver_side/utils/ApiConstants/api_constants.dart';
import 'package:seer_app_driver_side/utils/constants/enum.dart';

class ChatRepo {
  final NetworkApiServices _apiService = NetworkApiServices();

  ///--------------------3 in in--------------------

  Future<ApiResponse> getAllMesseges({required String tripId}) async {
    final response = await _apiService.sendHttpRequest(
      endpoints: "${ApiConstants.endPoints.getAllMesseges}/$tripId",
      method: HttpMethod.get,
      includeHeaders: true,
    );
    return ApiResponse.fromJson(response, (d) => d);
  }

  Future<ApiResponse> sendTripChat({
    required String tripId,
    required MapSD body,
  }) async {
    final response = await _apiService.sendHttpRequest(
      endpoints: "${ApiConstants.endPoints.sendMessage}/$tripId",
      method: HttpMethod.post,
      includeHeaders: true,
      body: body,
    );
    return ApiResponse.fromJson(response, (d) => d);
  }
}
