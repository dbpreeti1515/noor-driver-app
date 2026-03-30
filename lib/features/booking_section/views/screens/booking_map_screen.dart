import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:get/get.dart';
import 'package:go_router/go_router.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:seer_app_driver_side/features/booking_section/controllers/booking_map_screen_controller.dart';
import 'package:seer_app_driver_side/features/booking_section/views/widgets/booking_bottomsheets.dart';
import 'package:seer_app_driver_side/utils/components/appbar/simple_appbar.dart';
import 'package:seer_app_driver_side/utils/constants/app_svg.dart';
import 'package:seer_app_driver_side/core/l10n/l10n_service.dart';
import 'package:seer_app_driver_side/utils/routes/route_constant.dart';

import '../../controllers/booking_detail_controller.dart';

class BookingMapScreen extends StatelessWidget {
  final controller = Get.put(BookingMapScreenController());

  BookingMapScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: SimpleAppbar(
        title: L10n.tr.bookingDetail,
        leadingIcon: SvgPicture.asset(AppSvg.backIcon),
        trailingIcon: SvgPicture.asset(AppSvg.blackChat),
        trailingTap: () {
          final data =
              Get.find<BookingDetailController>().bookingDetailData.value;
          context.pushNamed(
            RouteConstants.chatDetailScreen,
            extra: {
              'tripId': data?.id?.toString(),
              'name': data?.customerName,
              'imageUrl': data?.customerProfilePicture,
            },
          );
        },
      ),
      body: Obx(() {
        if (!controller.isLocationGranted.value) {
          return Center(child: Text(L10n.tr.locationPermissionNotGranted));
        }

        return Stack(
          children: [
            GoogleMap(
              onMapCreated: (GoogleMapController gController) {
                controller.onMapCreated(gController);
              },
              onCameraMove: controller.onCameraMove,
              initialCameraPosition: controller.initialPosition,
              myLocationEnabled: true,
              myLocationButtonEnabled: false,
              zoomControlsEnabled: true,
              polylines: controller.polylines.toSet(),
              markers: controller.markers.toSet(),
              mapType: MapType.normal,
            ),
            Align(
              alignment: Alignment.bottomCenter,
              child: BookingBottomSheet(),
            ),
          ],
        );
      }),
    );
  }
}
