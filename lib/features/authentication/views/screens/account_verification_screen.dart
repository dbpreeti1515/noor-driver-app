import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:seer_app_driver_side/utils/components/buttons/text_button.dart';
import 'package:seer_app_driver_side/utils/components/text/app_text.dart';
import 'package:seer_app_driver_side/utils/constants/app_colors.dart';
import 'package:seer_app_driver_side/utils/constants/app_strings.dart';
import 'package:seer_app_driver_side/utils/constants/app_svg.dart';

class AccountVerificationScreen extends StatelessWidget {
  const AccountVerificationScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.of(context).size.width;
    final height = MediaQuery.of(context).size.height;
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
            SizedBox(height: height * 0.1),
            SizedBox(
              height: width * .75,
              width: width * .9,
              child: Align(
                alignment: Alignment.center,
                child: SvgPicture.asset(
                  AppSvg.verificationTruck,
                  fit: BoxFit.cover,
                  alignment: Alignment.center,
                  height: width * 1.06,
                  width: width * .9,
                ),
              ),
            ),
            MyMontserratText(
              textAlign: TextAlign.start,
              text: AppStrings.enableLocation,
              fontSize: width * 0.074,
              fontWeight: FontWeight.w700,
              color: AppColor.textColor,
              maxLines: 1,
            ),
            SizedBox(height: height * 0.02),
            MyMontserratText(
              text: AppStrings.enableLocationDescription,
              fontSize: width * 0.039,
              color: AppColor.textGreyColor,
              fontWeight: FontWeight.w500,
            ),
            SizedBox(height: height * 0.02),
            ReusableButton(
              borderRadius: 10.0,
              onTap: () {},
              height: height * 0.05,
              width: width,
              text: 'Okay',
              backgroundColor: AppColor.primaryColor2,
              textColor: AppColor.primaryColor1,
            ),
            SizedBox(height: height * 0.1),
          ],
        ),
      ),
    );
  }
}
