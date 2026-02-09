import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:seer_app_driver_side/utils/routes/route_constant.dart';
import 'package:seer_app_driver_side/data/datasources/ApiManager/api_response_handler.dart';
import 'package:seer_app_driver_side/data/datasources/ApiManager/api_response_model.dart';
import 'package:seer_app_driver_side/data/datasources/local/user_prefrence.dart';
import 'package:seer_app_driver_side/features/authentication/model/auth_model.dart';
import 'package:get/get.dart';

import '../repository/profile_repository.dart';

class ProfileController extends GetxController {
  final ProfileRepository _profileRepository = ProfileRepository();
  Rx<AuthDataModel> rxUser = AuthDataModel().obs;
  RxBool isLoading = false.obs;

  @override
  void onInit() async {
    super.onInit();
    await getProfileData();
  }

  Future<void> getProfileData() async {
    print("👤 ProfileController: Fetching profile data...");
    isLoading.value = true;

    try {
      final response = await _profileRepository.getProfile();
      print("👤 ProfileController: Response received: ${response.data}");

      if (response.status == Status.success) {
        print("👤 ProfileController: Success status detected. Parsing data...");

        if (response.data == null) {
          print(
            "👤 ProfileController: Response data is NULL. Cannot parse profile.",
          );
          // Handle empty/null state if needed
          return;
        }

        if (response.data is! Map<String, dynamic>) {
          print(
            "👤 ProfileController: Unexpected data type: ${response.data.runtimeType}. Expected Map<String, dynamic>.",
          );
          print("👤 ProfileController: Data content: ${response.data}");
          return;
        }

        try {
          rxUser.value = AuthDataModel.fromJson(
            response.data as Map<String, dynamic>,
          );
          print("👤 ProfileController: User parsed: ${rxUser.value.fullName}");

          // Sync with local storage safely
          try {
            print("👤 ProfileController: Syncing with UserPreferences...");
            final fullName = rxUser.value.fullName ?? '';
            final sId = rxUser.value.sId ?? '';

            await UserPreferences().setDriverName(fullName);
            await UserPreferences().setDriverId(sId);
            print("👤 ProfileController: UserPreferences synced successfully.");
          } catch (e) {
            print("👤 ProfileController: Error updating UserPreferences: $e");
            // Continue execution as UI should still update even if caching fails
          }
        } catch (e, stackTrace) {
          print("👤 ProfileController: Error parsing data: $e");
          print("👤 ProfileController: StackTrace: $stackTrace");
        }
      } else {
        // Only try to handle error via handler if context is available
        final context = Get.context;
        if (context != null) {
          ApiResponseHandler.handleResponse(
            context: context,
            response: response,
          );
        } else {
          print(
            "👤 ProfileController: API Error (No Context): ${response.message}",
          );
        }
      }
    } catch (e) {
      print("👤 ProfileController: Error fetching profile: $e");
    } finally {
      isLoading.value = false;
    }
  }

  Future<void> logout(BuildContext context) async {
    // Show loading
    if (context.mounted) {
      showDialog(
        context: context,
        barrierDismissible: false,
        builder: (context) => const Center(child: CircularProgressIndicator()),
      );
    }

    try {
      // Get User ID
      final driverId = await UserPreferences().getDriverId();

      if (driverId != null && driverId.isNotEmpty) {
        // Call Logout API
        await _profileRepository.logout({'userId': driverId});
      }

      // Clear local data
      await UserPreferences().clearAll();

      // Navigate to Login
      if (context.mounted) {
        // Dismiss loading
        Navigator.pop(context); // Pop loading dialog

        // Use GoRouter to go to login and remove all previous routes
        context.go(AppRoutes.login);
      }
    } catch (e) {
      print("Logout Error: $e");
      // Even if API fails, we should probably clear session and logout locally
      await UserPreferences().clearAll();

      if (context.mounted) {
        // Dismiss loading if present (check if it's the loading dialog or confirmation)
        // Ideally we track dialog open state, but here we assume loading is top
        Navigator.pop(context);
        context.go(AppRoutes.login);
      }
    }
  }

  Future<bool> updateUserProfile(Map<String, dynamic> data) async {
    try {
      final response = await _profileRepository.updateProfile(data: data);

      if (response.status == Status.success) {
        print("👤 ProfileController: Update Success. Refreshing data...");
        if (response.data != null && response.data is Map<String, dynamic>) {
          rxUser.value = AuthDataModel.fromJson(
            response.data as Map<String, dynamic>,
          );
        } else {
          await getProfileData();
        }
        return true;
      }
      return false;
    } catch (e) {
      print("👤 ProfileController: Update Error: $e");
      return false;
    }
  }
}
