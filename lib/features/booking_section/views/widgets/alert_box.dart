import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:go_router/go_router.dart';
import 'package:seer_app_driver_side/features/booking_section/controllers/booking_detail_controller.dart';
import 'package:seer_app_driver_side/utils/components/textfields/custome_textfield.dart';
import '../../../../core/l10n/l10n_service.dart';
import '../../../../utils/components/buttons/text_button.dart';
import '../../../../utils/components/text/app_text.dart';
import '../../../../utils/constants/app_colors.dart';
import '../../../../utils/constants/app_sizer.dart';

Widget alertBox(BuildContext context) {
  final sizer = AppSizer(context);
  final controller = Get.find<BookingDetailController>();

  return AlertDialog(
    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
    backgroundColor: AppColor.white,
    insetPadding: EdgeInsets.symmetric(horizontal: sizer.w(20)),
    title: Center(
      child: MyMontserratText(
        text: "Cancel the Job",
        color: AppColor.redIcon,
        fontSize: sizer.w(22),
        fontWeight: FontWeight.w700,
      ),
    ),
    content: SingleChildScrollView(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          MyMontserratText(
            text:
                "Select the type of emergency you're facing. Our team will be notified immediately and provide assistance.",
            color: AppColor.primaryDarkGrey,
            fontSize: sizer.w(14),
            fontWeight: FontWeight.w400,
            maxLines: 4,
            textAlign: TextAlign.center,
          ),
          SizedBox(height: sizer.h(10)),
          Obx(
            () => Column(
              children:
                  controller.reasons.map((reason) {
                    return InkWell(
                      onTap: () => controller.selectReason(reason),
                      child: Padding(
                        padding: EdgeInsets.symmetric(vertical: sizer.h(2)),
                        child: Row(
                          children: [
                            SizedBox(
                              height: sizer.h(32),
                              width: sizer.w(32),
                              child: Radio<String>(
                                value: reason,
                                groupValue: controller.selectedReason.value,
                                onChanged: (value) {
                                  if (value != null) {
                                    controller.selectReason(value);
                                  }
                                },
                                activeColor: AppColor.primaryColor2,
                                fillColor: WidgetStateProperty.resolveWith((
                                  states,
                                ) {
                                  if (states.contains(WidgetState.selected)) {
                                    return AppColor.primaryColor2;
                                  }
                                  return AppColor.primaryDarkGrey;
                                }),
                                visualDensity: const VisualDensity(
                                  horizontal: -4,
                                  vertical: -4,
                                ),
                              ),
                            ),
                            SizedBox(width: sizer.w(4)),
                            Expanded(
                              child: MyMontserratText(
                                text: reason,
                                color: AppColor.primaryDarkGrey,
                                fontSize: sizer.w(15),
                                fontWeight: FontWeight.w400,
                              ),
                            ),
                          ],
                        ),
                      ),
                    );
                  }).toList(),
            ),
          ),
          SizedBox(height: sizer.h(16)),
          CustomTextField(
            hintText: "Additional Comment",
            maxLines: 3,
            // minLines: 3,
            controller: controller.commentController,
          ),
          SizedBox(height: sizer.h(24)),
          Row(
            children: [
              Expanded(
                child: ReusableButton(
                  onTap: () {
                    context.pop();
                  },
                  text: L10n.tr.cancel,
                  backgroundColor: AppColor.white,
                  textColor: AppColor.primaryColor2,
                  borderSide: BorderSide(color: AppColor.primaryColor2),
                ),
              ),
              SizedBox(width: sizer.w(16)),
              Expanded(
                child: ReusableButton(
                  onTap: () {
                    context.pop();
                  },
                  text: L10n.tr.submit,
                  backgroundColor: AppColor.primaryColor2,
                  textColor: AppColor.white,
                ),
              ),
            ],
          ),
        ],
      ),
    ),
  );
}
