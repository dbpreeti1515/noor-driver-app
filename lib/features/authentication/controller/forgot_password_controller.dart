import 'package:flutter/widgets.dart';
import 'package:get/get.dart';
import 'package:seer_app_driver_side/data/repositories/auth_repository.dart';

class ForgotPasswordController extends GetxController {
  final AuthRepository _authRepository = AuthRepository();

  TextEditingController emailController = TextEditingController();
  GlobalKey<FormState> formKey = GlobalKey<FormState>();
  var isLoading = false.obs;

  Future<bool> sendOtp() async {
    if (!formKey.currentState!.validate()) return false;

    isLoading.value = true;
    try {
      final Map<String, String> data = {"email": emailController.text.trim()};

      /* final response = */
      await _authRepository.forgotPassword(data);
      // Assuming success if no exception is thrown, or check response content
      return true;
    } catch (e) {
      return false;
    } finally {
      isLoading.value = false;
    }
  }
}
