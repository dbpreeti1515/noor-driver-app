import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:get/get.dart';
import 'package:go_router/go_router.dart';
import 'package:seer_app_driver_side/features/profile/controller/profile_controller.dart';
import 'package:seer_app_driver_side/core/l10n/l10n_service.dart';
import 'package:seer_app_driver_side/features/profile/views/widgets/profile_menu.dart';
import 'package:seer_app_driver_side/features/profile/views/widgets/profile_header_info.dart';
import 'package:seer_app_driver_side/utils/components/alert%20dialogue/custom_alert_dialogue.dart';
import 'package:seer_app_driver_side/utils/components/text/app_text.dart';
import 'package:seer_app_driver_side/utils/constants/app_colors.dart';
import 'package:seer_app_driver_side/utils/constants/app_sizer.dart';
import 'package:seer_app_driver_side/utils/constants/app_svg.dart';
import 'package:seer_app_driver_side/utils/routes/route_constant.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final ProfileController controller = Get.put(ProfileController());
    final AppSizer sizer = AppSizer(context);
    return Scaffold(
      backgroundColor: AppColor.primaryColor1,
      appBar: PreferredSize(
        preferredSize: Size.fromHeight(sizer.h(160)),
        child:
            Container(
              padding: EdgeInsets.symmetric(horizontal: sizer.w(20)),
              decoration: BoxDecoration(
                color: AppColor.white,
                borderRadius: BorderRadius.only(
                  bottomLeft: Radius.circular(sizer.w(30)),
                  bottomRight: Radius.circular(sizer.w(30)),
                ),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black12,
                    blurRadius: sizer.w(6),
                    offset: Offset(0, sizer.h(2)),
                  ),
                ],
              ),
              child: SafeArea(
                bottom: false,
                child: Column(
                  children: [
                    SizedBox(height: sizer.h(15)),
                    Row(
                      children: [
                        MyMontserratText(
                          text: L10n.tr.profile,
                          color: AppColor.textBlackColor,
                          fontSize: sizer.w(20),
                          fontWeight: FontWeight.w600,
                        ),
                      ],
                    ),
                    SizedBox(height: sizer.h(12)),
                    Obx(() {
                      return ProfileHeaderInfo(
                        user: controller.rxUser.value,
                        sizer: sizer,
                      );
                    }),
                  ],
                ),
              ),
            ).animate().fade(delay: 100.ms).slideY(begin: -0.2, end: 0),
      ),
      body: Obx(() {
        if (controller.isLoading.value) {
          return const Center(child: CircularProgressIndicator());
        }
        return SingleChildScrollView(
          child: Column(
            children: [
              Padding(
                padding: EdgeInsets.symmetric(horizontal: sizer.w(15)),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    buildSectionDivider(L10n.tr.supportAndLegal, sizer),
                    ProfileMenuCard(
                      sizer: sizer,
                      items: [
                        ProfileMenuItem(
                          title: L10n.tr.changePassword,
                          icon: AppSvg.lockIcon,
                          onTap: () {
                            context.pushNamed(RouteConstants.changePassword);
                          },
                        ),
                        ProfileMenuItem(
                          title: L10n.tr.termsAndCondition,
                          icon: AppSvg.termsConditionIcon,
                          onTap: () {
                            context.pushNamed(RouteConstants.termsAndCondition);
                          },
                        ),
                        ProfileMenuItem(
                          title: L10n.tr.privacyPolicy,
                          icon: AppSvg.privacyPolicyIcon,
                          onTap: () {
                            context.pushNamed(RouteConstants.privacyPolicy);
                          },
                        ),
                      ],
                    ),

                    buildSectionDivider(L10n.tr.helpAndFeedback, sizer),

                    ProfileMenuCard(
                      sizer: sizer,
                      items: [
                        ProfileMenuItem(
                          title: L10n.tr.helpSupport,
                          icon: AppSvg.helpSupportIcon,
                          onTap: () {
                            context.pushNamed(RouteConstants.helpSupport);
                          },
                        ),
                        // ProfileMenuItem(
                        //   title: L10n.tr.feedback,
                        //   icon: AppSvg.feedbackIcon,
                        //   onTap: () {
                        //     context.pushNamed(RouteConstants.feedback);
                        //   },
                        // ),
                      ],
                    ),

                    buildSectionDivider(L10n.tr.setting, sizer),

                    ProfileMenuCard(
                      sizer: sizer,
                      items: [
                        ProfileMenuItem(
                          title: L10n.tr.notification,
                          icon: AppSvg.notificationIcon,
                          onTap: () {
                            context.pushNamed(RouteConstants.notification);
                          },
                        ),
                        ProfileMenuItem(
                          title: L10n.tr.language,
                          icon: AppSvg.languageIcon,
                          onTap: () {
                            context.pushNamed(RouteConstants.changeLanguage);
                          },
                        ),
                        ProfileMenuItem(
                          title: L10n.tr.logout,
                          icon: AppSvg.logout,
                          onTap: () {
                            CustomAlertPopup.showCustomAlertPopup(
                              context: context,
                              icon: Icons.logout,
                              title: L10n.tr.logout,
                              description: L10n.tr.confirmLogout,
                              onTapText: L10n.tr.yes,
                              onTap: () async {
                                Navigator.pop(
                                  context,
                                ); // Close the alert dialog
                                await controller.logout(context);
                              },
                            );
                          },
                        ),
                      ],
                    ),
                  ],
                ).animate().fade(delay: 100.ms).moveX(begin: 10, end: 0),
              ),
            ],
          ),
        );
      }),
    );
  }
}

Widget buildSectionDivider(String title, AppSizer sizer) {
  return Padding(
    padding: EdgeInsets.only(top: sizer.w(20), bottom: sizer.w(10)),
    child: MyMontserratText(
      text: title,
      fontSize: sizer.w(14),
      fontWeight: FontWeight.w600,
      color: AppColor.black,
    ),
  );
}
