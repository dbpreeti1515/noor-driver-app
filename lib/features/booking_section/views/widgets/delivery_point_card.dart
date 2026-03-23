import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:seer_app_driver_side/utils/components/widgets/delivery_data_foramtter.dart';
import 'package:seer_app_driver_side/utils/constants/app_colors.dart';
import 'package:seer_app_driver_side/utils/components/text/app_text.dart';
import 'package:seer_app_driver_side/utils/constants/app_sizer.dart';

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
    final sizer = AppSizer(context);

    return Container(
      height: sizer.h(220),
      width: sizer.w(387),
      padding: EdgeInsets.all(sizer.w(11)),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(sizer.w(15)),
        border: Border.all(
          width: sizer.w(2),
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
                  fontSize: sizer.w(14),
                  fontWeight: FontWeight.w600,
                  color: AppColor.shelterBlack,
                )
                : SizedBox.shrink(),
            SizedBox(height: sizer.h(10)),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                SvgPicture.asset(svgIconPath, width: sizer.w(47)),
                SizedBox(width: sizer.w(11)),
                Expanded(
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      MyMontserratText(
                        text: label,
                        fontSize: sizer.w(14),
                        fontWeight: FontWeight.w600,
                        color: AppColor.shelterBlack,
                      ),
                      SizedBox(height: sizer.w(4)),
                      MyMontserratText(
                        text: address,
                        color: AppColor.grey,
                        fontWeight: FontWeight.w500,
                        maxLines: 1,
                        fontSize: sizer.w(12),
                      ),
                      SizedBox(height: sizer.h(20)),
                      SizedBox(
                        width: sizer.w(267),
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
