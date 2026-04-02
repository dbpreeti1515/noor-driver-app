import 'dart:io';
import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:flutter_svg/svg.dart';
import 'package:get/get.dart';
import 'package:image_picker/image_picker.dart';
import 'package:seer_app_driver_side/core/l10n/l10n_service.dart';
import 'package:seer_app_driver_side/features/profile/controller/my_profile_screen_controller.dart';
import 'package:seer_app_driver_side/utils/components/appbar/simple_appbar.dart';
import 'package:seer_app_driver_side/utils/components/buttons/text_button.dart';
import 'package:seer_app_driver_side/utils/components/custom_bottomsheet/app_bottom_sheet.dart';
import 'package:seer_app_driver_side/utils/components/text/app_text.dart';
import 'package:seer_app_driver_side/utils/components/textfields/custome_textfield.dart';
import 'package:seer_app_driver_side/utils/components/textfields/phone_field.dart';
import 'package:seer_app_driver_side/utils/constants/app_colors.dart';
import 'package:seer_app_driver_side/utils/constants/app_sizer.dart';
import 'package:seer_app_driver_side/utils/constants/app_svg.dart';
import 'package:seer_app_driver_side/utils/validators/validators.dart';

class MyProfileScreen extends StatelessWidget {
  MyProfileScreen({super.key});
  final MyProfileScreenController controller = Get.put(
    MyProfileScreenController(),
  );

  @override
  Widget build(BuildContext context) {
    final sizer = AppSizer(context);
    final GlobalKey<FormState> formKey = GlobalKey<FormState>();
    return PopScope(
      onPopInvokedWithResult: (didPop, result) {
        if (didPop) {
          Get.delete<MyProfileScreenController>();
        }
      },
      child: Scaffold(
        backgroundColor: AppColor.bgColor,
        appBar: SimpleAppbar(
          title: L10n.tr.myProfile,
          leadingIcon: Icon(Icons.arrow_back),
        ),
        body: SingleChildScrollView(
          child: Column(
            children: [
              SizedBox(height: sizer.h(28)),
              Stack(
                children: [
                  Obx(() {
                    return Container(
                      height: sizer.w(120),
                      width: sizer.w(120),
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        color: AppColor.lightGrey,
                      ),
                      clipBehavior: Clip.antiAlias,
                      child:
                          controller.profileImagePath.value.isNotEmpty
                              ? (controller.profileImagePath.value.startsWith(
                                    'http',
                                  )
                                  ? Image.network(
                                    controller.profileImagePath.value,
                                    fit: BoxFit.cover,
                                    errorBuilder: (context, error, stackTrace) {
                                      return SvgPicture.asset(
                                        AppSvg.dummyNoProfile,
                                        fit: BoxFit.scaleDown,
                                      );
                                    },
                                  )
                                  : Image.file(
                                    File(controller.profileImagePath.value),
                                    fit: BoxFit.cover,
                                    errorBuilder: (context, error, stackTrace) {
                                      return SvgPicture.asset(
                                        AppSvg.dummyNoProfile,
                                        fit: BoxFit.scaleDown,
                                      );
                                    },
                                  ))
                              : SvgPicture.asset(
                                AppSvg.dummyNoProfile,
                                fit: BoxFit.scaleDown,
                                height: sizer.h(74),
                              ),
                    );
                  }),
                  Positioned(
                    right: sizer.w(4),
                    bottom: sizer.h(3),
                    child: GestureDetector(
                      onTap: () {
                        AppBottomsheet.showImageSourceBottomSheet(
                          context,
                          cameraTap: () {
                            controller.pickImages(ImageSource.camera, context);
                          },
                          galleryTap: () {
                            controller.pickImages(ImageSource.gallery, context);
                          },
                        );
                      },
                      child: Container(
                        width: sizer.w(30),
                        height: sizer.h(30),
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          color: AppColor.primaryColor2,
                        ),
                        child: SvgPicture.asset(AppSvg.profilePencil),
                      ),
                    ),
                  ),
                ],
              ),
              Padding(
                padding: EdgeInsets.symmetric(
                  horizontal: sizer.w(21),
                  vertical: 0,
                ),
                child: Form(
                  key: formKey,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      SizedBox(height: sizer.h(28)),

                      CustomTextField(
                        labalText: L10n.tr.fullname,
                        controller: controller.nameController,
                        hintText: L10n.tr.enterYourName,
                        keyboardType: TextInputType.visiblePassword,
                        prefixIcon: SvgPicture.asset(
                          AppSvg.profileLogo,
                          fit: BoxFit.scaleDown,
                        ),

                        fillColor: Colors.white,
                        validator: Validator.validateFullName,
                      ),

                      SizedBox(height: sizer.h(12)),
                      MyMontserratText(
                        textAlign: TextAlign.center,
                        text: L10n.tr.contactPhoneNumber,
                        fontWeight: FontWeight.w600,
                        color: AppColor.black,
                        fontSize: sizer.w(16),
                      ),
                      SizedBox(height: sizer.h(8)),

                      PhoneInputField(
                        controller: controller.phoneController,
                        isCountrySelectionEnabled: false,
                        readOnly: true,
                        suffixIcon: SvgPicture.asset(
                          AppSvg.lock,
                          fit: BoxFit.scaleDown,
                        ),
                      ),
                      SizedBox(height: sizer.h(12)),

                      CustomTextField(
                        labalText: L10n.tr.email,
                        controller: controller.emailController,
                        hintText: L10n.tr.enterYourEmail,
                        keyboardType: TextInputType.emailAddress,
                        prefixIcon: SvgPicture.asset(
                          AppSvg.emailIcon,
                          fit: BoxFit.scaleDown,
                        ),
                        readOnly: true,
                        fillColor: Colors.white,
                        validator: Validator.validateEmail,
                        suffixIcon: SvgPicture.asset(
                          AppSvg.lock,
                          fit: BoxFit.scaleDown,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ).animate().fade(delay: 100.ms).moveX(begin: 10, end: 0),
        ),
        bottomNavigationBar: Padding(
          padding: EdgeInsets.all(sizer.w(21)),
          child: SafeArea(
            child: ReusableButton(
              onTap: () {
                if (formKey.currentState!.validate()) {
                  controller.updateProfile(context);
                }
              },
              text: L10n.tr.submit,
              backgroundColor: AppColor.primaryColor2,
              textColor: AppColor.primaryColor1,
            ).animate().fade(delay: 100.ms).moveX(begin: 10, end: 0),
          ),
        ),
      ),
    );
  }
}
