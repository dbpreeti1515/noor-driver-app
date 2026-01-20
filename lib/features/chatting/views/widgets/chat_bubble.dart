import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:seer_app_driver_side/utils/components/text/app_text.dart';
import 'package:seer_app_driver_side/utils/constants/app_colors.dart';
import 'package:seer_app_driver_side/utils/constants/app_svg.dart';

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
    final width = MediaQuery.of(context).size.width;
    final height = MediaQuery.of(context).size.height;

    if (isSender) {
      return Padding(
        padding: EdgeInsets.symmetric(vertical: height * 0.01),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.end,
          children: [
            Padding(
              padding: EdgeInsets.only(right: width * 0.04),
              child: MyMontserratText(
                text: 'You',
                fontSize: width * 0.035,
                fontWeight: FontWeight.w500,
                color: AppColor.textGreyColor,
              ),
            ),
            Align(
              alignment: Alignment.centerRight,
              child: Container(
                padding: EdgeInsets.symmetric(
                  horizontal: width * 0.04,
                  vertical: height * 0.01,
                ),
                margin: EdgeInsets.symmetric(horizontal: width * 0.04),
                constraints: BoxConstraints(maxWidth: width * 0.78),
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
                      fontSize: width * 0.037,
                      fontWeight: FontWeight.w500,
                      color: Colors.white,
                      maxLines: 100,
                    ),
                    SizedBox(height: width * .01),
                    MyMontserratText(
                      text: time,
                      fontSize: width * 0.03,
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
          vertical: height * 0.01,
          horizontal: width * 0.04,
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
                        width: width * 0.1,
                        height: width * 0.1,
                      ),
            ),
            SizedBox(width: width * 0.02),
            Flexible(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  MyMontserratText(
                    text: senderName ?? 'Unknown',
                    fontSize: width * 0.035,
                    fontWeight: FontWeight.w500,
                    color: AppColor.textGreyColor,
                  ),
                  Container(
                    padding: EdgeInsets.symmetric(
                      horizontal: width * 0.04,
                      vertical: height * 0.01,
                    ),
                    margin: EdgeInsets.only(top: height * 0.005),
                    decoration: BoxDecoration(
                      color: AppColor.chatContainer,
                      borderRadius: BorderRadius.only(
                        bottomLeft: Radius.circular(width * 0.03),
                      ),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.end,
                      children: [
                        MyMontserratText(
                          text: message,
                          fontSize: width * 0.037,
                          fontWeight: FontWeight.w500,
                          color: Colors.black,
                          maxLines: 100,
                        ),
                        SizedBox(height: width * .02),
                        MyMontserratText(
                          text: time,
                          fontSize: width * 0.03,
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
