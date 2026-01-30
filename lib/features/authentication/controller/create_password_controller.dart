import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:seer_app_driver_side/data/repositories/auth_repository.dart';

class CreatePasswordController extends GetxController {
  final AuthRepository _authRepository = AuthRepository();

  //------------------------------------var/controller------------------------------------
  var isObscure = true.obs;
  var isObscureConfirm = true.obs;
  var isLoading = false.obs;
  TextEditingController newPasswordController = TextEditingController();
  TextEditingController confirmPasswordController = TextEditingController();
  //------------------------------------methods------------------------------------
  toggleConfirmPasswordVisibility() {
    isObscureConfirm.value = !isObscureConfirm.value;
  }

  togglePasswordVisibility() {
    isObscure.value = !isObscure.value;
  }

  Future<bool> resetPassword(String email) async {
    isLoading.value = true;
    try {
      final Map<String, String> data = {
        "email": email,
        "password": newPasswordController.text.trim(),
        "password_confirmation": confirmPasswordController.text.trim(),
      };

      /* final response = */
      await _authRepository.resetPassword(data);
      return true;
    } catch (e) {
      return false;
    } finally {
      isLoading.value = false;
    }
  }
}
