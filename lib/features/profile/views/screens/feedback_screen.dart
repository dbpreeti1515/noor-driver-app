import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:seer_app_driver_side/features/profile/controller/feedback_screen_controller.dart';
import 'package:seer_app_driver_side/utils/components/appbar/simple_appbar.dart';
import 'package:seer_app_driver_side/utils/components/buttons/text_button.dart';
import 'package:seer_app_driver_side/utils/components/text/app_text.dart';
import 'package:seer_app_driver_side/utils/components/textfields/customeTextField.dart';
import 'package:seer_app_driver_side/utils/constants/app_colors.dart';
import 'package:get/get.dart';
import 'package:seer_app_driver_side/core/l10n/l10n_service.dart';
import 'package:seer_app_driver_side/utils/constants/app_sizer.dart';

class FeedbackScreen extends StatelessWidget {
  FeedbackScreen({super.key});
  final FeedbackScreenController controller = Get.put(
    FeedbackScreenController(),
  );

  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.sizeOf(context).width;
    final height = MediaQuery.sizeOf(context).height;
    final sizer = AppSizer(context);
    return Scaffold(
      appBar: SimpleAppbar(
        title: L10n.tr.feedback,

        leadingIcon: Icon(Icons.arrow_back),
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: EdgeInsets.symmetric(
            horizontal: width * 0.05,
            vertical: height * 0.01,
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              MyMontserratText(
                text: L10n.tr.q1Satisfied,
                fontSize: sizer.w(16),
                fontWeight: FontWeight.w600,
                color: AppColor.textBlackColor,
              ),
              SizedBox(height: height * 0.01),
              Obx(
                () => Row(
                  children: List.generate(5, (index) {
                    int value = index + 1;
                    return GestureDetector(
                      onTap: () => controller.q1Rating.value = value,
                      child: Container(
                        margin: EdgeInsets.symmetric(horizontal: width * 0.03),
                        padding: EdgeInsets.all(16),
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          color:
                              controller.q1Rating.value == value
                                  ? Colors.green
                                  : Colors.white,
                          border: Border.all(color: AppColor.textfieldColor),
                        ),
                        child: MyMontserratText(
                          text: "$value",
                          fontSize: width * 0.04,
                          fontWeight: FontWeight.w600,
                          color:
                              controller.q1Rating.value == value
                                  ? AppColor.white
                                  : AppColor.textBlackColor,
                        ),
                      ),
                    );
                  }),
                ),
              ),
              SizedBox(height: sizer.h(20)),
              MyMontserratText(
                text: L10n.tr.q2ChatHelpful,
                fontSize: sizer.w(16),
                fontWeight: FontWeight.w600,
                color: AppColor.textBlackColor,
              ),
              SizedBox(height: height * 0.01),
              Obx(
                () => Row(
                  children: [
                    ElevatedButton(
                      onPressed: () => controller.chatHelpful.value = true,
                      style: ElevatedButton.styleFrom(
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(5),
                          side: BorderSide(color: AppColor.textfieldColor),
                        ),
                        padding: EdgeInsets.symmetric(
                          horizontal: width * 0.02,
                          vertical: height * 0.01,
                        ),
                        backgroundColor:
                            controller.chatHelpful.value == true
                                ? Colors.green
                                : Colors.white,
                      ),
                      child: MyMontserratText(
                        text: L10n.tr.yes,
                        fontSize: width * 0.04,
                        fontWeight: FontWeight.w500,
                        color:
                            controller.chatHelpful.value == true
                                ? AppColor.white
                                : AppColor.textBlackColor,
                      ),
                    ),
                    SizedBox(width: width * 0.02),
                    ElevatedButton(
                      onPressed: () => controller.chatHelpful.value = false,
                      style: ElevatedButton.styleFrom(
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(5),
                          side: BorderSide(color: AppColor.textfieldColor),
                        ),
                        padding: EdgeInsets.symmetric(
                          horizontal: width * 0.02,
                          vertical: height * 0.01,
                        ),
                        backgroundColor:
                            controller.chatHelpful.value == false
                                ? Colors.green
                                : Colors.white,
                      ),
                      child: MyMontserratText(
                        text: L10n.tr.no,
                        fontSize: width * 0.04,
                        fontWeight: FontWeight.w500,
                        color:
                            controller.chatHelpful.value == false
                                ? AppColor.white
                                : AppColor.textBlackColor,
                      ),
                    ),
                  ],
                ),
              ),
              SizedBox(height: sizer.h(20)),

              /// Q3
              MyMontserratText(
                text: L10n.tr.q3AddedFeatures,
                fontSize: sizer.w(16),
                fontWeight: FontWeight.w600,
                color: AppColor.textBlackColor,
              ),
              SizedBox(height: height * 0.01),
              CustomTextField(
                controller: controller.q3FeaturesController,
                maxLines: 6,
                hintText: "Input should accept up to 500 characters",
                isNotesField: true,
              ),

              SizedBox(height: sizer.h(20)),

              /// Q4
              MyMontserratText(
                text: L10n.tr.q4NavigateApp,
                fontSize: sizer.w(16),
                fontWeight: FontWeight.w600,
                color: AppColor.textBlackColor,
              ),
              SizedBox(height: height * 0.01),
              Obx(
                () => Row(
                  children: List.generate(5, (index) {
                    int value = index + 1;
                    return GestureDetector(
                      onTap: () => controller.q4Rating.value = value,
                      child: Container(
                        margin: EdgeInsets.symmetric(horizontal: width * 0.03),
                        padding: EdgeInsets.all(16),
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          color:
                              controller.q4Rating.value == value
                                  ? Colors.green
                                  : Colors.white,
                          border: Border.all(color: AppColor.textfieldColor),
                        ),
                        child: MyMontserratText(
                          text: "$value",
                          fontSize: width * 0.04,
                          fontWeight: FontWeight.w600,
                          color:
                              controller.q4Rating.value == value
                                  ? AppColor.white
                                  : AppColor.textBlackColor,
                        ),
                      ),
                    );
                  }),
                ),
              ),
              SizedBox(height: sizer.h(20)),

              /// Q5
              MyMontserratText(
                text: L10n.tr.q5Comments,
                fontSize: sizer.w(16),
                fontWeight: FontWeight.w600,
                color: AppColor.textBlackColor,
              ),
              SizedBox(height: height * 0.01),
              CustomTextField(
                controller: controller.q5CommentsController,
                maxLines: 4,
                hintText: "Input should accept up to 500 characters",
                isNotesField: true,
              ),
              SizedBox(height: height * 0.025),
              ReusableButton(
                onTap: () {
                  context.pop();
                },
                text: L10n.tr.submit,
                backgroundColor: AppColor.greenText,
                textColor: AppColor.white,
              ),
              SizedBox(height: height * 0.05),
            ],
          ),
        ),
      ),
      // bottomNavigationBar: Padding(
      //   padding: EdgeInsets.symmetric(
      //     vertical: height * 0.05,
      //     horizontal: width * 0.05,
      //   ),
      // child: ReusableButton(
      //   onTap: () {},
      //   text: 'Submit',
      //   backgroundColor: AppColor.greenText,
      //   textColor: AppColor.white,
      // ),
      // ),
    );
  }
}
