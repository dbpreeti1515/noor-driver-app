import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:seer_app_driver_side/utils/components/appbar/simple_appbar.dart';
import 'package:seer_app_driver_side/utils/components/buttons/text_button.dart';
import 'package:seer_app_driver_side/utils/components/text/app_text.dart';
import 'package:seer_app_driver_side/utils/components/textfields/custome_textfield.dart';
import 'package:seer_app_driver_side/utils/constants/app_colors.dart';
import 'package:seer_app_driver_side/utils/constants/app_sizer.dart';
import 'package:seer_app_driver_side/utils/constants/app_svg.dart';
import 'package:seer_app_driver_side/core/l10n/l10n_service.dart';

import 'package:get/get.dart';
import '../../controller/help_support_controller.dart';

class HelpSupportScreen extends StatelessWidget {
  const HelpSupportScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final sizer = AppSizer(context);
    final HelpSupportController controller = Get.put(HelpSupportController());

    return Scaffold(
      backgroundColor: AppColor.primaryColor1,
      appBar: SimpleAppbar(
        title: L10n.tr.helpSupport,
        leadingIcon: Icon(Icons.arrow_back),
      ),
      body: SingleChildScrollView(
        child: Column(
          children: [
            SizedBox(height: sizer.h(19)),
            SvgPicture.asset(
              AppSvg.helpSupportImage,
              height: sizer.h(356),
              width: sizer.w(357),
            ),
            SizedBox(height: sizer.h(19)),
            MyMontserratText(
              text: L10n.tr.howCanWeHelpYou,
              fontSize: sizer.w(18),
              fontWeight: FontWeight.w700,
              color: AppColor.black,
              letterSpacing: 1,
            ),
            SizedBox(height: sizer.h(19)),
            Padding(
              padding: EdgeInsets.symmetric(horizontal: sizer.w(21)),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      SvgPicture.asset(
                        AppSvg.mailGreenIcon,
                        height: sizer.w(30),
                        width: sizer.w(21),
                      ),
                      SizedBox(width: sizer.w(9)),
                      MyMontserratText(
                        text: "support@gastaire.com",
                        fontSize: sizer.w(17),
                        fontWeight: FontWeight.w500,
                        color: AppColor.mainBlack,
                      ),
                    ],
                  ),
                  SizedBox(height: sizer.h(20)),
                  MyMontserratText(
                    text: L10n.tr.writeUs,
                    fontSize: sizer.w(16),
                    fontWeight: FontWeight.w600,
                    color: AppColor.textBlackColor,
                  ),
                  SizedBox(height: sizer.h(10)),
                  CustomTextField(
                    controller: controller.messageController,
                    hintText: L10n.tr.haveAnyQuery,
                    maxLines: 3,
                    keyboardType: TextInputType.multiline,
                    isNotesField: true,
                    fillColor: Colors.white,
                  ),
                  SizedBox(height: sizer.h(28)),

                  Obx(
                    () => ReusableButton(
                      onTap:
                          controller.isLoading.value
                              ? () {}
                              : () {
                                controller.submitHelpSupport(context);
                              },
                      height: sizer.h(56),
                      width: double.infinity,
                      text:
                          controller.isLoading.value
                              ? "Submitting..."
                              : L10n.tr.submit,
                      backgroundColor: AppColor.primaryColor2,
                      textColor: AppColor.primaryColor1,
                      isLoading: controller.isLoading.value,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
