import 'dart:io';

import '../../../data/datasources/ApiManager/api_response_model.dart';
import '../../../data/datasources/ApiManager/network_api_service.dart';
import '../../../utils/ApiConstants/api_constants.dart';
import '../../../utils/constants/enum.dart';

class ProfileRepository {
  final NetworkApiServices _apiService = NetworkApiServices();

  Future<ApiResponse> updateProfile({
    required Map<String, dynamic> data,
    File? imageFile,
  }) async {
    final response = await _apiService.sendHttpRequest(
      endpoints: ApiConstants.endPoints.getProfileEndpoint,
      method: HttpMethod.patch,
      body: data,
      includeHeaders: true,
      files: imageFile != null ? {'profilePicture': imageFile} : {},
    );
    return ApiResponse.fromJson(response, (d) => d);
  }

  Future<ApiResponse> changePassword({
    required Map<String, String> data,
  }) async {
    final response = await _apiService.sendHttpRequest(
      endpoints: ApiConstants.endPoints.updatePassword,
      method: HttpMethod.put,
      body: data,
      includeHeaders: true,
    );
    return ApiResponse.fromJson(response, (d) => d);
  }

  Future<ApiResponse> logout(Map<String, String> data) async {
    final response = await _apiService.sendHttpRequest(
      endpoints: ApiConstants.endPoints.logoutEndpoint,
      method: HttpMethod.put, // Changed to PUT as per Postman
      body: data,
      includeHeaders: true, // Requires auth headers usually
    );
    return ApiResponse.fromJson(response, (d) => d);
  }

  Future<ApiResponse> getProfile() async {
    final response = await _apiService.sendHttpRequest(
      endpoints: ApiConstants.endPoints.getProfileEndpoint,
      method: HttpMethod.get,
      includeHeaders: true,
    );
    return ApiResponse.fromJson(response, (d) => d);
  }

  Future<ApiResponse> helpSupport(Map<String, dynamic> data) async {
    final response = await _apiService.sendHttpRequest(
      endpoints: ApiConstants.endPoints.helpSupport,
      method: HttpMethod.post,
      body: data,
      includeHeaders: true,
    );
    return ApiResponse.fromJson(response, (d) => d);
  }
}
