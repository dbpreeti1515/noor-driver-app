import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:get/get.dart';
import 'package:seer_app_driver_side/features/chatting/controller/chatting_details_controller.dart';
import 'package:seer_app_driver_side/features/chatting/views/widgets/chat_bubble.dart';
import 'package:seer_app_driver_side/utils/components/appbar/simple_appbar.dart';
import 'package:seer_app_driver_side/utils/constants/app_colors.dart';
import 'package:seer_app_driver_side/utils/constants/app_images.dart';
import 'package:seer_app_driver_side/utils/constants/app_svg.dart';
import 'package:seer_app_driver_side/core/l10n/l10n_service.dart';
import 'package:seer_app_driver_side/utils/constants/app_sizer.dart';

class ChatDetailsScreen extends StatelessWidget {
  ChatDetailsScreen({super.key});
  final controller = Get.put(ChattingDetailsController());
  final textController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    AppSizer(context);
    final width = AppSizer.width;
    final height = AppSizer.height;

    return Scaffold(
      backgroundColor: AppColor.bgColor,
      resizeToAvoidBottomInset: true,
      appBar: SimpleAppbar(
        title: 'Cameron Williamson',
        leadingIcon: SvgPicture.asset(AppSvg.backbutton),
        profileIcon: CircleAvatar(
          radius: width * 0.05,
          backgroundImage: AssetImage(AppImages.profileDummy),
        ),
      ),
      body: Stack(
        children: [
          SingleChildScrollView(
            reverse: true,
            padding: EdgeInsets.only(top: height * 0.01),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                ChatBubble(
                  message:
                      "Hi, I’ve booked a delivery for my furniture from my home to the office. Can you confirm when you’ll be arriving?",
                  isSender: true,
                  time: "Friday 5:50pm",
                ),
                ChatBubble(
                  message:
                      "Hello! Sure! I’ve received your delivery request. I’ll be arriving at your location in about 30 minutes.",
                  isSender: false,
                  senderName: "Cameron Williamson",
                  profileImage: AppImages.profileDummy,
                  time: "Friday 5:55pm",
                ),
                ChatBubble(
                  message:
                      "Great! Can you please ensure the items are packed carefully? One of them is fragile.",
                  isSender: true,
                  time: "Friday 5:50pm",
                ),
                ChatBubble(
                  message:
                      "Of course, I will handle everything with care. I’ll check the fragile items and make sure they’re packed",
                  isSender: false,
                  senderName: "Cameron Williamson",
                  profileImage: AppImages.profileDummy,
                  time: "Friday 5:55pm",
                ),
                ChatBubble(
                  message:
                      "Thank you! Also, the pickup address is 416 Maple St., and the drop-off is at 221 Oak St., right?",
                  isSender: true,
                  time: "Friday 5:50pm",
                ),
                SizedBox(height: height * .1),
              ],
            ),
          ),
          Align(
            alignment: Alignment.bottomCenter,
            child: SafeArea(
              child: Container(
                decoration: BoxDecoration(
                  color: AppColor.white,
                  borderRadius: BorderRadius.only(
                    topLeft: Radius.circular(width * 0.03),
                    topRight: Radius.circular(width * 0.03),
                  ),
                  boxShadow: [
                    BoxShadow(
                      color: AppColor.sheltenGrey,
                      blurRadius: 6,
                      offset: Offset(0, 3),
                    ),
                  ],
                ),
                padding: EdgeInsets.symmetric(
                  horizontal: width * 0.04,
                  vertical: height * 0.015,
                ),
                child: SafeArea(
                  child: Row(
                    children: [
                      Expanded(
                        child: Container(
                          padding: EdgeInsets.symmetric(
                            horizontal: width * 0.04,
                          ),
                          decoration: BoxDecoration(
                            color: AppColor.textfieldColor.withAlpha(
                              (.1 * 255).round(),
                            ),
                            borderRadius: BorderRadius.circular(width * 0.03),
                            border: Border.all(
                              width: width * .0002,
                              color: AppColor.textBlackColor,
                            ),
                          ),
                          child: TextField(
                            controller: textController,
                            style: TextStyle(
                              fontSize: width * 0.035,
                              color: AppColor.textBlackColor,
                            ),
                            decoration: InputDecoration(
                              hintText: L10n.tr.writeYourMessageHere,
                              border: InputBorder.none,
                              hintStyle: TextStyle(
                                color: AppColor.textGreyColor,
                                fontSize: width * 0.035,
                              ),
                            ),
                            cursorColor: AppColor.greenText,
                          ),
                        ),
                      ),
                      SizedBox(width: width * 0.03),
                      GestureDetector(
                        onTap: () {
                          textController.clear();
                        },
                        child: CircleAvatar(
                          backgroundColor: AppColor.greenText,
                          radius: width * 0.06,
                          child: Icon(
                            Icons.send,
                            color: Colors.white,
                            size: 20,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
