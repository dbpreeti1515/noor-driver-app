import 'dart:io';
import '../../utils/ApiConstants/api_constants.dart';
import '../../utils/constants/enum.dart';
import '../datasources/ApiManager/network_api_service.dart';
import '../datasources/ApiManager/api_response_model.dart';
import 'package:get/get.dart';

class AuthRepository {
  final NetworkApiServices _apiService = NetworkApiServices();

  Future<ApiResponse> login(Map<String, String> data) async {
    final response = await _apiService.sendHttpRequest(
      endpoints: ApiConstants.endPoints.loginEndpoint,
      method: HttpMethod.post,
      body: data,
      includeHeaders: false,
      queryParams: {'lng': Get.locale?.languageCode ?? 'en'},
    );
    print(response);
    return ApiResponse.fromJson(response, (d) => d);
  }

  Future<ApiResponse> register(Map<String, String> data) async {
    final response = await _apiService.sendHttpRequest(
      endpoints: ApiConstants.endPoints.registerEndpoint,
      method: HttpMethod.post,
      body: data,
      includeHeaders: false,
      queryParams: {'lng': Get.locale?.languageCode ?? 'en'},
    );
    return ApiResponse.fromJson(response, (d) => d);
  }

  Future<ApiResponse> forgotPassword(Map<String, String> data) async {
    final response = await _apiService.sendHttpRequest(
      endpoints: ApiConstants.endPoints.forgotPasswordEndpoint,
      method: HttpMethod.post,
      body: data,
      includeHeaders: false,
      queryParams: {'lng': Get.locale?.languageCode ?? 'en'},
    );
    return ApiResponse.fromJson(response, (d) => d);
  }

  Future<ApiResponse> resendTOP(Map<String, String> data) async {
    final response = await _apiService.sendHttpRequest(
      endpoints: ApiConstants.endPoints.resendOtp,
      method: HttpMethod.post,
      body: data,
      includeHeaders: false,
      queryParams: {'lng': Get.locale?.languageCode ?? 'en'},
    );
    return ApiResponse.fromJson(response, (d) => d);
  }

  Future<ApiResponse> verifyOtp(Map<String, String> data) async {
    final response = await _apiService.sendHttpRequest(
      endpoints: ApiConstants.endPoints.verifyOtpEndpoint,
      method: HttpMethod.post,
      body: data,
      includeHeaders: false,
      queryParams: {'lng': Get.locale?.languageCode ?? 'en'},
    );
    return ApiResponse.fromJson(response, (d) => d);
  }

  Future<ApiResponse> resetPassword(Map<String, String> data) async {
    final response = await _apiService.sendHttpRequest(
      endpoints: ApiConstants.endPoints.resetPasswordEndpoint,
      method: HttpMethod.post,
      body: data,
      includeHeaders: false,
      queryParams: {'lng': Get.locale?.languageCode ?? 'en'},
    );
    return ApiResponse.fromJson(response, (d) => d);
  }

  Future<ApiResponse> refreshToken(Map<String, String> data) async {
    final response = await _apiService.sendHttpRequest(
      endpoints: ApiConstants.endPoints.resetPasswordEndpoint,
      method: HttpMethod.post,
      body: data,
      includeHeaders: false,
    );
    return ApiResponse.fromJson(response, (d) => d);
  }

  Future<ApiResponse> getProfile() async {
    final response = await _apiService.sendHttpRequest(
      endpoints: ApiConstants.endPoints.getProfileEndpoint,
      method: HttpMethod.get,
      includeHeaders: true,
      queryParams: {'lng': Get.locale?.languageCode ?? 'en'},
    );
    return ApiResponse.fromJson(response, (d) => d);
  }

  Future<ApiResponse> updateProfile({
    required Map<String, String> data,
    File? imageFile,
  }) async {
    final response = await _apiService.sendHttpRequest(
      endpoints: ApiConstants.endPoints.getProfileEndpoint,
      method: HttpMethod.patch,
      body: data,
      includeHeaders: true,
      files: imageFile != null ? {'profilePicture': imageFile} : {},
      queryParams: {'lng': Get.locale?.languageCode ?? 'en'},
    );
    return ApiResponse.fromJson(response, (d) => d);
  }

  Future<ApiResponse> logout(Map<String, String> data) async {
    final response = await _apiService.sendHttpRequest(
      endpoints: ApiConstants.endPoints.logoutEndpoint,
      method: HttpMethod.put, // Changed to PUT as per Postman
      body: data,
      includeHeaders: true, // Requires auth headers usually
      queryParams: {'lng': Get.locale?.languageCode ?? 'en'},
    );
    return ApiResponse.fromJson(response, (d) => d);
  }
}
