import 'dart:io';

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:go_router/go_router.dart';
import 'package:image_picker/image_picker.dart';
import 'package:seer_app_driver_side/data/datasources/ApiManager/api_response_model.dart';
import 'package:seer_app_driver_side/features/profile/controller/profile_controller.dart';

import '../../../utils/ApiConstants/api_constants.dart';
import '../../../utils/ApiConstants/api_params.dart';
import '../repository/profile_repository.dart';

class MyProfileScreenController extends GetxController {
  var isObscure = true.obs;
  final nameController = TextEditingController();
  final phoneController = TextEditingController();
  final emailController = TextEditingController();
  final ProfileRepository _profileRepository = ProfileRepository();
  togglePasswordVisibility() {
    isObscure.value = !isObscure.value;
  }

  var pickedImage = Rxn<File>();

  Future<void> pickImage() async {
    final picked = await ImagePicker().pickImage(source: ImageSource.gallery);
    if (picked != null) {
      pickedImage.value = File(picked.path);
    }
  }

  @override
  void onClose() {
    pickedImage.value = null;
    super.onClose();
  }

  @override
  void onInit() {
    pickedImage.value = null;
    super.onInit();

    // Pre-fill data if ProfileController exists
    try {
      final profileController = Get.find<ProfileController>();
      final user = profileController.rxUser.value;
      nameController.text = user.fullName ?? '';
      phoneController.text = user.phoneNumber ?? '';
      emailController.text = user.email ?? '';
    } catch (e) {
      print(
        "MyProfileScreenController: Could not find ProfileController data: $e",
      );
    }
  }

  Future<void> updateProfile(BuildContext context) async {
    // Basic Validation
    if (nameController.text.trim().isEmpty ||
        phoneController.text.trim().isEmpty ||
        emailController.text.trim().isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text("All fields are required"),
          backgroundColor: Colors.red,
        ),
      );
      return;
    }

    try {
      // Show loading
      showDialog(
        context: context,
        barrierDismissible: false,
        builder: (context) => const Center(child: CircularProgressIndicator()),
      );

      final Map<String, String> data = {
        ApiParams.key.fullName: nameController.text.trim(),
        ApiParams.key.phoneNumber: phoneController.text.trim(),
        ApiParams.key.email: emailController.text.trim(),
      };

      final response = await _profileRepository.updateProfile(
        data: data,
        imageFile: pickedImage.value,
      );

      // Hide loading
      Navigator.pop(context);

      if (response.status == Status.success) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text("Profile updated successfully"),
            backgroundColor: Colors.green,
          ),
        );

        // Update local profile data
        if (Get.isRegistered<ProfileController>()) {
          final profileController = Get.find<ProfileController>();
          profileController.getProfileData(); // Refresh data
        }

        context.pop(); // Go back to profile screen
      } else {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(response.message ?? "Unknown Error"),
            backgroundColor: Colors.red,
          ),
        );
      }
    } catch (e) {
      // Hide loading if open
      if (context.mounted && Navigator.canPop(context)) {
        Navigator.pop(context);
      }
      print("Update Profile Error: $e");
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text("Something went wrong"),
          backgroundColor: Colors.red,
        ),
      );
    }
  }
}
