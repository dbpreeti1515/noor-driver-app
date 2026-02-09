import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:go_router/go_router.dart';
import 'package:seer_app_driver_side/features/profile/controller/profile_controller.dart';
import 'package:seer_app_driver_side/core/l10n/l10n_service.dart';
import 'package:seer_app_driver_side/features/profile/views/widgets/profile_menu.dart';
import 'package:seer_app_driver_side/utils/components/alert%20dialogue/custom_alert_dialogue.dart';
import 'package:seer_app_driver_side/utils/components/text/app_text.dart';
import 'package:seer_app_driver_side/utils/constants/app_colors.dart';
import 'package:seer_app_driver_side/utils/constants/app_images.dart';
import 'package:seer_app_driver_side/utils/constants/app_sizer.dart';
import 'package:seer_app_driver_side/utils/constants/app_svg.dart';
import 'package:seer_app_driver_side/utils/routes/route_constant.dart';
import 'package:seer_app_driver_side/utils/ApiConstants/api_constants.dart';
import 'package:seer_app_driver_side/features/authentication/model/auth_model.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final ProfileController controller = Get.put(ProfileController());
    final AppSizer sizer = AppSizer(context);
    return Scaffold(
      backgroundColor: AppColor.primaryColor1,
      appBar: AppBar(
        title: MyMontserratText(
          text: L10n.tr.profile,
          fontSize: sizer.w(20),
          fontWeight: FontWeight.w600,
          color: AppColor.textColor,
        ),
      ),
      body: Obx(() {
        if (controller.isLoading.value) {
          return const Center(child: CircularProgressIndicator());
        }
        return SingleChildScrollView(
          child: Column(
            children: [
              Container(
                padding: EdgeInsets.symmetric(
                  horizontal: sizer.w(20),
                  vertical: sizer.w(15),
                ),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.only(
                    bottomLeft: Radius.circular(sizer.w(20)),
                    bottomRight: Radius.circular(sizer.w(20)),
                  ),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black12,
                      blurRadius: 6,
                      offset: Offset(0, 2),
                    ),
                  ],
                ),
                child: Obx(() {
                  final user = controller.rxUser.value;
                  return Row(
                    mainAxisAlignment: MainAxisAlignment.start,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      CircleAvatar(
                        radius: sizer.w(28),
                        backgroundImage: _buildProfileImage(context, user),
                        onBackgroundImageError: (_, __) {
                          print(
                            "🔴 ProfileScreen: Image Load Error (onBackgroundImageError)",
                          );
                        },
                      ),
                      SizedBox(width: sizer.w(24)),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Expanded(
                                  child: MyMontserratText(
                                    text: user.fullName ?? 'Guest User',
                                    fontSize: sizer.w(20),
                                    fontWeight: FontWeight.w600,
                                    color: AppColor.textColor,
                                    overflow: TextOverflow.ellipsis,
                                  ),
                                ),
                                SizedBox(width: sizer.w(10)),
                                GestureDetector(
                                  onTap: () {
                                    context.pushNamed(RouteConstants.myProfile);
                                  },
                                  child: MyMontserratText(
                                    decorationColor: AppColor.primaryColor2,
                                    textDecoration: TextDecoration.underline,
                                    text: L10n.tr.editProfile,
                                    fontSize: sizer.w(14),
                                    fontWeight: FontWeight.w500,
                                    color: AppColor.primaryColor2,
                                  ),
                                ),
                              ],
                            ),
                            SizedBox(height: sizer.h(5)),
                            MyMontserratText(
                              text: user.phoneNumber ?? '',
                              fontSize: sizer.w(16),
                              fontWeight: FontWeight.w500,
                              color: AppColor.black,
                            ),
                          ],
                        ),
                      ),
                    ],
                  );
                }),
              ),
              Padding(
                padding: EdgeInsets.symmetric(
                  horizontal: sizer.w(15),
                  vertical: sizer.h(20),
                ),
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
                        ProfileMenuItem(
                          title: L10n.tr.feedback,
                          icon: AppSvg.feedbackIcon,
                          onTap: () {
                            context.pushNamed(RouteConstants.feedback);
                          },
                        ),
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
                            print(
                              "👤 ProfileScreen: Navigating to Notification Screen",
                            );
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
                ),
              ),
            ],
          ),
        );
      }),
    );
  }

  ImageProvider _buildProfileImage(BuildContext context, AuthDataModel user) {
    if (user.profilePicture != null && user.profilePicture!.isNotEmpty) {
      try {
        // If it's already a full URL, use it directly
        if (user.profilePicture!.startsWith('http')) {
          return NetworkImage(user.profilePicture!);
        }

        // Otherwise append to base URL
        final baseUrl = ApiConstants.baseUrls.url.replaceAll("/api/v1/", "");
        return NetworkImage("$baseUrl/${user.profilePicture}");
      } catch (e) {
        print("🔴 ProfileScreen: Image URL Error: $e");
        return AssetImage(AppImages.profileDummy);
      }
    }
    return AssetImage(AppImages.profileDummy);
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
