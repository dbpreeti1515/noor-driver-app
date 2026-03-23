import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:flutter_svg/svg.dart';
import 'package:get/get.dart';
import 'package:go_router/go_router.dart';
import 'package:seer_app_driver_side/features/authentication/controller/login_controller.dart';
import 'package:seer_app_driver_side/utils/components/buttons/text_button.dart';
import 'package:seer_app_driver_side/utils/components/text/app_text.dart';
import 'package:seer_app_driver_side/utils/components/textfields/custome_textfield.dart';
import 'package:seer_app_driver_side/utils/constants/app_colors.dart';
import 'package:seer_app_driver_side/utils/constants/app_svg.dart';
import 'package:seer_app_driver_side/core/l10n/l10n_service.dart';
import 'package:seer_app_driver_side/utils/constants/app_sizer.dart';
import 'package:seer_app_driver_side/utils/routes/route_constant.dart';
import 'package:seer_app_driver_side/utils/validators/validators.dart';
import '../../../../utils/components/textfields/phone_field.dart';

class LoginScreen extends StatelessWidget {
  LoginScreen({super.key});

  final LoginController controller = Get.put(LoginController());

  final _loginFormKey = GlobalKey<FormState>();

  @override
  Widget build(BuildContext context) {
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
      body: SingleChildScrollView(
        padding: EdgeInsets.symmetric(
          horizontal: sizer.w(21.5),
          vertical: sizer.h(9.32),
        ),
        child: Form(
          key: _loginFormKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              SizedBox(height: sizer.h(83.88)),
              SvgPicture.asset(
                AppSvg.logo,
                height: sizer.w(60.2),
                width: sizer.w(222.31),
                fit: BoxFit.contain,
              ),
              SizedBox(height: sizer.h(27.96)),
              MyMontserratText(
                text: L10n.tr.welcomeBack,
                fontSize: sizer.w(23.65),
                fontWeight: FontWeight.w700,
                color: AppColor.textBlackColor,
              ),
              MyMontserratText(
                text: L10n.tr.signInToContinue,
                fontSize: sizer.w(16.34),
                fontWeight: FontWeight.w500,
                color: AppColor.textGreyColor,
              ),
              SizedBox(height: sizer.h(27.96)),
              PhoneInputField(controller: controller.phoneNumber),
              SizedBox(height: sizer.h(9.32)),
              Obx(
                () => CustomTextField(
                  labalText: L10n.tr.password,
                  controller: controller.passwordController,
                  hintText: L10n.tr.enterYourPassword,
                  keyboardType: TextInputType.visiblePassword,
                  isPassword: controller.isObscure.value,
                  prefixIcon: SvgPicture.asset(
                    AppSvg.lock,
                    height: sizer.h(27.96),
                    width: sizer.w(4.3),
                    fit: BoxFit.scaleDown,
                  ),
                  suffixIcon: GestureDetector(
                    onTap: controller.togglePasswordVisibility,
                    child: Padding(
                      padding: EdgeInsets.only(right: sizer.w(20)),
                      child: SvgPicture.asset(
                        controller.isObscure.value
                            ? AppSvg.eyeClose
                            : AppSvg.eyeOpen,
                        width: sizer.w(22),
                      ),
                    ),
                  ),
                  fillColor: Colors.white,
                  borderRadius: sizer.w(12.9),
                  validator: Validator.validatePassword,
                ),
              ),
              SizedBox(height: sizer.h(9.32)),
              Row(
                mainAxisAlignment: MainAxisAlignment.end,
                children: [
                  GestureDetector(
                    onTap: () {
                      context.pushNamed(
                        RouteConstants.forgotPass,
                        extra: 'login',
                      );
                    },
                    child: MyMontserratText(
                      text: L10n.tr.forgotpass,
                      fontSize: sizer.w(15.91),
                      fontWeight: FontWeight.w500,
                      color: AppColor.textGreyColor,
                    ),
                  ),
                ],
              ),
            ],
          ).animate().fade(delay: 100.ms).moveX(begin: 10, end: 0),
        ),
      ),
      bottomNavigationBar: SafeArea(
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: sizer.w(16.5)),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              ReusableButton(
                onTap: () async {
                  if (_loginFormKey.currentState!.validate()) {
                    await controller.login(context);
                  }
                },
                text: L10n.tr.login,
                backgroundColor: AppColor.primaryColor2,
                textColor: AppColor.primaryColor1,
              ),
            ],
          ).animate().fade(delay: 100.ms).moveX(begin: 10, end: 0),
        ),
      ),
    );
  }
}
