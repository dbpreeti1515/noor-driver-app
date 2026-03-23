import 'dart:developer';

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:seer_app_driver_side/data/datasources/ApiManager/api_response_handler.dart';
import 'package:seer_app_driver_side/data/datasources/ApiManager/api_response_model.dart';
import 'package:seer_app_driver_side/features/profile/repository/profile_repository.dart';
import 'package:seer_app_driver_side/utils/components/snackbar/app_snackbar.dart';

class HelpSupportController extends GetxController {
  final ProfileRepository _profileRepository = ProfileRepository();
  final TextEditingController messageController = TextEditingController();
  final RxBool isLoading = false.obs;

  Future<void> submitHelpSupport(BuildContext context) async {
    if (messageController.text.trim().isEmpty) {
      showErrorSnackbar(context, "Please enter your query");
      return;
    }

    isLoading.value = true;

    try {
      final data = {"message": messageController.text.trim()};

      final response = await _profileRepository.helpSupport(data);

      if (response.status == Status.success) {
        if (context.mounted) {
          showSuccessSnackbar(
            context,
            "Query submitted successfully. We will contact you soon.",
          );
          messageController.clear();
          Navigator.pop(context);
        }
      } else {
        if (context.mounted) {
          ApiResponseHandler.handleResponse(
            context: context,
            response: response,
          );
        }
      }
    } catch (e) {
      log("Help & Support Error: $e");
      showErrorSnackbar(context, "Something went wrong. Please try again.");
    } finally {
      isLoading.value = false;
    }
  }
}
