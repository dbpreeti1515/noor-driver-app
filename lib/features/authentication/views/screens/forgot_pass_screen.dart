import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:get/get.dart';
import 'package:go_router/go_router.dart';
import 'package:seer_app_driver_side/features/authentication/controller/forgot_password_controller.dart';
import 'package:seer_app_driver_side/utils/components/buttons/text_button.dart';
import 'package:seer_app_driver_side/utils/components/text/app_text.dart';
import 'package:seer_app_driver_side/utils/components/textfields/customeTextField.dart';
import 'package:seer_app_driver_side/utils/constants/app_colors.dart';
import 'package:seer_app_driver_side/utils/constants/app_svg.dart';
import 'package:seer_app_driver_side/core/l10n/l10n_service.dart';
import 'package:seer_app_driver_side/utils/constants/app_sizer.dart';
import 'package:seer_app_driver_side/utils/routes/route_constant.dart';
import 'package:seer_app_driver_side/utils/validators/validators.dart';

class ForgotPassScreen extends StatelessWidget {
  final String origin;
  ForgotPassScreen({super.key, required this.origin});

  final ForgotPasswordController controller = Get.put(
    ForgotPasswordController(),
  );

  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.sizeOf(context).width;
    final height = MediaQuery.sizeOf(context).height;
    final sizer = AppSizer(context);
    return Scaffold(
      backgroundColor: AppColor.primaryColor1,
      body: Padding(
        padding: EdgeInsets.symmetric(
          horizontal: width * 0.05,
          vertical: height * 0.01,
        ),
        child: SingleChildScrollView(
          child: Form(
            key: controller.formKey,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                SizedBox(height: height * 0.08),
                GestureDetector(
                  onTap: () {
                    context.pop();
                  },
                  child: SvgPicture.asset(
                    AppSvg.backbutton,
                    height: height * 0.013,
                    width: width * 0.014,
                  ),
                ),
                SizedBox(height: height * 0.02),
                MyMontserratText(
                  text: L10n.tr.forgotYourPass,
                  fontSize: sizer.w(24),
                  fontWeight: FontWeight.w700,
                  color: AppColor.primaryColor2,
                ),
                SizedBox(height: height * 0.005),
                MyMontserratText(
                  text: L10n.tr.forgetDescription,
                  fontSize: sizer.w(15),
                  maxLines: 5,
                  fontWeight: FontWeight.w500,
                  color: AppColor.textGreyColor,
                ),
                SizedBox(height: sizer.h(20)),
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
              ],
            ),
          ),
        ),
      ),
      bottomNavigationBar: Padding(
        padding: EdgeInsets.symmetric(
          horizontal: width * 0.05,
          vertical: height * 0.09,
        ),
        child: ReusableButton(
          onTap: () {
            // if (controller.formKey.currentState!.validate()) {
            // }
            context.pushNamed(
              RouteConstants.forgetOtpVerification,
              extra: origin,
            );
          },

          text: L10n.tr.getOtp,
          backgroundColor: AppColor.primaryColor2,
          textColor: AppColor.primaryColor1,
        ),
      ),
    );
  }
}
