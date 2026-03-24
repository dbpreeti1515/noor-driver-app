import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:go_router/go_router.dart';
import 'package:seer_app_driver_side/core/l10n/l10n_service.dart';
import 'package:seer_app_driver_side/features/authentication/model/auth_model.dart';
import 'package:seer_app_driver_side/utils/ApiConstants/api_constants.dart';
import 'package:seer_app_driver_side/utils/components/text/app_text.dart';
import 'package:seer_app_driver_side/utils/constants/app_colors.dart';
import 'package:seer_app_driver_side/utils/constants/app_sizer.dart';
import 'package:seer_app_driver_side/utils/constants/app_svg.dart';
import 'package:seer_app_driver_side/utils/routes/route_constant.dart';

class ProfileHeaderInfo extends StatelessWidget {
  final AuthDataModel user;
  final AppSizer sizer;

  const ProfileHeaderInfo({super.key, required this.user, required this.sizer});

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.start,
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        Container(
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            border: Border.all(width: 1, color: AppColor.borderColor),
          ),
          height: sizer.w(60),
          width: sizer.w(60),
          child: ClipOval(
            child:
                (user.profilePicture ?? '').isNotEmpty
                    ? Image.network(
                      user.profilePicture!.startsWith('http')
                          ? user.profilePicture!
                          : "${ApiConstants.baseUrls.url.replaceAll("/api/v1/", "")}/${user.profilePicture}",
                      fit: BoxFit.cover,
                      width: sizer.w(60),
                      height: sizer.w(60),
                      errorBuilder: (context, error, stackTrace) {
                        return Padding(
                          padding: EdgeInsets.all(sizer.w(10)),
                          child: SvgPicture.asset(
                            AppSvg.noProfile,
                            fit: BoxFit.scaleDown,
                          ),
                        );
                      },
                      loadingBuilder: (context, child, loadingProgress) {
                        if (loadingProgress == null) return child;

                        return Center(
                          child: Container(
                            width: sizer.w(52),
                            height: sizer.w(52),
                            padding: EdgeInsets.all(sizer.w(10)),
                            child: CircularProgressIndicator(
                              strokeWidth: 1.5,
                              color: AppColor.containerColor2,
                              value:
                                  loadingProgress.expectedTotalBytes != null
                                      ? loadingProgress.cumulativeBytesLoaded /
                                          loadingProgress.expectedTotalBytes!
                                      : null,
                            ),
                          ),
                        );
                      },
                    )
                    : SvgPicture.asset(AppSvg.noProfile, fit: BoxFit.scaleDown),
          ),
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
                      text: user.fullName ?? '',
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
              SizedBox(height: sizer.w(5)),
              MyMontserratText(
                text: user.email ?? '',
                fontSize: sizer.w(16),
                fontWeight: FontWeight.w500,
                color: AppColor.textGreyColor,
              ),
              SizedBox(height: sizer.w(5)),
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
  }
}
