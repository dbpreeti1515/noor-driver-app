import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:seer_app_driver_side/utils/components/text/app_text.dart';
import 'package:seer_app_driver_side/utils/constants/app_colors.dart';
import 'package:seer_app_driver_side/utils/constants/app_sizer.dart';

class SimpleAppbar extends StatelessWidget implements PreferredSizeWidget {
  final String title;
  final Widget? leadingIcon;
  final Widget? profileIcon;
  final Widget? trailingIcon;
  final double? leadingWidth;
  final bool? centerTitle;
  final bool? automaticallyImplyLeading;
  final Function()? profileTap;
  final Function()? trailingTap;

  const SimpleAppbar({
    super.key,
    required this.title,
    this.leadingIcon,
    this.leadingWidth,
    this.centerTitle,
    this.automaticallyImplyLeading,
    this.profileIcon,
    this.profileTap,
    this.trailingIcon,
    this.trailingTap,
  });

  @override
  Widget build(BuildContext context) {
    var mq = MediaQuery.of(context).size;
    final sizer = AppSizer(context);
    return AppBar(
      backgroundColor: AppColor.white,
      leadingWidth: leadingWidth ?? mq.width * .03,
      toolbarHeight: mq.height * .09,
      automaticallyImplyLeading: automaticallyImplyLeading ?? false,
      scrolledUnderElevation: 0.0,
      centerTitle: centerTitle ?? false,
      title: Row(
        children: [
          leadingIcon != null
              ? InkWell(
                onTap: () {
                  context.pop();
                },
                child: leadingIcon,
              )
              : SizedBox.shrink(),
          SizedBox(width: sizer.w(16)),
          profileIcon != null
              ? InkWell(onTap: profileTap, child: profileIcon)
              : SizedBox.shrink(),
          profileIcon != null
              ? SizedBox(width: sizer.w(16))
              : SizedBox.shrink(),
          MyMontserratText(
            text: title.toString(),
            color: AppColor.textBlackColor,
            fontSize: sizer.w(20),
            fontWeight: FontWeight.w600,
          ),
        ],
      ),
      elevation: 1,
      actions: [
        trailingIcon != null
            ? Padding(
              padding: EdgeInsets.all(sizer.w(20)),
              child: InkWell(onTap: trailingTap, child: trailingIcon),
            )
            : SizedBox.shrink(),
      ],
      shadowColor: AppColor.borderColor,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.only(
          bottomLeft: Radius.circular(sizer.w(30)),
          bottomRight: Radius.circular(sizer.w(30)),
        ),
      ),
    );
  }

  @override
  Size get preferredSize {
    final height =
        MediaQueryData.fromView(
          WidgetsBinding.instance.platformDispatcher.views.first,
        ).size.height;

    return Size.fromHeight(height * 0.08);
  }
}
