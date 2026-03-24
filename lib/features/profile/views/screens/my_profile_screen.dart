
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:get/get.dart';
import 'package:seer_app_driver_side/features/profile/controller/my_profile_screen_controller.dart';
import 'package:seer_app_driver_side/features/profile/controller/profile_controller.dart';
import 'package:seer_app_driver_side/utils/ApiConstants/api_constants.dart';
import 'package:seer_app_driver_side/utils/components/appbar/simple_appbar.dart';
import 'package:seer_app_driver_side/utils/components/buttons/text_button.dart';
import 'package:seer_app_driver_side/utils/components/text/app_text.dart';
import 'package:seer_app_driver_side/utils/components/textfields/custome_textfield.dart';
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
            SizedBox(height: sizer.h(28)),
            Center(
              child: Stack(
                children: [
                  Obx(() {
                    final profileController = Get.find<ProfileController>();
                    final user = profileController.rxUser.value;
                    final pickedImage = controller.pickedImage.value;

                    return Container(
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        border: Border.all(
                          width: 1,
                          color: AppColor.dateGrey,
                        ),
                      ),
                      height: sizer.w(110),
                      width: sizer.w(110),
                      child: ClipOval(
                        child: pickedImage != null
                            ? Image.file(
                                pickedImage,
                                fit: BoxFit.cover,
                              )
                            : (user.profilePicture != null &&
                                    user.profilePicture!.isNotEmpty)
                                ? Image.network(
                                    user.profilePicture!.startsWith('http')
                                        ? user.profilePicture!
                                        : "${ApiConstants.baseUrls.url.replaceAll("/api/v1/", "")}/${user.profilePicture}",
                                    fit: BoxFit.cover,
                                    errorBuilder: (context, error, stackTrace) {
                                      return SvgPicture.asset(
                                        AppSvg.noProfile,
                                        fit: BoxFit.scaleDown,
                                      );
                                    },
                                    loadingBuilder:
                                        (context, child, loadingProgress) {
                                      if (loadingProgress == null) return child;
                                      return Center(
                                        child: CircularProgressIndicator(
                                          strokeWidth: 1.5,
                                          color: AppColor.containerColor2,
                                          value: loadingProgress
                                                      .expectedTotalBytes !=
                                                  null
                                              ? loadingProgress
                                                      .cumulativeBytesLoaded /
                                                  loadingProgress
                                                      .expectedTotalBytes!
                                              : null,
                                        ),
                                      );
                                    },
                                  )
                                : SvgPicture.asset(
                                    AppSvg.noProfile,
                                    fit: BoxFit.scaleDown,
                                  ),
                      ),
                    );
                  }),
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
                      height: sizer.h(28),
                      width: sizer.w(4),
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
                      height: sizer.h(28),
                      width: sizer.w(4),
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
                      height: sizer.h(28),
                      width: sizer.w(4),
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
      bottomNavigationBar: Padding(
        padding: EdgeInsets.all(sizer.w(21)),
        child: SafeArea(
          child: ReusableButton(
            onTap: () {
              controller.updateProfile(context);
            },
            height: sizer.h(56),
            width: double.infinity,
            text: L10n.tr.submit,
            backgroundColor: AppColor.primaryColor2,
            textColor: AppColor.primaryColor1,
          ),
        ),
      ),
    );
  }
}
