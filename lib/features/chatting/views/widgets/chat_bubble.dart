import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:seer_app_driver_side/utils/components/text/app_text.dart';
import 'package:seer_app_driver_side/utils/constants/app_colors.dart';
import 'package:seer_app_driver_side/utils/constants/app_svg.dart';
import 'package:seer_app_driver_side/utils/constants/app_sizer.dart';

class ChatBubble extends StatelessWidget {
  final String message;
  final bool isSender;
  final String time;
  final String? senderName;
  final String? profileImage;

  const ChatBubble({
    required this.message,
    required this.isSender,
    required this.time,
    this.senderName,
    this.profileImage,
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    final sizer = AppSizer(context);

    if (isSender) {
      return Padding(
        padding: EdgeInsets.symmetric(vertical: sizer.h(10)),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.end,
          children: [
            Padding(
              padding: EdgeInsets.only(right: sizer.w(17)),
              child: MyMontserratText(
                text: 'You',
                fontSize: sizer.w(15),
                fontWeight: FontWeight.w500,
                color: AppColor.textGreyColor,
              ),
            ),
            Align(
              alignment: Alignment.centerRight,
              child: Container(
                padding: EdgeInsets.symmetric(
                  horizontal: sizer.w(17),
                  vertical: sizer.h(10),
                ),
                margin: EdgeInsets.symmetric(horizontal: sizer.w(17)),
                constraints: BoxConstraints(maxWidth: sizer.w(335)),
                decoration: BoxDecoration(
                  color: AppColor.greenText,
                  borderRadius: BorderRadius.only(
                    topLeft: Radius.circular(14),
                    bottomLeft: Radius.circular(14),
                    bottomRight: Radius.circular(14),
                  ),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.end,
                  children: [
                    MyMontserratText(
                      text: message,
                      fontSize: sizer.w(16),
                      fontWeight: FontWeight.w500,
                      color: Colors.white,
                      maxLines: 100,
                    ),
                    SizedBox(height: sizer.w(4)),
                    MyMontserratText(
                      text: time,
                      fontSize: sizer.w(13),
                      fontWeight: FontWeight.w500,
                      color: AppColor.chatSenderTimes,
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      );
    } else {
      return Padding(
        padding: EdgeInsets.symmetric(
          vertical: sizer.h(10),
          horizontal: sizer.w(17),
        ),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            CircleAvatar(
              backgroundColor: Colors.transparent,
              child:
                  profileImage != null
                      ? ClipOval(
                        child: Image.asset(profileImage!, fit: BoxFit.cover),
                      )
                      : SvgPicture.asset(
                        AppSvg.dummyNoProfile,
                        width: sizer.w(43),
                        height: sizer.w(43),
                      ),
            ),
            SizedBox(width: sizer.w(9)),
            Flexible(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  MyMontserratText(
                    text: senderName ?? 'Unknown',
                    fontSize: sizer.w(15),
                    fontWeight: FontWeight.w500,
                    color: AppColor.textGreyColor,
                  ),
                  Container(
                    padding: EdgeInsets.symmetric(
                      horizontal: sizer.w(17),
                      vertical: sizer.h(10),
                    ),
                    margin: EdgeInsets.only(top: sizer.h(5)),
                    decoration: BoxDecoration(
                      color: AppColor.chatContainer,
                      borderRadius: BorderRadius.only(
                        bottomLeft: Radius.circular(sizer.w(13)),
                      ),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.end,
                      children: [
                        MyMontserratText(
                          text: message,
                          fontSize: sizer.w(16),
                          fontWeight: FontWeight.w500,
                          color: Colors.black,
                          maxLines: 100,
                        ),
                        SizedBox(height: sizer.w(9)),
                        MyMontserratText(
                          text: time,
                          fontSize: sizer.w(13),
                          fontWeight: FontWeight.w500,
                          color: AppColor.chatTime,
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      );
    }
  }
}
