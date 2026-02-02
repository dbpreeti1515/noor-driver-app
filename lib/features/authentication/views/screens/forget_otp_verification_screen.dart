import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:get/get.dart';
import 'package:go_router/go_router.dart';
import 'package:pin_code_fields/pin_code_fields.dart';
import 'package:seer_app_driver_side/features/authentication/controller/forget_otp_controller.dart';
import 'package:seer_app_driver_side/utils/components/buttons/text_button.dart';
import 'package:seer_app_driver_side/utils/components/text/app_text.dart';
import 'package:seer_app_driver_side/utils/constants/app_colors.dart';
import 'package:seer_app_driver_side/utils/constants/app_svg.dart';
import 'package:seer_app_driver_side/core/l10n/l10n_service.dart';
import 'package:seer_app_driver_side/utils/routes/route_constant.dart';
import 'package:seer_app_driver_side/utils/validators/validators.dart';
import 'package:seer_app_driver_side/utils/constants/app_sizer.dart';

class ForgetOtpVerificationScreen extends StatelessWidget {
  final String origin;
  final String phoneNumber;
  ForgetOtpVerificationScreen({
    super.key,
    required this.origin,
    required this.phoneNumber,
  });

  ForgetOtpController get controller {
    if (!Get.isRegistered<ForgetOtpController>()) {
      Get.put(ForgetOtpController(), permanent: true);
    }
    return Get.find<ForgetOtpController>();
  }

  @override
  Widget build(BuildContext context) {
    final sizer = AppSizer(context);
    return Scaffold(
      backgroundColor: AppColor.primaryColor1,
      body: Padding(
        padding: EdgeInsets.symmetric(
          horizontal: sizer.w(21),
          vertical: sizer.h(10),
        ),
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              SizedBox(height: sizer.h(80)),
              Row(
                children: [
                  GestureDetector(
                    onTap: () {
                      context.pop();
                    },
                    child: SvgPicture.asset(
                      AppSvg.backbutton,
                      height: sizer.h(12),
                      width: sizer.w(6),
                    ),
                  ),
                ],
              ),
              SizedBox(height: sizer.h(20)),
              MyMontserratText(
                text: L10n.tr.forgotOtpVerification,
                fontSize: sizer.w(26),
                fontWeight: FontWeight.w700,
                color: AppColor.primaryColor2,
              ),
              SizedBox(height: sizer.h(10)),
              MyMontserratText(
                text: L10n.tr.forgotOtpDescription,
                fontSize: sizer.w(15),
                maxLines: 5,
                fontWeight: FontWeight.w500,
                color: AppColor.textGreyColor,
              ),
              SizedBox(height: sizer.h(30)),
              Obx(
                () => PinCodeTextField(
                  hintCharacter: '_',
                  appContext: context,
                  length: 4,
                  controller: controller.otpController,
                  onChanged: (value) {
                    if (controller.hasError.value) {
                      controller.hasError.value = false;
                    }
                  },
                  keyboardType: TextInputType.number,
                  textStyle: TextStyle(
                    color: AppColor.textBlackColor,
                    fontSize: sizer.w(21),
                    fontWeight: FontWeight.w600,
                  ),
                  errorTextSpace: sizer.h(40),
                  errorTextMargin: EdgeInsets.only(top: sizer.h(10)),
                  pinTheme: PinTheme(
                    shape: PinCodeFieldShape.box,
                    borderRadius: BorderRadius.circular(sizer.w(8)),
                    fieldHeight: sizer.w(65),
                    fieldWidth: sizer.w(73),
                    activeFillColor: AppColor.textfieldColor2,
                    inactiveFillColor: AppColor.textfieldColor2,
                    selectedFillColor: AppColor.textfieldColor2,
                    // Underline via box shadow trick
                    activeColor:
                        controller.hasError.value
                            ? Colors.red
                            : AppColor.textfieldColor,
                    inactiveColor:
                        controller.hasError.value
                            ? Colors.red
                            : AppColor.textfieldColor,
                    selectedColor:
                        controller.hasError.value
                            ? Colors.red
                            : AppColor.textfieldColor,
                  ),
                  cursorColor: AppColor.textBlackColor,
                  enableActiveFill: true,
                  animationType: AnimationType.fade,
                  validator: Validator.validateOtp,
                ),
              ),

              Center(
                child: Obx(() {
                  return MyMontserratText(
                    textAlign: TextAlign.center,
                    text:
                        controller.countdown.value > 0
                            ? "${L10n.tr.resendCodeIn}${controller.countdown.value} ${L10n.tr.seconds}"
                            : '',
                    fontWeight: FontWeight.w500,
                    color: AppColor.textGreyColor,
                    fontSize: sizer.w(16),
                  );
                }),
              ),
              Center(
                child: Obx(() {
                  return GestureDetector(
                    onTap:
                        controller.countdown.value > 0
                            ? null
                            : () async {
                              controller.startTimer();
                              await controller.resendOTP(context, phoneNumber);
                            },
                    child: MyMontserratText(
                      textAlign: TextAlign.center,
                      text: L10n.tr.resendOtp,
                      fontWeight: FontWeight.w600,
                      color:
                          controller.countdown.value > 0
                              ? AppColor.textGreyColor
                              : AppColor.primaryColor2,
                      fontSize: sizer.w(16),
                    ),
                  );
                }),
              ),
            ],
          ),
        ),
      ),
      bottomNavigationBar: Padding(
        padding: EdgeInsets.symmetric(
          horizontal: sizer.w(21),
          vertical: sizer.h(85),
        ),
        child: ReusableButton(
          onTap: () async {
            final success = await controller.verifyOtp(context, phoneNumber);
            if (success) {
              context.goNamed(
                RouteConstants.createPassword,
                extra: {'origin': origin, 'phoneNumber': phoneNumber},
              );
            }
          },

          text: L10n.tr.verifyOtp,
          backgroundColor: AppColor.primaryColor2,
          textColor: AppColor.primaryColor1,
        ),
      ),
    );
  }
}
