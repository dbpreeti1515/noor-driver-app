import 'package:flutter/widgets.dart';
import 'package:get/state_manager.dart';
import 'package:phone_form_field/phone_form_field.dart';
import 'package:seer_app_driver_side/data/repositories/auth_repository.dart';
import 'package:seer_app_driver_side/data/datasources/local/user_prefrence.dart';
import '../../../data/datasources/ApiManager/api_response_handler.dart';
import '../../../utils/ApiConstants/api_params.dart';
import '../../../utils/components/loaders/full_screen_loader.dart';
import '../model/auth_model.dart';

class LoginController extends GetxController {
  final AuthRepository _authRepository = AuthRepository();
  final UserPreferences _userPreferences = UserPreferences();

  //------------------------------var/control-----------
  var isObscure = true.obs;
  var isChecked = false.obs;
  PhoneController phoneNumber = PhoneController();
  TextEditingController passwordController = TextEditingController();

  //------------------------------helper func-----------
  void togglePasswordVisibility() {
    isObscure.value = !isObscure.value;
  }

  void toggleCheckbox() {
    isChecked.value = !isChecked.value;
  }

  @override
  void onClose() {
    phoneNumber.dispose();
    passwordController.dispose();
    super.onClose();
  }

  Future<bool> login(BuildContext context) async {
    FullScreenLoader.show();
    try {
      final Map<String, String> data = {
        ApiParams.key.phoneNumber:
            '+${phoneNumber.value.countryCode}${phoneNumber.value.nsn}',
        ApiParams.key.password: passwordController.text.trim(),
        ApiParams.key.deviceToken: '1234567890',
        ApiParams.key.role: 'company',
      };
      bool loginSuccess = false;
      loginSuccess = ApiResponseHandler.handleResponse(
        response: await _authRepository.login(data),
        context: context,
        onSuccess: (message, response) async {
          AuthDataModel authModel = AuthDataModel.fromJson(response.data);
          _userPreferences.saveTokens(response.token!);
          _userPreferences.setDriverId(authModel.sId ?? '');
          _userPreferences.setDriverName(authModel.fullName ?? '');
        },
      );
      return loginSuccess;
    } catch (e) {
      return false;
    } finally {
      FullScreenLoader.stopLoading();
    }
  }
}
