import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_svg/svg.dart';
import 'package:get/get.dart';
import 'package:go_router/go_router.dart';
import 'package:seer_app_driver_side/features/authentication/controller/login_controller.dart';
import 'package:seer_app_driver_side/utils/components/buttons/text_button.dart';
import 'package:seer_app_driver_side/utils/components/text/app_text.dart';
import 'package:seer_app_driver_side/utils/components/textfields/customeTextField.dart';
import 'package:seer_app_driver_side/utils/constants/app_colors.dart';
import 'package:seer_app_driver_side/utils/constants/app_strings.dart';
import 'package:seer_app_driver_side/utils/constants/app_svg.dart';
import 'package:seer_app_driver_side/utils/routes/route_constant.dart';
import 'package:seer_app_driver_side/utils/validators/validators.dart';

class LoginScreen extends StatelessWidget {
  LoginScreen({super.key});
  final LoginController controller = Get.put(LoginController());
  final _formKey = GlobalKey<FormState>();

  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.sizeOf(context).width;
    final height = MediaQuery.sizeOf(context).height;
    //-----------this line for an appbar colour----------------
    SystemChrome.setSystemUIOverlayStyle(
      SystemUiOverlayStyle(
        statusBarColor: Colors.transparent,
        statusBarIconBrightness: Brightness.dark,
        statusBarBrightness: Brightness.light,
      ),
    );
    return Scaffold(
      backgroundColor: AppColor.primaryColor1,
      body: Padding(
        padding: EdgeInsets.symmetric(
          horizontal: width * 0.05,
          vertical: height * 0.01,
        ),
        child: SingleChildScrollView(
          child: Form(
            key: _formKey,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                SizedBox(height: height * 0.09),
                Row(
                  crossAxisAlignment: CrossAxisAlignment.end,
                  children: [
                    SvgPicture.asset(
                      AppSvg.signUpLogo,
                      height: width * 0.14,
                      width: width * 0.517,
                      fit: BoxFit.contain,
                    ),
                    SizedBox(width: width * 0.05),
                    Column(
                      children: [
                        MyMontserratText(
                          text: AppStrings.driver,
                          fontSize: width * 0.046,
                          fontWeight: FontWeight.w700,
                          color: AppColor.greenText,
                        ),
                        SvgPicture.asset(
                          AppSvg.driverLogo,
                          height: width * 0.08,
                          width: width * 0.14,
                        ),
                      ],
                    ),
                  ],
                ),
                SizedBox(height: height * 0.03),
                MyMontserratText(
                  text: AppStrings.welcomeBack,
                  fontSize: width * 0.055,
                  fontWeight: FontWeight.w700,
                  color: AppColor.textBlackColor,
                ),
                MyMontserratText(
                  text: AppStrings.signInToContinue,
                  fontSize: width * 0.038,
                  fontWeight: FontWeight.w500,
                  color: AppColor.textGreyColor,
                ),
                SizedBox(height: height * 0.03),
                CustomTextField(
                  labalText: AppStrings.email,
                  controller: controller.emailController,
                  hintText: "Enter email",
                  borderRadius: width * .03,
                  prefixIcon: Padding(
                    padding: EdgeInsets.symmetric(
                      horizontal: width * 0.02,
                      vertical: height * 0.02,
                    ),
                    child: SvgPicture.asset(
                      AppSvg.emailIcon,
                      height: height * 0.03,
                      width: width * 0.01,
                      fit: BoxFit.scaleDown,
                    ),
                  ),
                  fillColor: Colors.white,
                  validator: Validator.validateContactNo,
                ),
                SizedBox(height: height * 0.01),
                Obx(
                  () => CustomTextField(
                    labalText: AppStrings.password,
                    controller: controller.passwordController,
                    hintText: "Enter your password",
                    keyboardType: TextInputType.visiblePassword,
                    isPassword: controller.isObscure.value,
                    prefixIcon: Padding(
                      padding: EdgeInsets.symmetric(
                        horizontal: width * 0.02,
                        vertical: height * 0.02,
                      ),
                      child: SvgPicture.asset(
                        AppSvg.lock,
                        height: height * 0.03,
                        width: width * 0.01,
                        fit: BoxFit.scaleDown,
                      ),
                    ),
                    suffixIcon: GestureDetector(
                      onTap: controller.togglePasswordVisibility,
                      child: Padding(
                        padding: EdgeInsets.symmetric(
                          horizontal: width * 0.04,
                          vertical: height * 0.02,
                        ),
                        child: SvgPicture.asset(
                          controller.isObscure.value
                              ? AppSvg.eyeClose
                              : AppSvg.eyeOpen,
                          height: height * 0.03,
                          fit: BoxFit.scaleDown,
                          width: width * 0.01,
                        ),
                      ),
                    ),
                    fillColor: Colors.white,
                    validator: Validator.validatePassword,
                  ),
                ),
                SizedBox(height: height * 0.01),
                Row(
                  mainAxisAlignment: MainAxisAlignment.end,
                  children: [
                    GestureDetector(
                      onTap: () {
                        context.pushNamed(RouteConstants.forgotPass);
                      },
                      child: MyMontserratText(
                        text: AppStrings.forgotpass,
                        fontSize: width * 0.037,
                        fontWeight: FontWeight.w500,
                        color: AppColor.textGreyColor,
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
      bottomNavigationBar: SafeArea(
        child: Padding(
          padding: EdgeInsets.symmetric(
            horizontal: width * 0.05,
            vertical: height * 0.05,
          ),
          child: ReusableButton(
            borderRadius: 10.0,
            onTap: () {
              context.go(AppRoutes.enableLocation);
            },
            height: height * 0.05,
            width: width,
            text: AppStrings.login,
            backgroundColor: AppColor.primaryColor2,
            textColor: AppColor.primaryColor1,
          ),
          // child: Column(
          //   mainAxisSize: MainAxisSize.min,
          //   children: [
          //     ReusableButton(
          //       borderRadius: 10.0,
          //       onTap: () {
          //         // if (_formKey.currentState!.validate()) {
          //         //   context.pushNamed(RouteConstants.otpVerification);
          //         // }
          //         context.pushNamed(RouteConstants.enableLocation);
          //       },
          //       height: height * 0.05,
          //       width: width,
          //       text: AppStrings.login,
          //       backgroundColor: AppColor.primaryColor2,
          //       textColor: AppColor.primaryColor1,
          //     ),
          //     SizedBox(height: height * 0.015),
          //     Center(
          //       child: Row(
          //         mainAxisAlignment: MainAxisAlignment.center,
          //         children: [
          //           MyMontserratText(
          //             text: AppStrings.dontHaveAccount,
          //             fontSize: width * 0.04,
          //             fontWeight: FontWeight.w500,
          //             color: AppColor.textBlackColor,
          //           ),
          //           GestureDetector(
          //             onTap: () {
          //               context.pushNamed(RouteConstants.signup);
          //               print("------------------Login page------------");
          //             },
          //             child: MyMontserratText(
          //               text: AppStrings.signup,
          //               fontSize: width * 0.04,
          //               fontWeight: FontWeight.w500,
          //               color: AppColor.primaryColor2,
          //             ),
          //           ),
          //         ],
          //       ),
          //     ),
          //   ],
          // ),
        ),
      ),
    );
  }
}
