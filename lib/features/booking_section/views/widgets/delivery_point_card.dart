import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:seer_app_driver_side/utils/components/widgets/Delivery_data_foramtter.dart';
import 'package:seer_app_driver_side/utils/constants/app_colors.dart';
import 'package:seer_app_driver_side/utils/components/text/app_text.dart';

class DeliveryPointCard extends StatelessWidget {
  final String? heading;
  final String label;
  final String address;
  final String nameTitle;
  final String name;
  final String dateTitle;
  final String date;
  final String phoneTitle;
  final String phoneNumber;
  final String timeTitle;
  final String time;
  final String svgIconPath;
  final bool isSelected;

  const DeliveryPointCard({
    super.key,
    this.heading,
    required this.label,
    required this.address,
    required this.nameTitle,
    required this.name,
    required this.dateTitle,
    required this.date,
    required this.phoneTitle,
    required this.phoneNumber,
    required this.timeTitle,
    required this.time,
    required this.svgIconPath,
    this.isSelected = false,
  });

  @override
  Widget build(BuildContext context) {
    final mq = MediaQuery.of(context).size;

    return Container(
      height: mq.width * 0.51,
      width: mq.width * 0.9,
      padding: EdgeInsets.all(mq.width * 0.025),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(mq.width * 0.035),
        border: Border.all(
          width: mq.width * 0.005,
          color:
              isSelected
                  ? AppColor.greenText
                  : AppColor.black.withAlpha((.08 * 255).round()),
        ),
      ),
      child: Center(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            heading != null
                ? MyMontserratText(
                  text: heading ?? '',
                  fontSize: mq.width * 0.033,
                  fontWeight: FontWeight.w600,
                  color: AppColor.shelterBlack,
                )
                : SizedBox.shrink(),
            SizedBox(height: mq.height * 0.01),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                SvgPicture.asset(svgIconPath, width: mq.width * 0.11),
                SizedBox(width: mq.width * 0.025),
                Expanded(
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      MyMontserratText(
                        text: label,
                        fontSize: mq.width * 0.033,
                        fontWeight: FontWeight.w600,
                        color: AppColor.shelterBlack,
                      ),
                      SizedBox(height: mq.width * 0.01),
                      MyMontserratText(
                        text: address,
                        color: AppColor.grey,
                        fontWeight: FontWeight.w500,
                        maxLines: 1,
                        fontSize: mq.width * 0.027,
                      ),
                      SizedBox(height: mq.height * 0.02),
                      SizedBox(
                        width: mq.width * 0.62,
                        child: DeliveryDataForamtter(
                          nameTitle: nameTitle,
                          name: name,
                          dateTitle: dateTitle,
                          date: date,
                          phoneTitle: phoneTitle,
                          phoneNumber: phoneNumber,
                          timeTitle: timeTitle,
                          time: time,
                        ),
                      ),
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
