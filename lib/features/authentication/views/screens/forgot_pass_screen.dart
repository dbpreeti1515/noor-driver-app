import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:get/get.dart';
import 'package:go_router/go_router.dart';
import 'package:seer_app_driver_side/features/authentication/controller/forgot_password_controller.dart';
import 'package:seer_app_driver_side/utils/components/buttons/text_button.dart';
import 'package:seer_app_driver_side/utils/components/text/app_text.dart';
import 'package:seer_app_driver_side/utils/constants/app_colors.dart';
import 'package:seer_app_driver_side/utils/constants/app_svg.dart';
import 'package:seer_app_driver_side/core/l10n/l10n_service.dart';
import 'package:seer_app_driver_side/utils/constants/app_sizer.dart';
import 'package:seer_app_driver_side/utils/routes/route_constant.dart';

import '../../../../utils/components/textfields/phone_field.dart';

class ForgotPassScreen extends StatelessWidget {
  final String origin;
  ForgotPassScreen({super.key, required this.origin});

  ForgotPasswordController get controller {
    if (!Get.isRegistered<ForgotPasswordController>()) {
      Get.put(ForgotPasswordController(), permanent: true);
    }
    return Get.find<ForgotPasswordController>();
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
          child: Form(
            key: controller.formKey,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                SizedBox(height: sizer.h(80)),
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
                SizedBox(height: sizer.h(20)),
                MyMontserratText(
                  text: L10n.tr.forgotYourPass,
                  fontSize: sizer.w(24),
                  fontWeight: FontWeight.w700,
                  color: AppColor.primaryColor2,
                ),
                SizedBox(height: sizer.h(5)),
                MyMontserratText(
                  text: L10n.tr.forgetDescription,
                  fontSize: sizer.w(15),
                  maxLines: 5,
                  fontWeight: FontWeight.w500,
                  color: AppColor.textGreyColor,
                ),
                SizedBox(height: sizer.h(20)),
                PhoneInputField(controller: controller.phoneNumberController),
                // CustomTextField(
                //   labalText: L10n.tr.phoneNumber,
                //   labalSize: sizer.w(16),
                //   labalFontWeight: FontWeight.w600,
                //   controller: controller.phoneNumberController,
                //   hintText: L10n.tr.phoneNumber,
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
              ],
            ),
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
            final success = await controller.sendOtp(context);
            if (success) {
              context.pushNamed(
                RouteConstants.forgetOtpVerification,
                extra: {
                  'origin': origin,
                  'phoneNumber':
                      '+${controller.phoneNumberController.value.countryCode}${controller.phoneNumberController.value.nsn}',
                },
              );
            }
          },
          text: L10n.tr.getOtp,
          backgroundColor: AppColor.primaryColor2,
          textColor: AppColor.primaryColor1,
        ),
      ),
    );
  }
}
