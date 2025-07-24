import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:go_router/go_router.dart';
import 'package:seer_app_driver_side/utils/components/text/app_text.dart';
import 'package:seer_app_driver_side/utils/constants/app_colors.dart';
import 'package:seer_app_driver_side/utils/constants/app_images.dart';
import 'package:seer_app_driver_side/utils/constants/app_svg.dart';
import 'package:seer_app_driver_side/utils/routes/route_constant.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.sizeOf(context).width;
    final height = MediaQuery.sizeOf(context).height;
    return Scaffold(
      backgroundColor: AppColor.primaryColor1,
      appBar: AppBar(
        title: MyMontserratText(
          text: 'Profile',
          color: AppColor.black,
          fontWeight: FontWeight.w600,
          fontSize: width * .046,
        ),
        automaticallyImplyLeading: false,
      ),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Column(
              children: [
                Container(
                  height: width * .21,
                  width: width * 1,
                  padding: EdgeInsets.symmetric(horizontal: width * .05),
                  decoration: BoxDecoration(
                    color: AppColor.white,
                    borderRadius: BorderRadius.only(
                      bottomLeft: Radius.circular(width * .046),
                      bottomRight: Radius.circular(width * .046),
                    ),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black12,
                        blurRadius: 6,
                        offset: Offset(0, 2),
                      ),
                    ],
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.start,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      CircleAvatar(
                        radius: width * 0.06,
                        backgroundImage: AssetImage(AppImages.profileDummy),
                      ),
                      SizedBox(width: width * 0.04),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                MyMontserratText(
                                  text: 'Abdullah Noor',
                                  fontSize: width * 0.046,
                                  fontWeight: FontWeight.w700,
                                  color: AppColor.shelterBlack,
                                ),
                                SizedBox(width: width * 0.04),
                                GestureDetector(
                                  onTap: () {
                                    context.pushNamed(RouteConstants.myProfile);
                                  },
                                  child: MyMontserratText(
                                    decorationColor: AppColor.primaryColor2,
                                    textDecoration: TextDecoration.underline,
                                    text: 'Edit Profile',
                                    fontSize: width * 0.032,
                                    fontWeight: FontWeight.w500,
                                    color: AppColor.greenText,
                                  ),
                                ),
                              ],
                            ),
                            SizedBox(height: width * .005),
                            MyMontserratText(
                              text: '9991239992',
                              fontSize: width * 0.037,
                              fontWeight: FontWeight.w500,
                              color: AppColor.black,
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
                Padding(
                  padding: EdgeInsets.symmetric(horizontal: width * 0.06),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      buildSectionDivider('Support & Legal', width),
                      Container(
                        alignment: Alignment.center,
                        width: width * .9,
                        height: width * .35,
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.all(
                            Radius.circular(width * 0.02),
                          ),
                          boxShadow: [
                            BoxShadow(
                              color: Colors.black12,
                              blurRadius: 3,
                              offset: Offset(0, 1),
                            ),
                          ],
                        ),
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            buildMenuTile(
                              context,
                              'Change Password',
                              svg: AppSvg.lockIcon,
                              onTap: () {
                                context.pushNamed(
                                  RouteConstants.changePassword,
                                );
                              },
                            ),
                            buildMenuTile(
                              context,
                              'Term and Condition',
                              svg: AppSvg.termsConditionIcon,
                              onTap: () {
                                context.pushNamed(
                                  RouteConstants.termsAndCondition,
                                );
                              },
                            ),
                            buildMenuTile(
                              context,
                              'Privacy Policy',
                              svg: AppSvg.privacyPolicyIcon,
                              onTap: () {
                                context.pushNamed(RouteConstants.privacyPolicy);
                              },
                            ),
                          ],
                        ),
                      ),

                      buildSectionDivider('Help & Feedback', width),
                      Container(
                        height: width * .25,
                        width: width * .9,

                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.all(
                            Radius.circular(width * 0.02),
                          ),
                          boxShadow: [
                            BoxShadow(
                              color: Colors.black12,
                              blurRadius: 3,
                              offset: Offset(0, 1),
                            ),
                          ],
                        ),
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            buildMenuTile(
                              context,
                              'Help Support',
                              svg: AppSvg.helpSupportIcon,
                              onTap: () {
                                context.pushNamed(RouteConstants.helpSupport);
                              },
                            ),
                            buildMenuTile(
                              context,
                              'Feedback',
                              svg: AppSvg.feedbackIcon,
                              onTap: () {
                                context.pushNamed(RouteConstants.feedback);
                              },
                            ),
                          ],
                        ),
                      ),

                      buildSectionDivider('Setting', width),
                      Container(
                        width: width * .9,
                        height: width * .25,
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.all(
                            Radius.circular(width * 0.02),
                          ),
                          boxShadow: [
                            BoxShadow(
                              color: Colors.black12,
                              blurRadius: 3,
                              offset: Offset(0, 1),
                            ),
                          ],
                        ),
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            buildMenuTile(
                              context,
                              'Notification',
                              svg: AppSvg.notificationIcon,
                              onTap: () {
                                context.pushNamed(RouteConstants.notification);
                              },
                            ),
                            buildMenuTile(
                              context,
                              'Logout',
                              svg: AppSvg.logout,
                              onTap: () {
                                // context.pushNamed(RouteConstants.login);
                              },
                            ),
                          ],
                        ),
                      ),

                      SizedBox(height: height * 0.04),
                    ],
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

Widget buildSectionDivider(String title, double width) {
  return Padding(
    padding: EdgeInsets.only(top: width * 0.06, bottom: width * 0.02),
    child: MyMontserratText(
      text: title,
      fontSize: width * 0.0325,
      fontWeight: FontWeight.w600,
      color: AppColor.black,
    ),
  );
}

Widget buildMenuTile(
  BuildContext context,
  String title, {
  required String svg,
  Function()? onTap,
}) {
  final width = MediaQuery.sizeOf(context).width;
  final height = MediaQuery.sizeOf(context).height;
  return GestureDetector(
    onTap: onTap,
    child: Container(
      width: width * 0.9,
      padding: EdgeInsets.symmetric(
        horizontal: width * 0.06,
        vertical: height * 0.01,
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Row(
            children: [
              SvgPicture.asset(svg, height: width * 0.05, width: width * 0.05),
              SizedBox(width: width * 0.03),
              MyMontserratText(
                text: title,
                fontSize: width * 0.0325,
                fontWeight: FontWeight.w500,
                color: AppColor.black,
              ),
            ],
          ),
          SvgPicture.asset(AppSvg.arrowRight),
        ],
      ),
    ),
  );
}
