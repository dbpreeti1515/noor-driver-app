import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:get/get.dart';
import 'package:go_router/go_router.dart';
import 'package:seer_app_driver_side/features/authentication/controller/enable_location_controller.dart';
import 'package:seer_app_driver_side/utils/components/buttons/text_button.dart';
import 'package:seer_app_driver_side/utils/components/text/app_text.dart';
import 'package:seer_app_driver_side/utils/constants/app_colors.dart';
import 'package:seer_app_driver_side/utils/constants/app_svg.dart';
import 'package:seer_app_driver_side/utils/routes/route_constant.dart';
import 'package:seer_app_driver_side/core/l10n/l10n_service.dart';
import 'package:seer_app_driver_side/utils/constants/app_sizer.dart';

class EnableLocationScreen extends StatelessWidget {
  const EnableLocationScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final LocationAccessController controller = Get.put(
      LocationAccessController(),
    );
    AppSizer(context);
    final width = AppSizer.width;
    final height = AppSizer.height;
    return Scaffold(
      backgroundColor: AppColor.primaryColor1,
      body: Padding(
        padding: EdgeInsets.symmetric(
          horizontal: width * 0.05,
          vertical: height * 0.023,
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Expanded(
              child: Align(
                alignment: Alignment.center,
                child: SvgPicture.asset(
                  AppSvg.enableLocation,
                  fit: BoxFit.cover,
                  alignment: Alignment.center,
                  height: width * 1.06,
                  width: width * .9,
                ),
              ),
            ),
            MyMontserratText(
              textAlign: TextAlign.start,
              text: L10n.tr.enableLocation,
              fontSize: width * 0.074,
              fontWeight: FontWeight.w700,
              color: AppColor.textColor,
              maxLines: 1,
            ),
            SizedBox(height: height * 0.02),
            MyMontserratText(
              text: L10n.tr.enableLocationDescription,
              fontSize: width * 0.039,
              color: AppColor.textGreyColor,
              fontWeight: FontWeight.w500,
            ),
            SizedBox(height: height * 0.02),
            ReusableButton(
              onTap:
                  controller.isLoading.value
                      ? null
                      : () {
                        controller.requestLocationPermission(context);
                      },
              text: L10n.tr.enable,
              backgroundColor: AppColor.primaryColor2,
              textColor: AppColor.primaryColor1,
            ),
            SizedBox(height: height * 0.02),
            ReusableButton(
              onTap: () {
                context.go(AppRoutes.accountVerification);
              },
              text: L10n.tr.maybeLater,
              backgroundColor: AppColor.white,
              textColor: AppColor.greenText,
              borderSide: BorderSide(
                width: width * 0.003,
                color: AppColor.greenText,
              ),
            ),
            SizedBox(height: height * 0.1),
          ],
        ),
      ),
    );
  }
}
