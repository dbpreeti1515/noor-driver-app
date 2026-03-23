import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';
import 'package:go_router/go_router.dart';
import 'package:seer_app_driver_side/core/l10n/l10n_service.dart';
import 'package:seer_app_driver_side/features/booking_section/controllers/booking_detail_controller.dart';
import 'package:seer_app_driver_side/features/booking_section/views/widgets/expandable_delivery_card.dart';
import 'package:seer_app_driver_side/utils/components/appbar/simple_appbar.dart';
import 'package:seer_app_driver_side/utils/components/buttons/text_button.dart';
import 'package:seer_app_driver_side/utils/constants/app_colors.dart';
import 'package:seer_app_driver_side/utils/constants/app_svg.dart';
import 'package:seer_app_driver_side/utils/routes/route_constant.dart';
import 'package:seer_app_driver_side/utils/constants/app_sizer.dart';

class BookingDetailScreen extends StatelessWidget {
  final String? bookingId;
  const BookingDetailScreen({super.key, this.bookingId});

  @override
  Widget build(BuildContext context) {
    final sizer = AppSizer(context);
    final controller = Get.put(
      BookingDetailController(bookingId: bookingId ?? ''),
    );

    return Scaffold(
      backgroundColor: AppColor.primaryColor1,
      appBar: SimpleAppbar(
        title: L10n.tr.bookingDetail,
        leadingIcon: SvgPicture.asset(AppSvg.backIcon),
        trailingIcon: SvgPicture.asset(AppSvg.blackChat),
        trailingTap: () {
          context.pushNamed(RouteConstants.chatDetail);
        },
      ),
      body: Obx(() {
        if (controller.isLoading.value) {
          return const Center(child: CircularProgressIndicator());
        }

        if (controller.errorMessage.isNotEmpty) {
          return Center(child: Text(controller.errorMessage.value));
        }

        final detail = controller.bookingDetail.value;
        if (detail == null) {
          return const Center(child: Text("No details found"));
        }

        return SingleChildScrollView(
          child: Center(
            child: Column(
              spacing: sizer.h(19),
              children: [
                SizedBox(height: sizer.h(9)),
                if (detail.pickup != null)
                  ExpandableDeliveryCard(
                    title: "Pick-Up",
                    address: detail.pickup?.address ?? '',
                    senderName: detail.pickup?.senderName,
                    senderNumber: detail.pickup?.senderPhone,
                    pickupDate: detail.pickup?.pickupDate,
                    pickupTime: detail.pickup?.pickupTime,
                    svgIconPath: AppSvg.pickUp,
                  ),
                ...?(detail.dropOffs?.map(
                  (drop) => ExpandableDeliveryCard(
                    title: "Drop Off",
                    address: drop.address ?? '',
                    reviverName: drop.receiverName,
                    reviverNumber: drop.receiverPhone,
                    orderType: drop.orderType,
                    approximateWeight: drop.weight,
                    dimensions: drop.dimensions,
                    description: drop.description,
                    svgIconPath: AppSvg.dropOff,
                  ),
                )),
              ],
            ),
          ),
        );
      }),
      bottomNavigationBar: Padding(
        padding: EdgeInsets.symmetric(
          horizontal: sizer.w(16),
          vertical: sizer.w(16),
        ),
        child: SafeArea(
          child: ReusableButton(
            onTap: () {
              context.pushNamed(RouteConstants.bookingMapDetail);
            },
            text: L10n.tr.startTrip,
            backgroundColor: AppColor.greenText,
            textColor: AppColor.white,
          ),
        ),
      ),
    );
  }
}
