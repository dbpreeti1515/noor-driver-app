import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:get/get.dart';
import 'package:go_router/go_router.dart';
import 'package:seer_app_driver_side/features/profile/controller/change_password_controller.dart';
import 'package:seer_app_driver_side/utils/components/appbar/simple_appbar.dart';
import 'package:seer_app_driver_side/utils/components/buttons/text_button.dart';
import 'package:seer_app_driver_side/utils/components/snackbar/app_snackbar.dart';
import 'package:seer_app_driver_side/utils/components/text/app_text.dart';
import 'package:seer_app_driver_side/utils/components/textfields/customeTextField.dart';
import 'package:seer_app_driver_side/utils/constants/app_colors.dart';
import 'package:seer_app_driver_side/core/l10n/l10n_service.dart';
import 'package:seer_app_driver_side/utils/constants/app_sizer.dart';
import 'package:seer_app_driver_side/utils/constants/app_svg.dart';
import 'package:seer_app_driver_side/utils/routes/route_constant.dart';
import 'package:seer_app_driver_side/utils/validators/validators.dart';

class ChangePasswordScreen extends StatelessWidget {
  final ChangePasswordController controller = Get.put(
    ChangePasswordController(),
  );
  final _formKey = GlobalKey<FormState>();

  ChangePasswordScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.sizeOf(context).width;
    final height = MediaQuery.sizeOf(context).height;
    final sizer = AppSizer(context);
    return Scaffold(
      appBar: SimpleAppbar(
        title: L10n.tr.changePassword,
        leadingIcon: Icon(Icons.arrow_back),
      ),
      body: SingleChildScrollView(
        child: Column(
          children: [
            SizedBox(height: height * 0.03),
            Padding(
              padding: EdgeInsets.symmetric(
                horizontal: width * 0.05,
                vertical: height * 0.00,
              ),
              child: Form(
                key: _formKey,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    MyMontserratText(
                      textAlign: TextAlign.center,
                      text: L10n.tr.currentPassword,
                      fontWeight: FontWeight.w600,
                      color: AppColor.textBlackColor,
                      fontSize: sizer.w(16),
                    ),
                    Obx(
                      () => CustomTextField(
                        validator: Validator.validatePassword,
                        controller: controller.currentPasswordController,
                        hintText: L10n.tr.enterYourPassword,
                        keyboardType: TextInputType.visiblePassword,
                        isPassword: controller.isObscure.value,
                        prefixIcon: SvgPicture.asset(
                          AppSvg.lock,
                          height: height * 0.03,
                          width: width * 0.01,
                        ),
                        suffixIcon: GestureDetector(
                          onTap: controller.togglePasswordVisibility,
                          child: SvgPicture.asset(
                            controller.isObscure.value
                                ? AppSvg.eyeClose
                                : AppSvg.eyeOpen,
                            height: height * 0.03,
                            width: width * 0.01,
                          ),
                        ),
                        fillColor: Colors.white,
                      ),
                    ),
                    SizedBox(height: sizer.h(12)),
                    MyMontserratText(
                      textAlign: TextAlign.start,
                      text: L10n.tr.newPassword,
                      fontWeight: FontWeight.w600,
                      color: AppColor.textBlackColor,
                      fontSize: sizer.w(16),
                    ),
                    Obx(
                      () => CustomTextField(
                        validator: Validator.validatePassword,
                        controller: controller.newPasswordController,
                        hintText: L10n.tr.createNewPasswordHint,
                        keyboardType: TextInputType.visiblePassword,
                        isPassword: controller.isObscurenewpass.value,
                        prefixIcon: SvgPicture.asset(
                          AppSvg.lock,
                          height: height * 0.03,
                          width: width * 0.01,
                        ),
                        suffixIcon: GestureDetector(
                          onTap: controller.toggleNewPasswordVisibility,
                          child: SvgPicture.asset(
                            controller.isObscurenewpass.value
                                ? AppSvg.eyeClose
                                : AppSvg.eyeOpen,
                            height: height * 0.03,
                            width: width * 0.01,
                          ),
                        ),
                        fillColor: Colors.white,
                      ),
                    ),
                    SizedBox(height: sizer.h(12)),
                    MyMontserratText(
                      textAlign: TextAlign.center,
                      text: L10n.tr.confirmPassword,
                      fontWeight: FontWeight.w600,
                      color: AppColor.textBlackColor,
                      fontSize: sizer.w(16),
                    ),
                    Obx(
                      () => CustomTextField(
                        controller: controller.confirmPasswordController,
                        hintText: L10n.tr.enterYourConfirmPassword,
                        keyboardType: TextInputType.visiblePassword,
                        isPassword: controller.isObscureConfirm.value,
                        prefixIcon: SvgPicture.asset(
                          AppSvg.lock,
                          height: height * 0.03,
                          width: width * 0.01,
                        ),
                        suffixIcon: GestureDetector(
                          onTap: controller.toggleConfirmPasswordVisibility,
                          child: SvgPicture.asset(
                            controller.isObscureConfirm.value
                                ? AppSvg.eyeClose
                                : AppSvg.eyeOpen,
                            height: height * 0.03,
                            width: width * 0.01,
                          ),
                        ),
                        fillColor: Colors.white,
                        validator:
                            (value) => Validator.validateConfirmPassword(
                              value: value,
                              valController:
                                  controller.newPasswordController.text,
                            ),
                      ),
                    ),
                    SizedBox(height: height * 0.01),
                    Align(
                      alignment: Alignment.centerRight,
                      child: GestureDetector(
                        onTap: () {
                          context.pushNamed(
                            RouteConstants.forgotPass,
                            extra: 'Profile',
                          );
                        },
                        child: MyMontserratText(
                          text: L10n.tr.forgotpass,
                          fontSize: width * 0.037,
                          fontWeight: FontWeight.w500,
                          color: AppColor.textGreyColor,
                        ),
                      ),
                    ),
                  ],
                ),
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
              // if (_formKey.currentState!.validate()) {
              //   // Submit the form
              //   showSuccessSnackbar(context, L10n.tr.passwordChangedSuccess);
              //   context.pop();
              // }
              // controller.updateProfile(context);
              showSuccessSnackbar(context, L10n.tr.passwordChangedSuccess);
              context.pop();
            },
            text: L10n.tr.submit,
            backgroundColor: AppColor.primaryColor2,
            textColor: AppColor.primaryColor1,
          ),
        ),
      ),
    );
  }
}
