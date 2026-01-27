import 'package:seer_app_driver_side/data/datasources/remote/network_api_service.dart';
import 'package:seer_app_driver_side/utils/constants/enum.dart';

class AuthRepository {
  final DioNetworkApiServices _apiService = DioNetworkApiServices();

  Future<Map<String, dynamic>> login(Map<String, String> data) async {
    try {
      final response = await _apiService.sendHttpRequest(
        url: "/api/login", // Update with actual endpoint
        method: DioMethod.post,
        body: data,
        includeHeaders: false,
      );
      return response;
    } catch (e) {
      rethrow;
    }
  }

  Future<Map<String, dynamic>> register(Map<String, String> data) async {
    try {
      final response = await _apiService.sendHttpRequest(
        url: "/api/register", // Update with actual endpoint
        method: DioMethod.post,
        body: data,
        includeHeaders: false,
      );
      return response;
    } catch (e) {
      rethrow;
    }
  }

  Future<Map<String, dynamic>> forgotPassword(Map<String, String> data) async {
    try {
      final response = await _apiService.sendHttpRequest(
        url: "/api/forgot-password", // Update with actual endpoint
        method: DioMethod.post,
        body: data,
        includeHeaders: false,
      );
      return response;
    } catch (e) {
      rethrow;
    }
  }

  Future<Map<String, dynamic>> verifyOtp(Map<String, String> data) async {
    try {
      final response = await _apiService.sendHttpRequest(
        url: "/api/verify-otp", // Update with actual endpoint
        method: DioMethod.post,
        body: data,
        includeHeaders: false,
      );
      return response;
    } catch (e) {
      rethrow;
    }
  }

  Future<Map<String, dynamic>> resetPassword(Map<String, String> data) async {
    try {
      final response = await _apiService.sendHttpRequest(
        url: "/api/reset-password", // Update with actual endpoint
        method: DioMethod.post,
        body: data,
        includeHeaders: false,
      );
      return response;
    } catch (e) {
      rethrow;
    }
  }
}
