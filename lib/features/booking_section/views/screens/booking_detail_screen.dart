import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';
import 'package:go_router/go_router.dart';
import 'package:seer_app_driver_side/core/l10n/l10n_service.dart';
import 'package:seer_app_driver_side/features/booking_section/controllers/booking_detail_controller.dart';
import 'package:seer_app_driver_side/features/booking_section/controllers/bookings_controller.dart';
import 'package:seer_app_driver_side/features/booking_section/views/widgets/alert_box.dart';
import 'package:seer_app_driver_side/features/booking_section/views/widgets/expandable_delivery_card.dart';
import 'package:seer_app_driver_side/utils/components/appbar/simple_appbar.dart';
import 'package:seer_app_driver_side/utils/components/buttons/text_button.dart';
import 'package:seer_app_driver_side/utils/components/empty_state/empty_state_widget.dart';
import 'package:seer_app_driver_side/utils/components/shimmer/app_shimmer_effect.dart';
import 'package:seer_app_driver_side/utils/components/text/app_text.dart';
import 'package:seer_app_driver_side/utils/constants/app_colors.dart';
import 'package:seer_app_driver_side/utils/constants/app_svg.dart';
import 'package:seer_app_driver_side/utils/constants/app_sizer.dart';
import 'package:seer_app_driver_side/utils/constants/enum.dart';
import 'package:seer_app_driver_side/utils/formatters/formatter.dart';
import 'package:seer_app_driver_side/utils/routes/route_constant.dart';
import 'package:seer_app_driver_side/utils/utils.dart';

class BookingDetailScreen extends StatelessWidget {
  BookingDetailScreen({super.key});

  final bookingsController = Get.put(BookingsController());
  final bookingDetailController = Get.put(BookingDetailController());

  @override
  Widget build(BuildContext context) {
    final sizer = AppSizer(context);
    return Scaffold(
      backgroundColor: AppColor.primaryColor1,
      appBar: SimpleAppbar(
        title: L10n.tr.bookingDetail,
        leadingIcon: Padding(
          padding: EdgeInsets.all(sizer.w(10)),
          child: SvgPicture.asset(AppSvg.backIcon),
        ),
        trailingIcon: Obx(() {
          final data = bookingDetailController.bookingDetailData.value;
          final statusString = data?.status;
          final statusEnum = ColorUtils.getStatusValue(statusString);
          if (bookingDetailController.isLoading.value) {
            return Row(
              children: [
                AppShimmerEffect.buildDefaultShimmer(
                  height: sizer.h(48),
                  width: sizer.w(48),
                  radius: sizer.w(100),
                ),
                SizedBox(width: sizer.w(10)),
                AppShimmerEffect.buildDefaultShimmer(
                  height: sizer.h(48),
                  width: sizer.w(48),
                  radius: sizer.w(100),
                ),
              ],
            );
          }
          if (statusEnum == BookingTripsStatus.completed ||
              statusEnum == BookingTripsStatus.cancel) {
            return MyMontserratText(
              text: statusString?.capitalizeFirst ?? '',
              color: ColorUtils.getTripStatusColor(statusEnum),
              fontSize: sizer.w(15),
              fontWeight: FontWeight.w600,
            );
          }
          return Row(
            children: [
              InkWell(
                onTap: () {
                  context.pushNamed(
                    RouteConstants.chatDetail,
                    extra: {
                      'id': data?.id,
                      'name': data?.customerName,
                      'imageUrl': data?.customerProfilePicture,
                    },
                  );
                },
                child: SvgPicture.asset(AppSvg.blackChat, width: sizer.w(50)),
              ),
              SizedBox(width: sizer.w(5)),
              InkWell(
                onTap: () {
                  showDialog(
                    context: context,
                    builder: (context) => alertBox(context),
                  );
                },
                child: SvgPicture.asset(AppSvg.alertNotify, width: sizer.w(50)),
              ),
            ],
          );
        }),
      ),
      body: Obx(() {
        final data = bookingDetailController.bookingDetailData.value;

        if (bookingDetailController.isLoading.value) {
          return AppShimmerEffect.buildBookingDetailShimmer(context);
        }
        if (data == null) {
          return SizedBox(
            height: sizer.h(700),
            child: Center(
              child: EmptyStateWidget(
                iconPath: AppSvg.noProduct,
                title: L10n.tr.somethingWentWrong,
                description: "Trip detail not found",
              ),
            ),
          );
        }
        return SingleChildScrollView(
          child: Center(
            child: Column(
              children: [
                SizedBox(height: sizer.h(20)),
                ExpandableDeliveryCard(
                  title: L10n.tr.pickup,
                  address: data.pickupLocation?.location.toString() ?? "",
                  svgIconPath: AppSvg.pickUp,
                  senderName: data.pickupLocation?.name.toString() ?? "",
                  senderNumber:
                      data.pickupLocation?.phoneNumber.toString() ?? "",
                  pickupDate: TFormatter.formatBidDate(
                    data.pickupLocation?.date,
                  ),
                  pickupTime: data.pickupLocation?.time.toString() ?? "",
                ),
                if (data.deliveryLocation != null)
                  ...data.deliveryLocation!.map((delivery) {
                    return Column(
                      children: [
                        SizedBox(height: sizer.h(18.64)),
                        ExpandableDeliveryCard(
                          title: L10n.tr.dropoff,
                          address: delivery.location.toString(),
                          svgIconPath: AppSvg.dropOff,
                          reviverName: delivery.name.toString(),
                          reviverNumber: delivery.phoneNumber.toString(),
                          orderType: delivery.orderType.toString(),
                          approximateWeight:
                              delivery.approximateWeight.toString(),
                          dimensions:
                              "${delivery.dimensions?.length.toString() ?? ""} x ${delivery.dimensions?.width.toString() ?? ""} x ${delivery.dimensions?.height.toString() ?? ""}",
                          description: delivery.productDescription.toString(),
                        ),
                      ],
                    );
                  }),
                SizedBox(height: sizer.h(93.2)),
              ],
            ).animate().fade(delay: 100.ms).moveY(begin: 10, end: 0),
          ),
        );
      }),
      bottomNavigationBar: Padding(
        padding: EdgeInsets.symmetric(
          horizontal: sizer.w(21.5),
          vertical: sizer.w(20),
        ),
        child: SafeArea(
          child: Obx(() {
            final data = bookingDetailController.bookingDetailData.value;
            final statusEnum = ColorUtils.getStatusValue(data?.status);
            if (bookingDetailController.isLoading.value) {
              return AppShimmerEffect.buildDefaultShimmer(
                height: sizer.h(48),
                width: sizer.w(387),
              );
            }

            if (statusEnum == BookingTripsStatus.completed ||
                statusEnum == BookingTripsStatus.cancel) {
              return const SizedBox.shrink();
            }
            return ReusableButton(
              onTap: () {
                context.pushNamed(RouteConstants.bookingMapDetail);
              },
              text: L10n.tr.startTrip,
              backgroundColor: AppColor.greenText,
              textColor: AppColor.white,
            ).animate().fade(delay: 100.ms).moveY(begin: 10, end: 0);
          }),
        ),
      ),
    );
  }
}
