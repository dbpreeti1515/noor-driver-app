import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:get/get.dart';
import 'package:go_router/go_router.dart';
import 'package:seer_app_driver_side/features/profile/controller/my_profile_screen_controller.dart';
import 'package:seer_app_driver_side/utils/components/appbar/simple_appbar.dart';
import 'package:seer_app_driver_side/utils/components/buttons/text_button.dart';
import 'package:seer_app_driver_side/utils/components/snackbar/app_snackbar.dart';
import 'package:seer_app_driver_side/utils/components/text/app_text.dart';
import 'package:seer_app_driver_side/utils/components/textfields/customeTextField.dart';
import 'package:seer_app_driver_side/utils/constants/app_colors.dart';
import 'package:seer_app_driver_side/core/l10n/l10n_service.dart';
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
    final width = MediaQuery.sizeOf(context).width;
    final height = MediaQuery.sizeOf(context).height;
    final sizer = AppSizer(context);
    return Scaffold(
      backgroundColor: AppColor.bgColor,
      appBar: SimpleAppbar(
        title: L10n.tr.myProfile,
        leadingIcon: Icon(Icons.arrow_back),
      ),
      body: SingleChildScrollView(
        child: Column(
          children: [
            SizedBox(height: height * 0.03),
            Center(
              child: Stack(
                children: [
                  Obx(
                    () => CircleAvatar(
                      radius: 50,
                      backgroundColor: AppColor.profileBlack,
                      backgroundImage:
                          controller.pickedImage.value != null
                              ? FileImage(controller.pickedImage.value!)
                              : null,
                      child:
                          controller.pickedImage.value == null
                              ? SvgPicture.asset(
                                AppSvg.noProfile,
                                fit: BoxFit.cover,
                              )
                              : null,
                    ),
                  ),
                  Positioned(
                    right: sizer.w(5),
                    bottom: sizer.h(0),
                    child: GestureDetector(
                      onTap: () {
                        controller.pickImage();
                      },
                      child: Container(
                        height: sizer.w(32),
                        width: sizer.w(32),
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          color: AppColor.primaryColor2,
                        ),
                        child: SvgPicture.asset(
                          AppSvg.profilePencil,
                          height: sizer.w(16),
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
            Padding(
              padding: EdgeInsets.symmetric(horizontal: sizer.w(20)),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  SizedBox(height: sizer.h(25)),
                  MyMontserratText(
                    textAlign: TextAlign.center,
                    text: L10n.tr.fullname,
                    fontWeight: FontWeight.w600,
                    color: AppColor.black,
                    fontSize: sizer.w(16),
                  ),

                  CustomTextField(
                    controller: controller.nameController,
                    hintText: L10n.tr.enterYourName,
                    keyboardType: TextInputType.visiblePassword,
                    prefixIcon: SvgPicture.asset(
                      AppSvg.profileLogo,
                      height: height * 0.03,
                      width: width * 0.01,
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

                  CustomTextField(
                    controller: controller.phoneController,
                    hintText: L10n.tr.enterYourPhoneNumber,
                    keyboardType: TextInputType.phone,
                    prefixIcon: SvgPicture.asset(
                      AppSvg.lock,
                      height: height * 0.03,
                      width: width * 0.01,
                    ),
                    fillColor: Colors.white,
                    validator: Validator.validateContactNo,
                  ),
                  SizedBox(height: sizer.h(12)),
                  MyMontserratText(
                    textAlign: TextAlign.center,
                    text: L10n.tr.email,
                    fontWeight: FontWeight.w600,
                    color: AppColor.black,
                    fontSize: sizer.w(16),
                  ),
                  CustomTextField(
                    controller: controller.emailController,
                    hintText: L10n.tr.enterYourEmail,
                    keyboardType: TextInputType.emailAddress,
                    prefixIcon: SvgPicture.asset(
                      AppSvg.emailIcon,
                      height: height * 0.03,
                      width: width * 0.01,
                    ),
                    fillColor: Colors.white,
                    validator: Validator.validateEmail,
                  ),

                  // Obx(
                  //   () =>
                  // ),
                ],
              ),
            ),
          ],
        ),
      ),
      bottomNavigationBar: SafeArea(
        child: Padding(
          padding: EdgeInsets.all(width * 0.05),
          child: ReusableButton(
            onTap: () {
              // controller.updateProfile(context);
              showSuccessSnackbar(context, "Profile Updated successfully !");
              context.pop();
            },
            height: height * 0.06,
            width: width,
            text: L10n.tr.submit,
            backgroundColor: AppColor.primaryColor2,
            textColor: AppColor.primaryColor1,
          ),
        ),
      ),
    );
  }
}
