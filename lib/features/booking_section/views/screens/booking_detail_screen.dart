import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:go_router/go_router.dart';
import 'package:seer_app_driver_side/core/l10n/l10n_service.dart';
import 'package:seer_app_driver_side/features/booking_section/views/widgets/delivery_point_card.dart';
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
              DeliveryPointCard(
                heading: "Pickup Detail",
                label: "Pick-Up",
                address: "2972 Westheimer Rd. Santa Ana, Illinois 85486",
                nameTitle: "Sender Name",
                name: "Abdulla Noor",
                dateTitle: "Pick-Up Date",
                date: "25/08/2025",
                phoneTitle: "Phone Number",
                phoneNumber: "123 123 1234",
                timeTitle: "Pick-Up Time",
                time: "10:00pm",
                svgIconPath: AppSvg.pickUp,
              ),
              DeliveryPointCard(
                heading: "Drop-off Detail",
                label: "Drop-Off",
                address: "4517 Washington Ave. Manchester, Kentucky 39495",
                nameTitle: "Receiver Name",
                name: "Prashant Kushwaha",
                dateTitle: "Drop-Off Date",
                date: "26/08/2025",
                phoneTitle: "Phone Number",
                phoneNumber: "987 987 9876",
                timeTitle: "Drop-Off Time",
                time: "12:30pm",
                svgIconPath: AppSvg.dropOff,
              ),
              DeliveryPointCard(
                heading: "Drop-off Detail",
                label: "Drop-Off",
                address: "4517 Washington Ave. Manchester, Kentucky 39495",
                nameTitle: "Receiver Name",
                name: "Archit Barman",
                dateTitle: "Drop-Off Date",
                date: "26/08/2025",
                phoneTitle: "Phone Number",
                phoneNumber: "987 987 9876",
                timeTitle: "Drop-Off Time",
                time: "12:30pm",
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
