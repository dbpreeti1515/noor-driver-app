import 'package:seer_app_driver_side/data/datasources/ApiManager/api_response_handler.dart';
import 'package:seer_app_driver_side/data/datasources/ApiManager/api_response_model.dart';
import 'package:seer_app_driver_side/data/datasources/local/user_prefrence.dart';
import 'package:seer_app_driver_side/data/repositories/auth_repository.dart';
import 'package:seer_app_driver_side/features/authentication/model/auth_model.dart';
import 'package:get/get.dart';

class ProfileController extends GetxController {
  final AuthRepository _authRepository = AuthRepository();
  Rx<AuthDataModel> rxUser = AuthDataModel().obs;
  RxBool isLoading = false.obs;

  @override
  void onInit() {
    super.onInit();
    getProfileData();
  }

  Future<void> getProfileData() async {
    print("👤 ProfileController: Fetching profile data...");
    isLoading.value = true;

    try {
      final response = await _authRepository.getProfile();
      print("👤 ProfileController: Response received: ${response.data}");

      if (response.status == Status.success) {
        print("👤 ProfileController: Success status detected. Parsing data...");
        try {
          rxUser.value = AuthDataModel.fromJson(response.data);
          print("👤 ProfileController: User parsed: ${rxUser.value.fullName}");

          // Sync with local storage
          UserPreferences().setDriverName(rxUser.value.fullName ?? '');
          UserPreferences().setDriverId(rxUser.value.sId ?? '');
        } catch (e) {
          print("👤 ProfileController: Error parsing data: $e");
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
}
