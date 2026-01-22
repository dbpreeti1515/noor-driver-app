import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:go_router/go_router.dart';
import 'package:seer_app_driver_side/core/l10n/l10n_service.dart';
import 'package:seer_app_driver_side/features/booking_section/views/widgets/expandable_delivery_card.dart';
import 'package:seer_app_driver_side/utils/components/appbar/simple_appbar.dart';
import 'package:seer_app_driver_side/utils/components/buttons/text_button.dart';
import 'package:seer_app_driver_side/utils/constants/app_colors.dart';
import 'package:seer_app_driver_side/utils/constants/app_svg.dart';
import 'package:seer_app_driver_side/utils/routes/route_constant.dart';
import 'package:seer_app_driver_side/utils/constants/app_sizer.dart';

class BookingDetailScreen extends StatelessWidget {
  const BookingDetailScreen({super.key});

  @override
  Widget build(BuildContext context) {
    AppSizer(context);
    final width = AppSizer.width;
    final height = AppSizer.height;
    return Scaffold(
      appBar: SimpleAppbar(
        title: L10n.tr.bookingDetail,
        leadingIcon: SvgPicture.asset(AppSvg.backIcon),
        trailingIcon: SvgPicture.asset(AppSvg.blackChat),
        trailingTap: () {
          context.pushNamed(RouteConstants.chatDetail);
        },
      ),
      body: SingleChildScrollView(
        child: Center(
          child: Column(
            spacing: height * 0.02,
            children: [
              SizedBox(height: height * .01),
              ExpandableDeliveryCard(
                title: "Pick-Up",
                address: "2972 Westheimer Rd. Santa Ana, Illinois 85486",
                senderName: "Abdullah Noor",
                senderNumber: "123 123 1234",
                pickupDate: "20/07/2025",
                pickupTime: "03:00 PM",
                svgIconPath: AppSvg.pickUp,
              ),
              ExpandableDeliveryCard(
                title: "Drop Off",
                address: "1901 Thornridge Cir. Shiloh, Hawaii 81063",
                reviverName: "Prashant Kushwaha",
                reviverNumber: "999 399 9257",
                orderType: "Liquid Product",
                approximateWeight: "40 Kg",
                dimensions: "30 X 20 X 10 cm",
                description:
                    "A stylish and comfortable sofa set featuring high-quality velvet fabric and dense foam cushions.",
                svgIconPath: AppSvg.dropOff,
              ),
              ExpandableDeliveryCard(
                title: "Drop Off",
                address: "4517 Washington Ave. Manchester, Kentucky 39495",
                reviverName: "Archit Barman",
                reviverNumber: "987 987 9876",
                orderType: "Liquid Product",
                approximateWeight: "40 Kg",
                dimensions: "30 X 20 X 10 cm",
                description:
                    "A stylish and comfortable sofa set featuring high-quality velvet fabric and dense foam cushions.",
                svgIconPath: AppSvg.dropOff,
              ),

              SizedBox(height: height * .1),
            ],
          ),
        ),
      ),
      bottomNavigationBar: SafeArea(
        child: Padding(
          padding: EdgeInsets.symmetric(
            horizontal: width * 0.05,
            vertical: width * 0.1,
          ),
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
