import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:seer_app_driver_side/utils/constants/app_colors.dart';
import 'package:seer_app_driver_side/utils/constants/app_images.dart';
import 'package:seer_app_driver_side/utils/constants/app_svg.dart';
import 'package:seer_app_driver_side/utils/components/text/app_text.dart';

class TripContainer extends StatelessWidget {
  final String? tripId;
  final String? imageUrl;
  final String? name;
  final String? number;
  final String? address;
  final void Function()? onTap;

  const TripContainer({
    super.key,
    this.tripId,
    this.imageUrl,
    this.name,
    this.number,
    this.address,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final mq = MediaQuery.of(context).size;

    return Container(
      height: mq.width * 0.42,
      width: mq.width * 0.9,
      padding: EdgeInsets.all(mq.width * 0.025),
      decoration: BoxDecoration(
        border: Border.all(
          width: mq.width * 0.005,
          color: AppColor.black.withAlpha((.08 * 255).round()),
        ),
        borderRadius: BorderRadius.circular(mq.width * 0.03),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          MyMontserratText(
            text: 'Trip ID : ${tripId ?? ''}',
            color: AppColor.greenText,
            fontSize: mq.width * 0.027,
          ),
          CustumerCard(
            imageUrl: imageUrl ?? AppImages.profileDummy,
            name: name ?? '',
            number: number ?? '',
            onTap: onTap,
          ),
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              SvgPicture.asset(AppSvg.location2),
              SizedBox(width: mq.width * 0.01),
              Expanded(
                child: MyMontserratText(
                  text: address ?? '',
                  color: AppColor.textGreyColor,
                  fontSize: mq.width * 0.032,
                  fontWeight: FontWeight.w500,
                  maxLines: 2,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class CustumerCard extends StatelessWidget {
  final String? imageUrl;
  final String? name;
  final String? number;
  final bool trailingIcon;
  final void Function()? onTap;

  const CustumerCard({
    super.key,
    this.imageUrl,
    this.name,
    this.number,
    this.trailingIcon = true,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final mq = MediaQuery.of(context).size;

    return ListTile(
      contentPadding: EdgeInsets.zero,
      leading: ClipOval(
        child:
            imageUrl != null
                ? Image.asset(
                  imageUrl!,
                  fit: BoxFit.cover,
                  width: mq.width * 0.14,
                  height: mq.width * 0.14,
                )
                : SvgPicture.asset(
                  AppSvg.dummyNoProfile,
                  width: mq.width * 0.14,
                  height: mq.width * 0.14,
                ),
      ),
      title: MyMontserratText(
        text: name ?? '',
        color: AppColor.black,
        fontSize: mq.width * 0.037,
        fontWeight: FontWeight.w500,
      ),
      subtitle: MyMontserratText(
        text: 'Contact No. ${number ?? ''}',
        color: AppColor.textGrey,
        fontSize: mq.width * 0.027,
        fontWeight: FontWeight.w500,
      ),
      trailing:
          trailingIcon
              ? Padding(
                padding: EdgeInsets.all(mq.width * .03),
                child: InkWell(
                  onTap: onTap,
                  child: Icon(
                    Icons.arrow_forward_ios,
                    size: mq.width * 0.055,
                    color: AppColor.sheltenGrey,
                  ),
                ),
              )
              : const SizedBox.shrink(),
    );
  }
}
