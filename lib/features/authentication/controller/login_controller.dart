import 'package:flutter/widgets.dart';
import 'package:get/state_manager.dart';
import 'package:seer_app_driver_side/data/repositories/auth_repository.dart';
import 'package:seer_app_driver_side/data/datasources/local/user_prefrence.dart';

class LoginController extends GetxController {
  final AuthRepository _authRepository = AuthRepository();
  final UserPreferences _userPreferences = UserPreferences();

  //------------------------------var/control-----------
  var isObscure = true.obs;
  var isChecked = false.obs;
  var isLoading = false.obs;
  TextEditingController emailController = TextEditingController();
  TextEditingController passwordController = TextEditingController();

  //------------------------------helper func-----------
  void togglePasswordVisibility() {
    isObscure.value = !isObscure.value;
  }

  void toggleCheckbox() {
    isChecked.value = !isChecked.value;
  }

  Future<bool> login() async {
    isLoading.value = true;
    try {
      final Map<String, String> data = {
        "email": emailController.text.trim(),
        "password": passwordController.text.trim(),
      };

      final response = await _authRepository.login(data);

      if (response.containsKey('token')) {
        await _userPreferences.setToken(response['token']);
        await _userPreferences.setIsLoggedIn(true);
        if (response.containsKey('user')) {
          await _userPreferences.setUserData(response['user']);
        }
        return true;
      }
      return false;
    } catch (e) {
      return false;
    } finally {
      isLoading.value = false;
    }
  }
}
