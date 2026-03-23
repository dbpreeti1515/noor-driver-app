import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:seer_app_driver_side/utils/components/text/app_text.dart';
import 'package:seer_app_driver_side/utils/constants/app_colors.dart';
import 'package:seer_app_driver_side/utils/constants/app_sizer.dart';
import 'package:seer_app_driver_side/utils/constants/app_svg.dart';

class ChatTile extends StatelessWidget {
  final String name;
  final String message;
  final String time;
  final String imageUrl;
  final double? padding;
  final void Function() onTap;
  const ChatTile({
    super.key,
    required this.name,
    required this.message,
    required this.time,
    required this.imageUrl,
    required this.onTap,
    this.padding,
  });

  @override
  Widget build(BuildContext context) {
    final sizer = AppSizer(context);
    return GestureDetector(
      onTap: onTap,
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 8.0, vertical: 2.0),
        child: Card(
          color: AppColor.white,
          elevation: 0.5,
          child: Padding(
            padding: const EdgeInsets.all(4.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.end,
              mainAxisSize: MainAxisSize.min,
              children: [
                ListTile(
                  contentPadding: EdgeInsets.zero,
                  dense: true,
                  minLeadingWidth: 0,
                  horizontalTitleGap: sizer.w(1),
                  leading: CircleAvatar(
                    radius: sizer.w(40),
                    child: Container(
                      decoration: BoxDecoration(shape: BoxShape.circle),
                      clipBehavior: Clip.antiAlias,
                      child: Image.network(
                        imageUrl,
                        fit: BoxFit.cover,
                        height: sizer.w(50),
                      ),
                    ),
                  ),
                  title: MyMontserratText(
                    text: name,
                    fontSize: sizer.w(18),
                    color: AppColor.primaryBlack,
                    fontWeight: FontWeight.w500,
                    maxLines: 1,
                  ),
                  subtitle: MyMontserratText(
                    text: message,
                    fontSize: sizer.w(14),
                    color: AppColor.primaryDarkGrey,
                    fontWeight: FontWeight.w400,
                    maxLines: 1,
                  ),
                ),
                Row(
                  mainAxisAlignment: MainAxisAlignment.end,
                  children: [
                    MyMontserratText(
                      text: time,
                      fontSize: sizer.w(12),
                      color: AppColor.primaryBlack,
                      fontWeight: FontWeight.w400,
                      maxLines: 1,
                    ),
                    SizedBox(width: sizer.w(1)),
                    SvgPicture.asset(
                      AppSvg.msgSeen,
                      height: sizer.h(12),
                      width: sizer.w(35),
                      fit: BoxFit.scaleDown,
                      colorFilter: ColorFilter.mode(
                        AppColor.primaryBlack,
                        BlendMode.srcIn,
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
