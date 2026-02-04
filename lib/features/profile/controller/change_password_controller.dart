import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:go_router/go_router.dart';
import 'package:seer_app_driver_side/utils/ApiConstants/api_params.dart';
import 'package:seer_app_driver_side/utils/components/snackbar/app_snackbar.dart';

import 'package:seer_app_driver_side/data/datasources/ApiManager/api_response_handler.dart';

import '../repository/profile_repository.dart';

class ChangePasswordController extends GetxController {
  var isObscure = true.obs;
  var isObscurenewpass = true.obs;
  var isObscureConfirm = true.obs;
  var isLoading = false.obs;

  final currentPasswordController = TextEditingController();
  final newPasswordController = TextEditingController();
  final confirmPasswordController = TextEditingController();
  final ProfileRepository _profileRepository = ProfileRepository();

  @override
  void onClose() {
    currentPasswordController.dispose();
    newPasswordController.dispose();
    confirmPasswordController.dispose();
    super.onClose();
  }

  togglePasswordVisibility() {
    isObscure.value = !isObscure.value;
  }

  toggleNewPasswordVisibility() {
    isObscurenewpass.value = !isObscurenewpass.value;
  }

  toggleConfirmPasswordVisibility() {
    isObscureConfirm.value = !isObscureConfirm.value;
  }

  Future<bool> changePassword(BuildContext context) async {
    isLoading.value = true;
    try {
      final body = {
        ApiParams.key.currentPassword: currentPasswordController.text.trim(),
        ApiParams.key.newPassword: newPasswordController.text.trim(),
      };

      bool changePasswordSuccess = false;
      changePasswordSuccess = ApiResponseHandler.handleResponse(
        response: await _profileRepository.changePassword(data: body),
        context: context,
        onSuccess: (message, response) async {
          currentPasswordController.clear();
          newPasswordController.clear();
          confirmPasswordController.clear();
          context.pop();
        },
      );

      return changePasswordSuccess;
    } catch (e) {
      showErrorSnackbar(context, e.toString());
      return false;
    } finally {
      isLoading.value = false;
    }
  }
}
