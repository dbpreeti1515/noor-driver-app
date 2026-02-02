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

import '../../../../utils/components/textfields/phone_field.dart';
import '../../../../utils/constants/app_images.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen>
    with SingleTickerProviderStateMixin {
  LoginController get controller {
    if (!Get.isRegistered<LoginController>()) {
      Get.put(LoginController(), permanent: true);
    }
    return Get.find<LoginController>();
  }

  final _formKey = GlobalKey<FormState>();
  late AnimationController _animationController;
  late Animation<Offset> _leadingSlideAnimation;
  late Animation<Offset> _trailingSlideAnimation;

  @override
  void initState() {
    super.initState();
    _animationController = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 2),
    );

    _leadingSlideAnimation = Tween<Offset>(
      begin: const Offset(-1.0, 0.0),
      end: Offset.zero,
    ).animate(
      CurvedAnimation(parent: _animationController, curve: Curves.easeOutBack),
    );

    _trailingSlideAnimation = Tween<Offset>(
      begin: const Offset(3.5, 0.0),
      end: Offset.zero,
    ).animate(
      CurvedAnimation(parent: _animationController, curve: Curves.easeOutBack),
    );

    _animationController.forward();
  }

  @override
  void dispose() {
    _animationController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final sizer = AppSizer(context);

    //-----------this line for an appbar colour----------------
    SystemChrome.setSystemUIOverlayStyle(
      const SystemUiOverlayStyle(
        statusBarColor: Colors.transparent,
        statusBarIconBrightness: Brightness.dark,
        statusBarBrightness: Brightness.light,
      ),
    );
    return Scaffold(
      backgroundColor: AppColor.primaryColor1,
      body: Padding(
        padding: EdgeInsets.symmetric(
          horizontal: sizer.w(21),
          vertical: sizer.h(10),
        ),
        child: SingleChildScrollView(
          child: Form(
            key: _formKey,
            child: SafeArea(
              child: Column(
                // crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  SizedBox(height: sizer.h(30)),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.start,
                    crossAxisAlignment: CrossAxisAlignment.end,
                    children: [
                      SlideTransition(
                        position: _leadingSlideAnimation,
                        child: Image.asset(
                          AppImages.logo,
                          height: sizer.h(60),
                          width: sizer.w(213),
                          fit: BoxFit.contain,
                        ),
                      ),
                      SlideTransition(
                        position: _trailingSlideAnimation,
                        child: Image.asset(
                          AppImages.tackWithoutLogo,
                          height: sizer.h(50),
                          width: sizer.w(60),
                          fit: BoxFit.contain,
                        ),
                      ),
                    ],
                  ),
                  SizedBox(height: sizer.h(30)),
                  Row(
                    children: [
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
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
                        ],
                      ),
                    ],
                  ),
                  SizedBox(height: sizer.h(30)),
                  PhoneInputField(controller: controller.phoneNumber),
                  // CustomTextField(
                  //   labalText: L10n.tr.phoneNumber,
                  //   labalSize: sizer.w(16),
                  //   labalFontWeight: FontWeight.w600,
                  //   controller: controller.phoneNumber,
                  //   hintText: L10n.tr.enterYourPhoneNumber,
                  //   borderRadius: sizer.w(12),
                  //   prefixIcon: SvgPicture.asset(
                  //     AppSvg.call,
                  //     height: sizer.h(28),
                  //     width: sizer.w(4),
                  //     fit: BoxFit.scaleDown,
                  //   ),
                  //   fillColor: Colors.white,
                  //   validator: Validator.validateContactNo,
                  // ),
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
                        height: sizer.h(28),
                        width: sizer.w(4),
                        fit: BoxFit.scaleDown,
                      ),
                      suffixIcon: GestureDetector(
                        onTap: controller.togglePasswordVisibility,
                        child: Icon(
                          controller.isObscure.value
                              ? Icons.visibility_off_rounded
                              : Icons.visibility_rounded,
                          color: AppColor.textGreyColor,
                          size: sizer.w(28),
                        ),
                      ),
                      fillColor: Colors.white,
                    ),
                  ),
                  SizedBox(height: sizer.h(10)),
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
                        fontSize: sizer.w(15),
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
          horizontal: sizer.w(21),
          vertical: sizer.h(45),
        ),
        child: SafeArea(
          child: ReusableButton(
            onTap: () async {
              if (_formKey.currentState?.validate() ?? false) {
                final success = await controller.login(context);
                if (success) {
                  context.go(AppRoutes.enableLocation);
                }
              }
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
