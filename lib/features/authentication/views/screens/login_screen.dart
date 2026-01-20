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
import 'package:seer_app_driver_side/utils/constants/app_svg.dart';
import 'package:seer_app_driver_side/core/l10n/l10n_service.dart';
import 'package:seer_app_driver_side/utils/constants/app_sizer.dart';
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
    final sizer = AppSizer(context);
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
            child: SafeArea(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  SizedBox(height: height * 0.03),
                  SvgPicture.asset(
                    AppSvg.logo,
                    height: width * 0.14,
                    width: width * 0.517,
                    fit: BoxFit.contain,
                  ),
                  SizedBox(height: height * 0.03),
                  MyMontserratText(
                    text: L10n.tr.welcomeBack,
                    fontSize: sizer.w(24),
                    fontWeight: FontWeight.w700,
                    color: AppColor.textBlackColor,
                  ),
                  MyMontserratText(
                    text: L10n.tr.signInToContinue,
                    fontSize: sizer.w(16),
                    fontWeight: FontWeight.w500,
                    color: AppColor.textGreyColor,
                  ),
                  SizedBox(height: height * 0.03),
                  CustomTextField(
                    labalText: L10n.tr.email,
                    labalSize: sizer.w(16),
                    labalFontWeight: FontWeight.w600,
                    controller: controller.emailController,
                    hintText: L10n.tr.enterEmail,
                    borderRadius: width * .03,
                    prefixIcon: SvgPicture.asset(
                      AppSvg.emailIcon,
                      height: height * 0.03,
                      width: width * 0.01,
                      fit: BoxFit.scaleDown,
                    ),
                    fillColor: Colors.white,
                    validator: Validator.validateContactNo,
                  ),
                  SizedBox(height: sizer.h(12)),
                  Obx(
                    () => CustomTextField(
                      labalText: L10n.tr.password,
                      labalSize: sizer.w(16),
                      labalFontWeight: FontWeight.w600,
                      controller: controller.passwordController,
                      hintText: L10n.tr.enterYourPassword,
                      keyboardType: TextInputType.visiblePassword,
                      isPassword: controller.isObscure.value,
                      prefixIcon: SvgPicture.asset(
                        AppSvg.lock,
                        height: height * 0.03,
                        width: width * 0.01,
                        fit: BoxFit.scaleDown,
                      ),
                      suffixIcon: GestureDetector(
                        onTap: controller.togglePasswordVisibility,
                        child: SvgPicture.asset(
                          controller.isObscure.value
                              ? AppSvg.eyeClose
                              : AppSvg.eyeOpen,
                          height: height * 0.03,
                          fit: BoxFit.scaleDown,
                          width: width * 0.01,
                        ),
                      ),
                      fillColor: Colors.white,
                      validator: Validator.validatePassword,
                    ),
                  ),
                  SizedBox(height: height * 0.01),
                  Align(
                    alignment: Alignment.centerRight,
                    child: GestureDetector(
                      onTap: () {
                        context.pushNamed(
                          RouteConstants.forgotPass,
                          extra: 'Login',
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
        ),
      ),
      bottomNavigationBar: Padding(
        padding: EdgeInsets.symmetric(
          horizontal: width * 0.05,
          vertical: height * 0.05,
        ),
        child: SafeArea(
          child: ReusableButton(
            onTap: () {
              context.go(AppRoutes.enableLocation);
            },

            text: L10n.tr.login,
            backgroundColor: AppColor.primaryColor2,
            textColor: AppColor.primaryColor1,
          ),
        ),
      ),
    );
  }
}
