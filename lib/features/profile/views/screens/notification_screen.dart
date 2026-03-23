import 'dart:developer';

import 'package:flutter/material.dart';
import 'package:flutter_switch/flutter_switch.dart';
import 'package:get/get.dart';
import 'package:seer_app_driver_side/features/profile/controller/notifcation_screen_controller.dart';
import 'package:seer_app_driver_side/utils/components/appbar/simple_appbar.dart';
import 'package:seer_app_driver_side/utils/components/text/app_text.dart';
import 'package:seer_app_driver_side/utils/constants/app_colors.dart';
import 'package:seer_app_driver_side/core/l10n/l10n_service.dart';
import 'package:seer_app_driver_side/utils/constants/app_sizer.dart';

class NotificationScreen extends StatelessWidget {
  const NotificationScreen({super.key});

  @override
  Widget build(BuildContext context) {
    log("🔔 NotificationScreen: Building widget");
    final NotificationScreenController controller = Get.put(
      NotificationScreenController(),
    );
    final sizer = AppSizer(context);
    return Scaffold(
      backgroundColor: AppColor.primaryColor1,
      appBar: SimpleAppbar(
        title: L10n.tr.notification,
        leadingIcon: Icon(Icons.arrow_back),
      ),
      body: SingleChildScrollView(
        child: Column(
          children: [
            SizedBox(height: sizer.h(28)),

            Obx(
              () => Padding(
                padding: EdgeInsets.symmetric(
                  horizontal: sizer.w(21),
                  vertical: sizer.h(10),
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    MyMontserratText(
                      text: L10n.tr.allNotification,
                      fontSize: sizer.w(17),
                      fontWeight: FontWeight.w600,
                      color: AppColor.textBlackColor,
                    ),
                    FlutterSwitch(
                      padding: 1.5,
                      width: sizer.w(52),
                      height: sizer.w(30),
                      toggleSize: sizer.w(26),
                      value: controller.allNotification.value,
                      borderRadius: sizer.w(21),
                      activeColor: AppColor.primaryColor2,
                      inactiveColor: AppColor.textfieldColor,
                      toggleColor: AppColor.white,
                      onToggle: (value) {
                        controller.updateSettings(
                          allNotif: value,
                          chatNotif: controller.chatNotification.value,
                        );
                      },
                      showOnOff: false,
                    ),
                  ],
                ),
              ),
            ),

            Obx(
              () => Padding(
                padding: EdgeInsets.symmetric(
                  horizontal: sizer.w(21),
                  vertical: sizer.h(19),
                ),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          MyMontserratText(
                            text: L10n.tr.chatNotifications,
                            fontSize: sizer.w(17),
                            fontWeight: FontWeight.w600,
                            color: AppColor.textBlackColor,
                          ),
                          SizedBox(height: 4),
                          MyMontserratText(
                            text: L10n.tr.chatNotificationsDesc,
                            fontSize: sizer.w(13),
                            fontWeight: FontWeight.w500,
                            color: AppColor.textGreyColor,
                          ),
                        ],
                      ),
                    ),
                    FlutterSwitch(
                      padding: 1.5,
                      width: sizer.w(52),
                      height: sizer.w(30),
                      toggleSize: sizer.w(26),
                      value: controller.chatNotification.value,
                      borderRadius: sizer.w(21),
                      activeColor: AppColor.primaryColor2,
                      inactiveColor: AppColor.textfieldColor,
                      toggleColor: AppColor.white,
                      onToggle: (value) {
                        controller.updateSettings(
                          allNotif: controller.allNotification.value,
                          chatNotif: value,
                        );
                      },
                      showOnOff: false,
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
