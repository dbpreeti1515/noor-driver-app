
import '../../utils/ApiConstants/api_constants.dart';
import '../datasources/ApiManager/api_response_model.dart';
import '../datasources/ApiManager/network_api_service.dart';
import '../../utils/constants/enum.dart';

class BookingsRepository {

  final NetworkApiServices _apiServices = NetworkApiServices();

  Future<ApiResponse>  getBookings(String apis) async {
    try {
      final response = await _apiServices.sendHttpRequest(
        endpoints: apis,
        method: HttpMethod.get,
        includeHeaders: true,
      );

      return ApiResponse.fromJson(response, (d) => d);;
    } catch (e) {
      rethrow;
    }
  }

  Future<ApiResponse> getBookingDetail() async {
    try {
      final response = await _apiServices.sendHttpRequest(
        endpoints: ApiConstants.endPoints.bookingMapDetailEndpoint,
        method: HttpMethod.get,
        includeHeaders: true,
      );
      return ApiResponse.fromJson(response, (d) => d);
    } catch (e) {
      rethrow;
    }
  }

  Future<ApiResponse> getBookingMapDetail() async {
    try {
      final response = await _apiServices.sendHttpRequest(
        endpoints: ApiConstants.endPoints.bookingMapDetailEndpoint,
        method: HttpMethod.get,
        includeHeaders: true,
      );
      return ApiResponse.fromJson(response, (d) => d);
    } catch (e) {
      rethrow;
    }
  }

  Future<ApiResponse> getBookingStartTrip() async {
    try {
      final response = await _apiServices.sendHttpRequest(
        endpoints: ApiConstants.endPoints.bookingStartTripEndpoint,
        method: HttpMethod.get,
        includeHeaders: true,
      );
      return ApiResponse.fromJson(response, (d) => d);
    } catch (e) {
      rethrow;
    }
  }

  Future<ApiResponse> getBookingEndTrip() async {
    try {
      final response = await _apiServices.sendHttpRequest(
        endpoints: ApiConstants.endPoints.bookingEndTripEndpoint,
        method: HttpMethod.get,
        includeHeaders: true,
      );
      return ApiResponse.fromJson(response, (d) => d);
    } catch (e) {
      rethrow;
    }
  }

  Future<ApiResponse> getBookingCancel() async {
    try {
      final response = await _apiServices.sendHttpRequest(
        endpoints: ApiConstants.endPoints.bookingCancelEndpoint,
        method: HttpMethod.get,
        includeHeaders: true,
      );
      return ApiResponse.fromJson(response, (d) => d);
    } catch (e) {
      rethrow;
    }
  }

  Future<ApiResponse> getBookingComplete() async {
    try {
      final response = await _apiServices.sendHttpRequest(
        endpoints: ApiConstants.endPoints.bookingCompleteEndpoint,
        method: HttpMethod.get,
        includeHeaders: true,
      );
      return ApiResponse.fromJson(response, (d) => d);
    } catch (e) {
      rethrow;
    }
  }

  Future<ApiResponse> getBookingRating() async {
    try {
      final response = await _apiServices.sendHttpRequest(
        endpoints: ApiConstants.endPoints.bookingRatingEndpoint,
        method: HttpMethod.get,
        includeHeaders: true,
      );
      return ApiResponse.fromJson(response, (d) => d);
    } catch (e) {
      rethrow;
    }
  }
  
}