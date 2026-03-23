import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:seer_app_driver_side/utils/constants/app_colors.dart';
import 'package:seer_app_driver_side/utils/constants/app_images.dart';
import 'package:seer_app_driver_side/utils/constants/app_svg.dart';
import 'package:seer_app_driver_side/utils/components/text/app_text.dart';
import 'package:seer_app_driver_side/utils/constants/app_sizer.dart';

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
    final sizer = AppSizer(context);

    return Container(
      height: sizer.h(180),
      width: sizer.w(387),
      padding: EdgeInsets.all(sizer.w(11)),
      decoration: BoxDecoration(
        color: AppColor.white,
        border: Border.all(
          width: sizer.w(2),
          color: AppColor.black.withAlpha((.08 * 255).round()),
        ),
        borderRadius: BorderRadius.circular(sizer.w(13)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          MyMontserratText(
            text: 'Trip ID : ${tripId ?? ''}',
            color: AppColor.greenText,
            fontSize: sizer.w(12),
          ),
          CustumerCard(
            imageUrl: imageUrl ?? AppImages.profileDummy,
            name: name ?? '',
            number: number ?? '',
            trailingIcon: false,
            onTap: onTap,
          ),
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              SvgPicture.asset(AppSvg.location2),
              SizedBox(width: sizer.w(4)),
              Expanded(
                child: MyMontserratText(
                  text: address ?? '',
                  color: AppColor.textGreyColor,
                  fontSize: sizer.w(14),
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
    final sizer = AppSizer(context);

    return ListTile(
      contentPadding: EdgeInsets.zero,
      leading: ClipOval(child: _buildAvatar(imageUrl, sizer.w(60))),
      title: MyMontserratText(
        text: name ?? '',
        color: AppColor.black,
        fontSize: sizer.w(16),
        fontWeight: FontWeight.w500,
      ),
      subtitle: MyMontserratText(
        text: 'Contact No. ${number ?? ''}',
        color: AppColor.textGrey,
        fontSize: sizer.w(12),
        fontWeight: FontWeight.w500,
      ),
      trailing:
          trailingIcon
              ? Padding(
                padding: EdgeInsets.all(sizer.w(13)),
                child: InkWell(
                  onTap: onTap,
                  child: Icon(
                    Icons.arrow_forward_ios,
                    size: sizer.w(24),
                    color: AppColor.sheltenGrey,
                  ),
                ),
              )
              : const SizedBox.shrink(),
    );
  }

  Widget _buildAvatar(String? url, double size) {
    if (url == null || url.isEmpty) {
      return SvgPicture.asset(
        AppSvg.dummyNoProfile,
        width: size,
        height: size,
        fit: BoxFit.cover,
      );
    }

    if (url.startsWith('http') || url.startsWith('https')) {
      return Image.network(
        url,
        width: size,
        height: size,
        fit: BoxFit.cover,
        errorBuilder: (context, error, stackTrace) {
          return SvgPicture.asset(
            AppSvg.dummyNoProfile,
            width: size,
            height: size,
            fit: BoxFit.cover,
          );
        },
        loadingBuilder: (context, child, loadingProgress) {
          if (loadingProgress == null) return child;
          return SizedBox(
            width: size,
            height: size,
            child: const Center(
              child: CircularProgressIndicator(strokeWidth: 2),
            ),
          );
        },
      );
    }

    return Image.asset(url, width: size, height: size, fit: BoxFit.cover);
  }
}
